# Markdown 扩展语法

mdBook 支持 CommonMark 规范，并扩展了以下功能。

## 代码块

### 基本语法
````md
```rust
fn main() {
    println!("Hello");
}
```
````

### 隐藏代码行
用 `#` 前缀隐藏行 (Rust 默认，渲染时隐藏但可通过眼睛图标显示):
````md
```rust
# fn main() {
println!("visible");
# }
```
````

其他语言在 book.toml 配置:
```toml
[output.html.code]
hidelines = { python = "~", javascript = "//" }
```

### Rust Playground 属性
````md
```rust,editable
// 可编辑代码
```

```rust,ignore
// 不编译不运行
```

```rust,should_panic
// 预期 panic
```

```rust,no_run
// 编译但不运行
```

```rust,compile_fail
// 预期编译失败
```
````

组合多个属性: `rust,editable,ignore`

## 文件包含

### 包含整个文件
```md
{{#include file.rs}}
```

### 包含指定行
```md
{{#include file.rs:2}}        // 仅第2行
{{#include file.rs::10}}      // 第1-10行
{{#include file.rs:2:}}       // 第2行到末尾
{{#include file.rs:2:10}}     // 第2-10行
```

### 包含锚点区域
源文件中定义锚点:
```rust
// ANCHOR: my_anchor
fn important_code() {}
// ANCHOR_END: my_anchor
```

包含锚点:
```md
{{#include file.rs:my_anchor}}
```

### Rustdoc include
```md
{{#rustdoc_include file.rs:anchor}}
```
与 `#include` 类似，但保留 `#` 前缀行用于隐藏显示。

### 包含为代码块
````md
```rust
{{#include file.rs:anchor}}
```
````

## 特殊指令

### 设置页面标题
```md
{{#title 自定义页面标题}}
```

### 模板
```md
{{#template templates/footer.md year=2024 author="John"}}
```

模板文件使用 `[[#variable]]` 占位符:
```md
Copyright [[#year]] by [[#author]]
```

### Playground
嵌入可运行的 Rust 代码:
```md
{{#playground file.rs}}
{{#playground file.rs editable}}
```

## 链接

### 相对链接
```md
[其他章节](../chapter2/page.md)
[同目录文件](./sibling.md)
```

### 链接到标题
```md
[跳转到标题](#heading-id)
[其他文件标题](other.md#section)
```

标题 ID 自动生成: `## My Heading` → `#my-heading`

## 数学公式 (MathJax)

需启用: `mathjax-support = true`

行内公式:
```md
\\( x = \frac{-b \pm \sqrt{b^2-4ac}}{2a} \\)
```

块级公式:
```md
\\[ E = mc^2 \\]
```

## 表格

```md
| Header 1 | Header 2 |
|----------|----------|
| Cell 1   | Cell 2   |
| Cell 3   | Cell 4   |
```

对齐方式:
```md
| Left | Center | Right |
|:-----|:------:|------:|
| L    |   C    |     R |
```

## 脚注

```md
这是正文[^1]，还有另一个引用[^note]。

[^1]: 脚注内容
[^note]: 命名脚注，可以更长
```

## 任务列表

```md
- [x] 已完成任务
- [ ] 未完成任务
```

## 删除线

```md
~~删除的文字~~
```

## 注意事项

1. 所有 `{{#...}}` 指令由 links 预处理器处理
2. 文件路径相对于当前 Markdown 文件
3. 包含的文件变化会触发 `mdbook serve` 重建
