# 持续集成部署

## GitHub Actions

### 部署到 GitHub Pages

`.github/workflows/deploy.yml`:
```yaml
name: Deploy mdBook

on:
  push:
    branches: [main]
  pull_request:

jobs:
  deploy:
    runs-on: ubuntu-latest
    permissions:
      contents: write
    steps:
      - uses: actions/checkout@v4

      - name: Setup mdBook
        uses: peaceiris/actions-mdbook@v2
        with:
          mdbook-version: 'latest'

      - name: Build
        run: mdbook build

      - name: Deploy
        if: github.ref == 'refs/heads/main'
        uses: peaceiris/actions-gh-pages@v4
        with:
          github_token: ${{ secrets.GITHUB_TOKEN }}
          publish_dir: ./book
```

### 手动安装 mdBook
```yaml
- name: Install mdBook
  run: |
    curl -sSL https://github.com/rust-lang/mdBook/releases/latest/download/mdbook-x86_64-unknown-linux-gnu.tar.gz | tar -xz
    echo "$(pwd)" >> $GITHUB_PATH
```

### 测试 Rust 代码
```yaml
- name: Test
  run: mdbook test
```

## GitLab CI

`.gitlab-ci.yml`:
```yaml
image: rust:latest

pages:
  script:
    - cargo install mdbook
    - mdbook build
    - mv book public
  artifacts:
    paths:
      - public
  only:
    - main
```

## Netlify

`netlify.toml`:
```toml
[build]
  command = "curl -sSL https://github.com/rust-lang/mdBook/releases/latest/download/mdbook-x86_64-unknown-linux-gnu.tar.gz | tar -xz && ./mdbook build"
  publish = "book"
```

## Vercel

`vercel.json`:
```json
{
  "buildCommand": "curl -sSL https://github.com/rust-lang/mdBook/releases/latest/download/mdbook-x86_64-unknown-linux-gnu.tar.gz | tar -xz && ./mdbook build",
  "outputDirectory": "book"
}
```

## Cloudflare Pages

构建设置:
- 构建命令: `curl -sSL https://github.com/rust-lang/mdBook/releases/latest/download/mdbook-x86_64-unknown-linux-gnu.tar.gz | tar -xz && ./mdbook build`
- 输出目录: `book`

## 自定义域名

### GitHub Pages
```toml
[output.html]
cname = "docs.example.com"
```

### 其他平台
按平台文档配置 DNS CNAME 记录指向平台提供的域名。

## 缓存优化 (GitHub Actions)

```yaml
- uses: actions/cache@v4
  with:
    path: |
      ~/.cargo/bin/
      ~/.cargo/registry/
    key: ${{ runner.os }}-cargo-mdbook
```

## 安装预处理器

```yaml
- name: Install preprocessors
  run: |
    cargo install mdbook-mermaid
    cargo install mdbook-toc
```
