# lazy-vim-config

My personal Neovim setup. It follows the modular structure that LazyVim popularized, but it isn't LazyVim — it's the same file organization applied to a hand-rolled `lazy.nvim` bootstrap.

## Philosophy

The config is split into two layers:

- **Core settings** live in `lua/config/`. `options.lua` for editor behavior, `keymaps.lua` for global shortcuts, and `lazy.lua`, which bootstraps `lazy.nvim` and loads the rest.
- **Plugins** live in `lua/plugins/`, one file per plugin (or per feature). `lazy.nvim` scans this folder automatically, so there's no registration step. Drop a file in and it loads.

LSP server configs can go in `lsp/`, one file per server, following the Neovim 0.11+ `vim.lsp.config` convention. That's how you keep servers portable without hardcoding them in a single file.

The idea is simple: you clone it, change what you don't like, add what's missing. Nothing is hidden behind an abstraction.

## Requirements

### System packages

On Arch (what I use):

```sudo pacman -S neovim git curl tree-sitter-cli base-devel wl-clipboard imagemagick```

What each one is for:

- `neovim` — 0.11 or newer. The config uses `vim.lsp.config` and `vim.lsp.enable`, which are 0.11 APIs.
- `git` — `lazy.nvim` uses it to clone plugins.
- `curl` — used by `blink.cmp` to download the prebuilt fuzzy matcher, and by `nvim-treesitter` to fetch parsers.
- `tree-sitter-cli` — required by the `main` branch of `nvim-treesitter` to compile parsers.
- `base-devel` — provides `gcc` and `make` for tree-sitter compilation.
- `wl-clipboard` — gives Neovim `wl-copy` and `wl-paste` so `clipboard=unnamedplus` works on Wayland. If you're on X11, use `xclip` or `xsel` instead.
- `imagemagick` — `image.nvim` uses the `magick_cli` processor to prepare images before rendering.

### Nerd Font

The config sets `vim.g.have_nerd_font = true`. You need a Nerd Font installed and selected in your terminal, otherwise icons render as boxes. If you don't want to install one, set it to `false` in `lua/config/options.lua` and most plugins will fall back to text.

### Terminal

For images to render you need a terminal that implements the Kitty Graphics Protocol. Kitty, ghostty, and wezterm work. Konsole does not. If you use Konsole, either remove `lua/plugins/magick-cli.lua` or switch terminals.

### Python LSP

`basedpyright` is installed outside Mason, via `pipx`:

pipx install basedpyright

The reason it's separate is that I want it on the same interpreter as my projects, and I don't want Mason duplicating it. If you prefer Mason, remove it from `nvim-lspconfig.lua` and install it through `:Mason` instead.

### C/C++

`clangd` needs to be on `PATH`:

sudo pacman -S clang


## Installation

1. Back up any existing config first:

mv ~/.config/nvim ~/.config/nvim.bak

2. Clone this repo:

https://github.com/ManuelR78/lazy-vim-config.git ~/.config/nvim

3. Open Neovim. `lazy.nvim` bootstraps itself, then installs all plugins. `nvim-treesitter` compiles its parsers on first launch, which takes a minute.
4. Run `:checkhealth` to verify everything is wired up.

## Structure

```text
~/.config/nvim/
├── init.lua                  # require("config.lazy")
├── lua/
│   ├── config/
│   │   ├── lazy.lua          # bootstrap + require options/keymaps
│   │   ├── options.lua       # vim.o / vim.opt settings
│   │   └── keymaps.lua       # global keymaps
│   └── plugins/              # one file per plugin
└── lsp/                      # optional: per-server configs
```

## Plugin overview

| Plugin | Purpose |
|---|---|
| `blink.cmp` | Completion. Uses the Lua fuzzy matcher (no Rust needed). |
| `nvim-treesitter` (main) | Syntax highlighting and folding, via Neovim's native `vim.treesitter.start()`. |
| `render-markdown.nvim` | Renders markdown with treesitter. |
| `image.nvim` | Inline images in markdown, asciidoc, typst. Kitty backend. |
| `nvim-lspconfig` | LSP defaults. Server configs come from `lsp/` files. |
| `mason.nvim` | Package manager UI. Install servers manually with `:Mason`. |
| `nvim-dap` + `nvim-dap-ui` + `mason-nvim-dap` | Debugging. `mason-nvim-dap` handles adapter installation. |
| `nvim-tree.lua` | File explorer. |
| `zenbones.nvim` | Colorscheme. `forestbones` variant with dark background. |

## Keymaps

`<leader>` is the spacebar.

### General

| Mode | Key | Action |
|---|---|---|
| Normal | `<leader>ee` | Toggle file tree |
| Normal | `<leader>ef` | Reveal current file in tree |
| Normal | `<C-g>` | Open diagnostic float |
| Visual | `>` | Indent and keep selection |
| Visual | `<` | Dedent and keep selection |

### Folding (treesitter)

| Key | Action |
|---|---|
| `za` | Toggle fold under cursor |
| `zo` | Open fold |
| `zc` | Close fold |
| `zR` | Open all folds |
| `zM` | Close all folds |

### Completion (blink.cmp, default preset)

| Key | Action |
|---|---|
| `<C-space>` | Open menu or docs |
| `<C-n>` / `<C-p>` | Next / previous item |
| `<C-y>` | Accept |
| `<C-e>` | Hide menu |
| `<C-k>` | Toggle signature help |

### Debugging

| Key | Action |
|---|---|
| `<F5>` | Start / continue |
| `<F10>` | Step over |
| `<F11>` | Step into |
| `<F12>` | Step out |
| `<leader>b` | Toggle breakpoint |
| `<leader>du` | Toggle DAP UI |

## Notes on portability

I use this config on my own machine, so a few things are opinionated:

- `clangd` and `basedpyright` are enabled by default in `lua/plugins/nvim-lspconfig.lua`. If you don't use them, comment them out or remove the file entirely.
- The `image.nvim` setup assumes Kitty. If you're on a different terminal, adjust or remove `magick-cli.lua`.
- The `pythonPath` function in `nvim-dap.lua` assumes a `.venv` inside the project root. If your setup differs, change that function.

Everything else should work as-is on any Linux system with the packages above.


