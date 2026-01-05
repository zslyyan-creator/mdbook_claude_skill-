# mdbook_claude_skill

A collection of Claude Code skills designed to work with mdBook, for tasks like book illustration and book creation setup.

## Overview

This repository contains two Claude Code skills that help automate and enhance the process of creating and maintaining documentation books using [mdBook](https://rust-lang.github.io/mdBook/). mdBook is a command-line tool to create books from Markdown files, perfect for product documentation, tutorials, course materials, etc.

## Skills

### 1. `book-illustrator`

A skill for automatically generating illustrations for mdBook chapters by analyzing chapter content.

**Features:**
- Analyzes chapter content to determine appropriate illustration type (architecture diagram, flowchart, comparison diagram, etc.)
- Maintains consistent visual style across all illustrations
- Generates prompt descriptions for image generation
- Follows naming conventions for organized image management

**Use cases:** When writing books, adding diagrams, creating chapter illustrations, or needing visual explanations.

**Triggers:** "illustrate", "add image", "generate diagram", "需要插图", "添加配图"

### 2. `mdbook-create`

A skill for setting up and configuring new mdBook projects with best practices.

**Features:**
- Comprehensive documentation on mdBook configuration (`book.toml`)
- Guidance on structuring `SUMMARY.md` for chapter organization
- Markdown extensions and syntax guidance
- Theme customization and styling options
- CLI command reference and workflow automation
- CI/CD deployment setups

**Use cases:** When starting a new documentation project, configuring existing mdBook projects, or needing reference material for mdBook features.

## Installation

These skills are designed for use with [Claude Code](https://claude.com/claude-code). To install:

1. Ensure you have Claude Code installed and configured
2. Clone this repository or add it as a skill source
3. Follow Claude Code's skill installation process

## Usage

Once installed, the skills become available in your Claude Code environment:

- **For book illustration:** Use triggers like "illustrate this chapter" or "add an image here" while working on mdBook chapters
- **For mdBook setup:** Use triggers related to mdBook configuration, project initialization, or documentation structure

## Project Structure

```
mdbook_claude_skill/
├── skills/
│   ├── book-illustrator/
│   │   ├── SKILL.md          # Skill definition and documentation
│   │   ├── docs/             # Additional documentation
│   │   └── scripts/          # Generation scripts
│   └── mdbook-create/
│       ├── SKILL.md          # Skill definition
│       └── docs/             # Comprehensive mdBook documentation
└── README.md                 # This file
```

## Documentation

Each skill contains detailed documentation:
- `skills/book-illustrator/SKILL.md` - Complete workflow for generating illustrations
- `skills/mdbook-create/SKILL.md` - mdBook setup and configuration guide
- Additional documentation in each skill's `docs/` directory

## Contributing

Contributions are welcome! If you have ideas for improvements or new mdBook-related skills:

1. Fork the repository
2. Create a feature branch
3. Make your changes
4. Submit a pull request

Please ensure any new skills follow the Claude Code skill format and include proper documentation.

## License

This project is provided as-is for use with Claude Code. Refer to Claude Code's terms of service for usage guidelines.

## Acknowledgements

- [mdBook](https://rust-lang.github.io/mdBook/) - The excellent documentation tool from the Rust community
- [Claude Code](https://claude.com/claude-code) - The CLI tool that makes these skills possible
