# 预处理器

预处理器在渲染前转换书籍内容。

## 内置预处理器

| 预处理器 | 功能 |
|---------|------|
| `links` | 处理 `{{#include}}`、`{{#playground}}` 等指令 |
| `index` | 将 `README.md` 转换为 `index.html` |

默认启用，可通过配置禁用:
```toml
[build]
use-default-preprocessors = true

[preprocessor.index]
disabled = true  # 禁用特定预处理器
```

## 配置预处理器

### 执行顺序
```toml
[preprocessor.my-prep]
before = ["links"]  # 在 links 之前执行

[preprocessor.another]
after = ["links"]   # 在 links 之后执行
```

### 限制渲染器
```toml
[preprocessor.links]
renderers = ["html"]  # 仅用于 HTML 输出
```

## 第三方预处理器

### 常用预处理器

| 预处理器 | 功能 | 安装 |
|---------|------|------|
| mdbook-mermaid | Mermaid 图表 | `cargo install mdbook-mermaid` |
| mdbook-toc | 自动生成目录 | `cargo install mdbook-toc` |
| mdbook-katex | KaTeX 数学公式 | `cargo install mdbook-katex` |
| mdbook-admonish | 警告/提示框 | `cargo install mdbook-admonish` |
| mdbook-linkcheck | 链接检查 | `cargo install mdbook-linkcheck` |
| mdbook-graphviz | Graphviz 图表 | `cargo install mdbook-graphviz` |
| mdbook-plantuml | PlantUML 图表 | `cargo install mdbook-plantuml` |

### 配置示例

#### mdbook-mermaid
```toml
[preprocessor.mermaid]
command = "mdbook-mermaid"

[output.html]
additional-js = ["mermaid.min.js", "mermaid-init.js"]
```

#### mdbook-toc
```toml
[preprocessor.toc]
command = "mdbook-toc"
marker = "<!-- toc -->"
max-level = 3
```

#### mdbook-admonish
```toml
[preprocessor.admonish]
command = "mdbook-admonish"
assets_version = "3.0.0"

[output.html]
additional-css = ["mdbook-admonish.css"]
```

## 自定义预处理器

### 协议
1. 可执行文件命名为 `mdbook-<name>`
2. 支持 `supports <renderer>` 子命令检查兼容性
3. 从 stdin 读取 `[context, book]` JSON
4. 输出修改后的 book JSON 到 stdout

### Rust 实现示例
```rust
use mdbook::preprocess::{Preprocessor, PreprocessorContext};
use mdbook::book::Book;

struct MyPreprocessor;

impl Preprocessor for MyPreprocessor {
    fn name(&self) -> &str { "my-preprocessor" }

    fn run(&self, ctx: &PreprocessorContext, mut book: Book) -> Result<Book> {
        // 处理 book.sections
        Ok(book)
    }
}
```

### 配置
```toml
[preprocessor.my-preprocessor]
command = "mdbook-my-preprocessor"
# 或使用其他语言
command = "python3 my_preprocessor.py"
```
