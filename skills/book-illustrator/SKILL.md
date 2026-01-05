---
name: book-illustrator
description: Auto-generate book illustrations by analyzing chapter content. Use when writing books, adding diagrams, creating chapter illustrations. Triggers on "illustrate", "add image", "generate diagram", "需要插图", "添加配图".
allowed-tools: Read, Bash, Glob, Write
---

# Book Illustrator

为书籍章节自动生成风格统一的插图。

## 工作流程

### 1. 初始化风格（首次）

检查 `src/images/style.json`，不存在则创建：

```json
{
  "style": "modern flat design, clean lines",
  "colors": "blue-gray (#3B82F6, #6B7280) with orange accent (#F97316)",
  "background": "white",
  "labels": "Chinese primary, English for technical terms"
}
```

### 2. 分析内容，确定插图类型

| 内容特征 | 插图类型 | 宽高比 |
|----------|----------|--------|
| 系统架构、组件关系 | architecture diagram | 16:9 |
| 流程、步骤、Pipeline | flowchart | 16:9 |
| 对比、选择 | comparison diagram | 16:9 |
| 层级、金字塔 | hierarchy diagram | 1:1 |
| 抽象概念 | concept visualization | 1:1 |

**不需要插图**：纯代码、简单列表、引用。

### 3. 生成提示词

**必须包含以下结构**：

```
A {type} for a technical book about "{topic}".

This explains: {concept}.

Elements:
- "{中文}" ({English}) - {function}
[...]

Layout: {direction} flow.

Style: {style.json}. Colors: {style.json}. Background: {style.json}. Labels: {style.json}.
```

### 4. 生成图片

```bash
bash ~/.claude/skills/book-illustrator/scripts/generate.sh \
  "提示词" \
  "src/images/ch{NN}_{section}_{description}.png" \
  "{ratio}"
```

### 5. 插入引用

```markdown
![{描述}](images/ch{NN}_{section}_{description}.png)
```

## 命名规范

**格式**：`ch{NN}_{section}_{description}.png`

- `{NN}`: 两位章节号 (01-22)
- `{section}`: 小节名，下划线连接
- `{description}`: 3-5 个英文单词

**示例**：`ch02_ai_pyramid_skill_levels.png`

## 提示词参考

详见 [prompts.md](docs/prompts.md)
