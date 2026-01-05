# 输出后端

后端 (Renderer) 将书籍渲染为不同格式。

## 内置后端

### HTML 后端
默认启用，生成静态网站:
```toml
[output.html]
# 详细配置见 config.md
```

### Markdown 后端
输出预处理后的 Markdown (用于调试或其他工具链):
```toml
[output.markdown]
```

## 第三方后端

| 后端 | 输出格式 | 安装 |
|------|---------|------|
| mdbook-pdf | PDF 文档 | `cargo install mdbook-pdf` |
| mdbook-epub | EPUB 电子书 | `cargo install mdbook-epub` |
| mdbook-man | Unix man 手册 | `cargo install mdbook-man` |
| mdbook-latex | LaTeX 文档 | `cargo install mdbook-latex` |
| mdbook-pandoc | Pandoc 转换 | `cargo install mdbook-pandoc` |

### 配置示例

#### mdbook-pdf
```toml
[output.pdf]
[output.pdf.pdf]
paper-width = 8
paper-height = 10
margin-top = 1
margin-bottom = 1
```

#### mdbook-epub
```toml
[output.epub]
cover-image = "cover.png"
additional-css = ["epub.css"]
```

## 多后端输出

同时启用多个后端:
```toml
[output.html]
# HTML 配置

[output.pdf]
# PDF 配置
```

构建时生成所有格式:
```bash
mdbook build
# 输出: book/html/, book/pdf/
```

仅运行特定后端:
```bash
MDBOOK_OUTPUT='{"html": {}}' mdbook build
```

## 自定义后端

### 协议
1. 可执行文件命名为 `mdbook-<name>`
2. 从 stdin 读取 `[context, book]` JSON
3. 生成输出文件到 `ctx.destination` 目录

### Rust 实现示例
```rust
use mdbook::renderer::{RenderContext, Renderer};

struct MyRenderer;

impl Renderer for MyRenderer {
    fn name(&self) -> &str { "my-renderer" }

    fn render(&self, ctx: &RenderContext) -> Result<()> {
        let dest = &ctx.destination;
        // 渲染到 dest 目录
        Ok(())
    }
}
```

### 配置
```toml
[output.my-renderer]
command = "mdbook-my-renderer"
optional = true  # 命令不存在时不报错
my-option = "value"  # 自定义配置项
```
