# nvim-from-scratch

A personal Neovim configuration built from scratch using Lua and [Lazy.nvim](https://github.com/folke/lazy.nvim).

The goal is to build a lightweight, modular, and customizable development environment while understanding how the different parts of Neovim fit together.

## Features

- **Plugin management:** Lazy.nvim for managing plugins.
- **File explorer:** Neo-tree with a customized floating and sidebar interface.
- **Colorschemes:** A curated collection of themes, loaded on demand.
- **Theme switching:** Themery for interactively browsing and switching colorschemes.
- **Keymaps:** Custom keyboard mappings organized separately.
- **Editor options:** Personal settings for indentation, line numbers, search, and editing behavior.
- **Modular configuration:** Configuration separated into logical Lua modules.

## Repository Structure

```text
.
├── init.lua
├── lazy-lock.json
└── lua/
    ├── config/
    │   ├── keymaps.lua
    │   ├── lazy.lua
    │   └── options.lua
    └── plugins/
        ├── colorschemes.lua
        ├── neo-tree.lua
        └── themery.lua
```

## Requirements

- [Neovim](https://neovim.io/)
- Git
- A [Nerd Font](https://www.nerdfonts.com/) for icons
- A terminal with true-color support

## Installation

Clone the repository:

```bash
git clone git@github.com:SlimyVenom/nvim-from-scratch.git ~/.config/nvim_from_scratch
```

Launch the configuration:

```bash
NVIM_APPNAME=nvim_from_scratch nvim
```

Lazy.nvim will bootstrap itself and install the configured plugins.

## Updating

Navigate to the configuration directory:

```bash
cd ~/.config/nvim_from_scratch
git pull
```

Then open Neovim and run:

```vim
:Lazy sync
```

## Customization

Configuration is organized into two main directories:

- `lua/config/` contains core Neovim settings, keymaps, and plugin-manager initialization.
- `lua/plugins/` contains individual plugin specifications and their configurations.

The plugin lockfile, `lazy-lock.json`, tracks plugin versions to help maintain reproducible setups.

## Philosophy

This is an evolving personal project.

Rather than relying on a preconfigured Neovim distribution, the aim is to understand and build the editor environment piece by piece, keeping the configuration modular and maintaining control over the tools and plugins being used.
