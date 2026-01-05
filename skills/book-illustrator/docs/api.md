# API 参考

## 模型选择

| 模型 | 用途 | 分辨率 | 特点 |
|------|------|--------|------|
| `gemini-2.5-flash-image` | 快速生成、简单图表 | 1024px | 低延迟、高效率 |
| `gemini-3-pro-image-preview` | 复杂场景、精确文字 | 最高 4K | 思考模式、高质量 |

**推荐**: 大多数书籍插图使用 `gemini-2.5-flash-image` 即可。

## 宽高比

| 比例 | 分辨率 | 适用场景 |
|------|--------|----------|
| `16:9` | 1344x768 | 架构图、流程图、时间线 |
| `1:1` | 1024x1024 | 概念图、金字塔、图标 |
| `3:4` | 864x1184 | 人物、场景、竖版 |
| `4:3` | 1184x864 | 对比图、表格式 |
| `21:9` | 1536x672 | 宽幅时间线、全景 |

## API 调用

### 端点
```
https://generativelanguage.googleapis.com/v1beta/models/{model}:generateContent
```

### 请求格式
```json
{
  "contents": [{
    "parts": [{"text": "prompt"}]
  }],
  "generationConfig": {
    "responseModalities": ["IMAGE"],
    "imageConfig": {"aspectRatio": "16:9"}
  }
}
```

### 响应提取
```bash
jq -r '.candidates[0].content.parts[0].inlineData.data' | base64 --decode
```

## 错误处理

| HTTP 状态 | 原因 | 解决方案 |
|-----------|------|----------|
| 400 | 请求格式错误 | 检查 JSON 语法 |
| 401 | API Key 无效 | 验证 GEMINI_API_KEY |
| 429 | 请求过多 | 等待后重试 |
| 500 | 内容被过滤 | 修改提示词 |

## 环境变量

```bash
export GEMINI_API_KEY="your-api-key"
```
