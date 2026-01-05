# book.toml 配置详解

## [book] 基本配置

```toml
[book]
title = "书籍标题"
authors = ["作者1", "作者2"]
description = "书籍描述"
src = "src"                    # 源文件目录，默认 src
language = "zh-CN"             # 语言代码 (BCP 47)
text-direction = "ltr"         # ltr (左到右) 或 rtl (右到左)
multilingual = false           # 多语言书籍支持
```

## [build] 构建配置

```toml
[build]
build-dir = "book"             # 输出目录，默认 book
create-missing = true          # 自动创建 SUMMARY 中缺失的文件
use-default-preprocessors = true  # 使用默认预处理器
extra-watch-dirs = []          # serve/watch 时额外监视的目录
```

## [rust] Rust 配置

```toml
[rust]
edition = "2021"               # Rust 版本: 2015, 2018, 2021, 2024
```

## [output.html] HTML 输出配置

```toml
[output.html]
theme = "theme"                # 自定义主题目录
default-theme = "light"        # 默认主题: light, rust, coal, navy, ayu
preferred-dark-theme = "navy"  # 系统暗色模式时使用的主题
smart-punctuation = true       # 智能标点 (转换引号、破折号等)
curly-quotes = true            # 弯引号 (已弃用，用 smart-punctuation)
mathjax-support = false        # MathJax 数学公式支持
copy-fonts = true              # 复制字体文件到输出目录
no-section-label = false       # 隐藏章节编号 (如 1.1, 1.2)
additional-css = ["custom.css"]  # 额外 CSS 文件
additional-js = ["custom.js"]    # 额外 JS 文件
git-repository-url = "https://github.com/user/repo"
git-repository-icon = "fa-github"  # Font Awesome 图标
edit-url-template = "https://github.com/user/repo/edit/main/{path}"
site-url = "/my-book/"         # 部署的基础路径
cname = "example.com"          # GitHub Pages 自定义域名
input-404 = "404.md"           # 自定义 404 页面源文件
```

## [output.html.print] 打印配置

```toml
[output.html.print]
enable = true                  # 启用打印页面 (合并所有章节)
page-break = true              # 章节间分页
```

## [output.html.fold] 侧边栏折叠

```toml
[output.html.fold]
enable = false                 # 启用章节折叠
level = 0                      # 默认展开层级 (0=全部折叠)
```

## [output.html.playground] Rust Playground

```toml
[output.html.playground]
editable = false               # 代码块可编辑
copyable = true                # 显示复制按钮
copy-js = true                 # 复制 JS 文件到输出
line-numbers = false           # 显示行号
runnable = true                # 可运行 Rust 代码
```

## [output.html.code] 代码配置

```toml
[output.html.code]
hidelines = { python = "~", javascript = "//" }  # 各语言隐藏行前缀
```

## [output.html.search] 搜索配置

```toml
[output.html.search]
enable = true                  # 启用搜索
limit-results = 30             # 最大结果数
teaser-word-count = 30         # 预览字数
use-hierarchical-headings = true  # 层级标题
boost-title = 2                # 标题权重
boost-hierarchy = 1            # 层级权重
boost-paragraph = 1            # 段落权重
expand = true                  # 展开搜索词
heading-split-level = 3        # 标题分割层级
copy-js = true                 # 复制搜索 JS
```

## [output.html.redirect] 重定向

```toml
[output.html.redirect]
"/old/path.html" = "/new/path.html"
"/removed.html" = "https://example.com/new-location"
```

## 环境变量

配置值支持环境变量替换:
```toml
[output.html]
site-url = "${SITE_URL}"       # 使用环境变量
```

命令行覆盖配置:
```bash
MDBOOK_BOOK__TITLE="New Title" mdbook build
MDBOOK_OUTPUT__HTML__DEFAULT_THEME="navy" mdbook build
```

格式: `MDBOOK_` + 配置路径 (大写，`.` 替换为 `__`)
