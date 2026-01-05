# 主题与样式定制

## 内置主题

mdBook 提供 5 种内置主题:
- `light` - 浅色主题
- `rust` - Rust 风格棕色
- `coal` - 深灰色
- `navy` - 深蓝色
- `ayu` - Ayu 暗色主题

配置默认主题:
```toml
[output.html]
default-theme = "light"
preferred-dark-theme = "navy"  # 系统暗色模式时使用
```

## 自定义主题

### 初始化主题目录
```bash
mdbook init --theme
```

### 主题目录结构
```
theme/
├── index.hbs          # 主 HTML 模板
├── head.hbs           # <head> 额外内容
├── header.hbs         # 页面顶部内容
├── redirect.hbs       # 重定向页面模板
├── css/
│   ├── chrome.css     # UI 样式
│   ├── general.css    # 通用样式
│   ├── print.css      # 打印样式
│   └── variables.css  # CSS 变量定义
├── book.js            # 主 JavaScript
├── highlight.js       # 代码高亮
├── highlight.css      # 高亮样式
├── favicon.svg        # 网站图标
├── favicon.png        # 备用图标
└── fonts/             # 字体文件
```

### CSS 变量定制

在 `theme/css/variables.css` 中定义颜色:
```css
.light {
    --bg: #ffffff;
    --fg: #333333;
    --sidebar-bg: #fafafa;
    --sidebar-fg: #333333;
    --links: #4183c4;
    --inline-code-color: #c7254e;
    --code-bg: #f5f5f5;
}

.navy {
    --bg: #161923;
    --fg: #bcbdd0;
    --sidebar-bg: #282d3f;
}
```

### 添加自定义 CSS/JS

无需覆盖整个主题:
```toml
[output.html]
additional-css = ["custom.css", "another.css"]
additional-js = ["custom.js"]
```

## Handlebars 模板

### index.hbs 可用变量

```handlebars
{{title}}              <!-- 页面标题 -->
{{path}}               <!-- 源文件路径 -->
{{content}}            <!-- 渲染后的 HTML 内容 -->
{{path_to_root}}       <!-- 到根目录的相对路径 -->
{{chapters}}           <!-- 章节数据 (JSON) -->
{{language}}           <!-- 语言代码 -->
{{default_theme}}      <!-- 默认主题名 -->
{{#if is_print}}       <!-- 是否打印页面 -->
{{#if search_enabled}} <!-- 是否启用搜索 -->
```

### head.hbs
添加额外的 `<head>` 内容:
```html
<meta name="author" content="Your Name">
<link rel="stylesheet" href="{{path_to_root}}custom.css">
<script src="{{path_to_root}}custom.js"></script>
```

### header.hbs
在页面顶部添加内容:
```html
<div class="warning">This is a draft!</div>
```

### redirect.hbs
自定义重定向页面模板，可用变量:
```handlebars
{{url}}  <!-- 重定向目标 URL -->
```

## 代码高亮

### 自定义高亮主题
替换 `theme/highlight.css`，可从 [highlight.js](https://highlightjs.org/) 获取主题。

### 添加语言支持
替换 `theme/highlight.js`，从 highlight.js 构建包含所需语言的版本。

## 编辑器功能

启用可编辑代码块:
```toml
[output.html.playground]
editable = true
line-numbers = true
```

自定义编辑器样式:
```
theme/
├── editor.js          # 编辑器逻辑 (基于 Ace)
└── editor.css         # 编辑器样式
```

## 图标定制

### Favicon
替换 `theme/favicon.svg` 或 `theme/favicon.png`。

### 菜单图标
使用 Font Awesome 图标:
```toml
[output.html]
git-repository-icon = "fa-gitlab"
```

## 多语言支持

```toml
[book]
language = "zh-CN"
text-direction = "ltr"  # 或 "rtl" (阿拉伯语、希伯来语等)
```

## 404 页面

自定义 404 页面:
```toml
[output.html]
input-404 = "404.md"
```

在 `src/404.md` 创建自定义内容。
