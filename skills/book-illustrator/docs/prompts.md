# 提示词模板库

## 核心原则

> **描述场景，而非关键词。** 完整的叙述性描述总是比零散的关键词产生更好的结果。

## 通用提示词结构

```
A {illustration_type} for a technical book chapter about "{chapter_topic}".

This illustration explains: {specific_concept}.

Visual elements to include:
- {element_1}: {description_and_label}
- {element_2}: {description_and_label}
[...]

Layout: {layout_description}.

Style: {style}. Colors: {colors}. Background: {background}. Labels: {labels}. Mood: {mood}.

This image will help readers understand {learning_objective}.
```

---

## 按类型的完整模板

### 1. 系统架构图 (Architecture Diagram)

**适用**: 多组件系统、微服务、Agent 协作

```
A system architecture diagram for a technical book chapter about "{topic}".

This illustration explains: {what_the_system_does}.

Visual elements to include:
- "{组件1中文}" ({Component1 English}) - {role/function}
- "{组件2中文}" ({Component2 English}) - {role/function}
- "{组件3中文}" ({Component3 English}) - {role/function}
- Arrows showing {data_flow_description}
- {any_central_hub_or_coordinator}

Layout: {horizontal/vertical} flow from {start} to {end}, with {special_layout_notes}.

Style: modern flat design, clean lines. Colors: blue-gray palette with orange accent.
Background: clean white. Labels: Chinese primary, English in parentheses.
Mood: professional, clear data flow visualization.

This image will help readers understand {architectural_concept}.
```

### 2. 流程图 (Flowchart)

**适用**: 步骤说明、工作流、Pipeline

```
A step-by-step flowchart for a technical book chapter about "{topic}".

This illustration explains: {process_being_shown}.

Visual elements to include:
- Step 1: "{步骤1}" ({Step1}) - {icon_suggestion}
- Step 2: "{步骤2}" ({Step2}) - {icon_suggestion}
- Step 3: "{步骤3}" ({Step3}) - {icon_suggestion}
[...]
- Decision point: "{决策点}" - diamond shape
- {any_loops_or_branches}

Layout: {vertical/horizontal} flow, numbered steps, {loop_description_if_any}.

Style: modern flat design. Colors: blue-gray, orange for decisions/highlights.
Background: white. Labels: Chinese with simple icons.
Mood: clear, educational, easy to follow.

This image will help readers understand {process_concept}.
```

### 3. 层级/金字塔图 (Hierarchy/Pyramid)

**适用**: 技能等级、分类体系、优先级

```
A pyramid/hierarchy diagram for a technical book chapter about "{topic}".

This illustration explains: {hierarchy_concept}.

Visual elements to include:
- Level 1 (bottom, widest): "{层级1}" ({Level1}) - {description}
- Level 2: "{层级2}" ({Level2}) - {description}
- Level 3: "{层级3}" ({Level3}) - {description}
- Level 4: "{层级4}" ({Level4}) - {description}
- Level 5 (top, narrowest): "{层级5}" ({Level5}) - {description}
- {icons_or_symboch_level}

Layout: pyramid shape, centered, levels clearly separated with labels.

Style: modern flat design, geometric shapes. Colors: gradient from light (bottom) to dark (top).
Background: white. Labels: Chinese with level indicators.
Mood: aspirational, showing clear progression.

This image will help readers understand {hierarchy_concept}.
```

### 4. 对比图 (Comparison)

**适用**: A vs B、优缺点、选择指南

```
A side-by-side comparison diagram for a technical book chapter about "{topic}".

This illustration explains: {comparison_concept}.

Visual elements to include:
Left side - "{选项A}" ({OptionA}):
  - {characteristic_1}
  - {characteristic_2}
  - {characteristic_3}

Right side - "{选项B}" ({OptionB}):
  - {characteristic_1}
  - {characteristic_2}
  - {characteristic_3}

Visual cues: {how_to_highlight_differences}
Center divider with "{对比主题}" label

Layout: balanced two-column, mirror structure, clear visual separation.

Style: modern flat design. Colors: different color for each side (e.g., blue vs orange).
Background: light gray. Labels: Chinese with icons.
Mood: objective, helping readers make informed decisions.

This image will help readers understand {comparison_concept}.
```

### 5. 概念可视化 (Concept Visualization)

**适用**: 抽象概念、比喻解释、原理说明

```
A concept visualization for a technical book chapter about "{topic}".

This illustration explains: {abstract_concept} by visualizing it as {metaphor}.

Visual elements to include:
- {visual_metaphor_element_1}: represents {concept_part_1}
- {visual_metaphor_element_2}: represents {concept_part_2}
- {visual_metaphor_element_3}: represents {concept_part_3}
- {connections_or_relationships}
- Labels: "{中文标签}" for each element

Layout: {centered/radial/linear}, {spatial_relationship_description}.

Style: {friendly/technical} illustration. Colors: {color_scheme_matching_metaphor}.
Background: white or contextual. Labels: Chinese, clear and readable.
Mood: educational, making abstract concepts tangible.

This image will help readers understand {concept} through {metaphor}.
```

### 6. 章节主题图 (Chapter Scene)

**适用**: 章节开头、主题引入

```
A thematic scene illustration for a technical book chapter about "{chapter_title}".

This illustration sets the mood for: {chapter_theme}.

Visual elements to include:
- Main subject: {central_visual_element}
- Context elements: {supporting_elements}
- Symbolic elements: {symbols_representing_theme}
- {any_text_or_title_to_include}

Layout: {composition_description}, focal point on {main_element}.

Style: modern, slightly artistic but professional. Colors: {thematic_colors}.
Background: {contextual_or_abstract}.
Mood: {engaging/inspiring/thought-provoking}, drawing readers into the chapter.

This image will set the tone for learning about {chapter_topic}.
```

---

## 风格关键词速查

| 类别 | 关键词 |
|------|--------|
| **风格** | flat design, isometric, minimalist, line art, infographic |
| **颜色** | blue-gray palette, monochrome, gradient, high contrast |
| **背景** | white, light gray (#F9FAFB), transparent |
| **布局** | horizontal flow, vertical flow, centered, radial |
| **情绪** | professional, educational, approachable, aspirational |

## 常见错误避免

| 错误 | 正确做法 |
|------|----------|
| 只列关键词 | 用完整句子描述场景 |
| 缺少标签说明 | 每个元素都注明中英文标签 |
| 没有布局描述 | 明确说明元素的空间关系 |
| 忘记学习目标 | 说明读者能从图中学到什么 |
| 风格不一致 | 始终引用 style.json 配置 |
