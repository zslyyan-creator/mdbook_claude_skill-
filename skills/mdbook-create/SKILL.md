---
name: mdbook-create
description: Create and manage mdBook projects - documentation generator from Markdown
user_invocable: true
---

# mdBook Skill

mdBook 是一个从 Markdown 文件创建书籍的命令行工具，适合创建产品文档、教程、课程材料等。

## 安装

```bash
# 方式1: 预编译二进制 (推荐)
# 从 https://github.com/rust-lang/mdBook/releases 下载

# 方式2: Cargo 安装
cargo install mdbook

# 方式3: 安装最新开发版
cargo install --git https://github.com/rust-lang/mdBook.git mdbook
```

## 快速开始

```bash
mdbook init my-book && cd my-book
mdbook serve --open
```

## 模块文档

| 模块 | 说明 |
|------|------|
| [config.md](docs/config.md) | book.toml 配置详解 |
| [summary.md](docs/summary.md) | SUMMARY.md 章节结构 |
| [markdown.md](docs/markdown.md) | Markdown 扩展语法 |
| [theme.md](docs/theme.md) | 主题与样式定制 |
| [cli.md](docs/cli.md) | CLI 命令参考 |
| [ci.md](docs/ci.md) | 持续集成部署 |
| [preprocessors.md](docs/preprocessors.md) | 预处理器 |
| [backends.md](docs/backends.md) | 输出后端 |

## 项目结构

```
book-root/
├── book.toml          # 配置文件
├── src/
│   ├── SUMMARY.md     # 目录结构 (必需)
│   ├── README.md      # 首页/介绍
│   ├── chapter_1.md   # 章节文件
│   └── images/        # 图片等静态资源
├── theme/             # 自定义主题 (可选)
└── book/              # 构建输出目录
```

## 核心命令

| 命令 | 说明 |
|------|------|
| `mdbook init <name>` | 初始化新项目 |
| `mdbook build` | 构建书籍 |
| `mdbook serve --open` | 本地预览 (热重载) |
| `mdbook watch` | 监视文件变化自动重建 |
| `mdbook test` | 测试 Rust 代码示例 |
| `mdbook clean` | 清理构建产物 |
