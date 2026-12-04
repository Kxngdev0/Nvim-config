# Nvim-config

My personal **zero-plugin, pure Lua Neovim configuration** tailored for **Go development, log analysis, and fast server workflows**.

## Why Zero-Plugin?
- **No Plugin Overhead:** Uses native Neovim APIs (`vim.lsp`, `vim.opt`, `vim.keymap`) with zero third-party plugin managers.
- **Server-Ready:** Clone and run directly on remote servers over SSH without waiting for plugin downloads, lockfiles, or broken dependencies.
- **Easy to Audit & Maintain:** Every line of behavior lives in plain Lua files that are easy to read, debug, and customize.

## Project Structure

```text
nvim/
├── init.lua              # Entry point loading core modules
└── lua/
    ├── options.lua       # Editor options, indentation, search, and UI/colorscheme
    ├── keymaps.lua       # Leader key and custom shortcuts
    └── lspconfig.lua     # Native LSP setup for Go (gopls) and Lua (lua_ls)
```
