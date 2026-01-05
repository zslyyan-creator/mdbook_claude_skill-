# CLI 命令参考

## mdbook init

初始化新书籍:
```bash
mdbook init                    # 当前目录
mdbook init my-book            # 指定目录
mdbook init --theme            # 包含默认主题文件
mdbook init --title "My Book"  # 指定标题
mdbook init --ignore git       # 添加 .gitignore
mdbook init --ignore none      # 不添加忽略文件
mdbook init --force            # 强制覆盖已存在的文件
```

## mdbook build

构建书籍:
```bash
mdbook build                   # 当前目录
mdbook build path/to/book      # 指定书籍目录
mdbook build -d ./output       # 指定输出目录
mdbook build --open            # 构建后打开浏览器
```

## mdbook serve

启动开发服务器 (文件变化时自动重建并刷新浏览器):
```bash
mdbook serve                   # 默认 localhost:3000
mdbook serve -p 8080           # 指定端口
mdbook serve -n 0.0.0.0        # 绑定所有网络接口
mdbook serve --open            # 自动打开浏览器
mdbook serve -d ./output       # 指定输出目录
```

## mdbook watch

监视文件变化并自动重建 (不启动服务器):
```bash
mdbook watch                   # 当前目录
mdbook watch path/to/book      # 指定书籍目录
mdbook watch -d ./output       # 指定输出目录
```

## mdbook test

测试书籍中的 Rust 代码示例:
```bash
mdbook test                    # 测试所有 Rust 代码块
mdbook test -L ./libs          # 添加库搜索路径
mdbook test --chapter "Ch 1"   # 仅测试指定章节
mdbook test -- --test-threads 1  # 传递参数给 rustdoc
```

## mdbook clean

清理构建产物:
```bash
mdbook clean                   # 删除 book 目录
mdbook clean -d ./output       # 清理指定输出目录
```

## mdbook completions

生成 shell 自动补全脚本:
```bash
# Bash
mdbook completions bash > ~/.local/share/bash-completion/completions/mdbook

# Zsh
mdbook completions zsh > ~/.zfunc/_mdbook

# Fish
mdbook completions fish > ~/.config/fish/completions/mdbook.fish

# PowerShell
mdbook completions powershell > mdbook.ps1
```

## 通用选项

所有命令支持:
```bash
-h, --help       # 显示帮助信息
-V, --version    # 显示版本号
```

## 环境变量

### 覆盖配置
```bash
MDBOOK_BOOK__TITLE="New Title" mdbook build
MDBOOK_OUTPUT__HTML__DEFAULT_THEME="navy" mdbook build
```

格式: `MDBOOK_` + 配置路径 (大写，`.` 替换为 `__`)

### 调试日志
```bash
RUST_LOG=mdbook=debug mdbook build
RUST_LOG=mdbook=trace mdbook serve
```

## 常用工作流

### 开发流程
```bash
mdbook init my-book && cd my-book
mdbook serve --open
# 编辑 src/ 下的文件，浏览器自动刷新
```

### 发布流程
```bash
mdbook build
# 将 book/ 目录部署到 Web 服务器
```

### CI 测试流程
```bash
mdbook test && mdbook build
```

### 指定配置文件
mdbook 自动查找当前目录或指定目录下的 `book.toml`。
