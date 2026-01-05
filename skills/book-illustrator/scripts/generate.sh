#!/bin/bash
# Generate illustration with book style integration
# Usage: generate.sh "prompt" output.png [aspect_ratio] [model] [style_json]

set -e

PROMPT="$1"
OUTPUT="$2"
ASPECT_RATIO="${3:-16:9}"
MODEL="${4:-gemini-2.5-flash-image}"
STYLE_JSON="${5:-}"

if [ -z "$PROMPT" ] || [ -z "$OUTPUT" ]; then
    echo "Usage: generate.sh \"prompt\" output.png [aspect_ratio] [model] [style.json]"
    echo ""
    echo "Arguments:"
    echo "  prompt       - Image generation prompt"
    echo "  output       - Output file path (e.g., src/images/ch01_intro_scene.png)"
    echo "  aspect_ratio - 1:1, 16:9, 3:4, 4:3, 9:16, 21:9 (default: 16:9)"
    echo "  model        - gemini-2.5-flash-image (default) or gemini-3-pro-image-preview"
    echo "  style.json   - Path to book style config (optional)"
    exit 1
fi

if [ -z "$GEMINI_API_KEY" ]; then
    echo "Error: GEMINI_API_KEY environment variable not set"
    exit 1
fi

# Ensure output directory exists
OUTPUT_DIR=$(dirname "$OUTPUT")
mkdir -p "$OUTPUT_DIR"

# Validate filename format
FILENAME=$(basename "$OUTPUT" .png)
if ! echo "$FILENAME" | grep -qE "^ch[0-9]{2}_[a-z_]+$"; then
    echo "Warning: Filename '$FILENAME' doesn't match format: ch{NN}_{section}_{description}"
    echo "Expected: ch01_intro_system_architecture.png"
fi

# Load and apply book style if available
STYLE_SUFFIX=""
if [ -n "$STYLE_JSON" ] && [ -f "$STYLE_JSON" ]; then
    BOOK_STYLE=$(jq -r '.style // empty' "$STYLE_JSON" 2>/dev/null)
    BOOK_COLORS=$(jq -r '.colors // empty' "$STYLE_JSON" 2>/dev/null)
    BOOK_BG=$(jq -r '.background // empty' "$STYLE_JSON" 2>/dev/null)
    BOOK_LABELS=$(jq -r '.labels // empty' "$STYLE_JSON" 2>/dev/null)
    BOOK_MOOD=$(jq -r '.mood // empty' "$STYLE_JSON" 2>/dev/null)

    if [ -n "$BOOK_STYLE" ]; then
        STYLE_SUFFIX=" Style: ${BOOK_STYLE}."
        [ -n "$BOOK_COLORS" ] && STYLE_SUFFIX="${STYLE_SUFFIX} Colors: ${BOOK_COLORS}."
        [ -n "$BOOK_BG" ] && STYLE_SUFFIX="${STYLE_SUFFIX} Background: ${BOOK_BG}."
        [ -n "$BOOK_LABELS" ] && STYLE_SUFFIX="${STYLE_SUFFIX} Labels: ${BOOK_LABELS}."
        [ -n "$BOOK_MOOD" ] && STYLE_SUFFIX="${STYLE_SUFFIX} Mood: ${BOOK_MOOD}."
        echo "Applied book style from: $STYLE_JSON"
    fi
fi

# Combine prompt with style (only if style not already in prompt)
if echo "$PROMPT" | grep -qi "style:"; then
    FULL_PROMPT="$PROMPT"
else
    FULL_PROMPT="${PROMPT}${STYLE_SUFFIX}"
fi

echo "=== Generating Illustration ==="
echo "Model: $MODEL"
echo "Output: $OUTPUT"
echo "Aspect: $ASPECT_RATIO"
echo "Prompt length: ${#FULL_PROMPT} chars"
echo ""

# Create temporary file for the request
TEMP_REQUEST=$(mktemp)
TEMP_RESPONSE=$(mktemp)

# Build request JSON using jq for proper escaping
jq -n \
  --arg prompt "$FULL_PROMPT" \
  --arg ratio "$ASPECT_RATIO" \
  '{
    contents: [{
      parts: [{text: $prompt}]
    }],
    generationConfig: {
      responseModalities: ["IMAGE"],
      imageConfig: {aspectRatio: $ratio}
    }
  }' > "$TEMP_REQUEST"

# Make API call
HTTP_CODE=$(curl -s -w "%{http_code}" -o "$TEMP_RESPONSE" -X POST \
  "https://generativelanguage.googleapis.com/v1beta/models/${MODEL}:generateContent" \
  -H "x-goog-api-key: $GEMINI_API_KEY" \
  -H "Content-Type: application/json" \
  -d @"$TEMP_REQUEST")

# Check HTTP status
if [ "$HTTP_CODE" != "200" ]; then
    echo "Error: API returned HTTP $HTTP_CODE"
    cat "$TEMP_RESPONSE" | jq '.' 2>/dev/null || cat "$TEMP_RESPONSE"
    rm -f "$TEMP_REQUEST" "$TEMP_RESPONSE"
    exit 1
fi

# Check for API errors
if jq -e '.error' "$TEMP_RESPONSE" > /dev/null 2>&1; then
    echo "Error from API:"
    jq '.error' "$TEMP_RESPONSE"
    rm -f "$TEMP_REQUEST" "$TEMP_RESPONSE"
    exit 1
fi

# Extract and decode image
IMAGE_DATA=$(jq -r '.candidates[0].content.parts[0].inlineData.data // empty' "$TEMP_RESPONSE")

if [ -z "$IMAGE_DATA" ]; then
    echo "Error: No image data in response"
    jq '.' "$TEMP_RESPONSE" | head -50
    rm -f "$TEMP_REQUEST" "$TEMP_RESPONSE"
    exit 1
fi

echo "$IMAGE_DATA" | base64 --decode > "$OUTPUT"

# Clean up temp files
rm -f "$TEMP_REQUEST" "$TEMP_RESPONSE"

# Verify output
if [ -f "$OUTPUT" ]; then
    SIZE=$(stat -c%s "$OUTPUT" 2>/dev/null || stat -f%z "$OUTPUT" 2>/dev/null)
    if [ "$SIZE" -lt 10000 ]; then
        echo "Warning: Generated image is very small ($SIZE bytes), may be invalid"
    else
        echo "Success: Saved to $OUTPUT ($SIZE bytes)"
    fi
else
    echo "Error: Failed to save image"
    exit 1
fi

echo ""
echo "=== Markdown Reference ==="
REL_PATH=$(echo "$OUTPUT" | sed 's|.*/src/||')
echo "![描述]($REL_PATH)"
