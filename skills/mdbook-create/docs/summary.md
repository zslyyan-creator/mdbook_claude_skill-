# SUMMARY.md 章节结构

SUMMARY.md 定义书籍的目录结构，位于 `src/SUMMARY.md`。

## 基本结构

```md
# Summary

[前言](preface.md)           # 前缀章节(无编号)

# 第一部分                    # 部分标题

- [章节一](chapter1.md)
    - [子章节](chapter1/sub.md)
- [章节二](chapter2.md)

# 第二部分

- [章节三](chapter3.md)

---                          # 分隔符

[附录](appendix.md)          # 后缀章节(无编号)
```

## 元素类型

### 前缀章节
位于编号章节之前，无编号:
```md
[Introduction](README.md)
[Preface](preface.md)
```

### 部分标题
用 `#` 创建分组标题:
```md
# Getting Started
- [Installation](install.md)

# Advanced Topics
- [Configuration](config.md)
```

### 编号章节
使用 `-` 创建，支持嵌套:
```md
- [Chapter 1](ch1.md)
    - [Section 1.1](ch1/s1.md)
        - [Subsection 1.1.1](ch1/s1/ss1.md)
    - [Section 1.2](ch1/s2.md)
- [Chapter 2](ch2.md)
```

### 后缀章节
位于分隔符 `---` 之后，无编号:
```md
---
[Contributors](contributors.md)
[Changelog](changelog.md)
```

### 草稿章节
无链接的章节显示为灰色(禁用):
```md
- [Draft Chapter]()
- [Coming Soon]()
```

### 分隔符
在侧边栏添加分隔线:
```md
- [Chapter 1](ch1.md)
---
- [Chapter 2](ch2.md)
```

## 注意事项

1. 文件路径相对于 `src` 目录
2. 嵌套使用 4 空格缩进
3. 未在 SUMMARY 中列出的文件不会被渲染
4. `create-missing = true` 时自动创建缺失文件
5. 章节标题可与文件内 `#` 标题不同
