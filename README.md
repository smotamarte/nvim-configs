# Neovim Configuration (`v0.13+`)

Minimal, native-first Neovim configuration built around Neovim `v0.13+` primitives:
- **Package management:** Built-in `vim.pack` (`nvim-pack-lock.json`)
- **Completion:** Native `'autocomplete'`, `vim.lsp.completion`, and command-line `wildtrigger()`
- **LSP:** Native `vim.lsp.enable()` + `lsp/<server>.lua` overrides + built-in `gr*` defaults
- **Highlighting:** Native `vim.treesitter.start()`

---

## Repository Layout

```text
~/.config/nvim/
├── init.lua                # Leader keys, core requires, vim.pack declarations, colorscheme
├── nvim-pack-lock.json     # Reproducible plugin lockfile managed by vim.pack
├── lsp/                    # Per-server LSP settings (auto-merged by Neovim)
│   ├── lua_ls.lua
│   └── rust_analyzer.lua
├── lua/config/             # Editor-only modules (zero plugin dependencies)
│   ├── options.lua         # Gutter and native completion options
│   ├── keymaps.lua         # Core buffer, clipboard, and window split mappings
│   ├── autocmds.lua        # Core autocommands (yank highlight)
│   └── statuscolumn.lua    # Dual absolute + relative line number gutter
└── plugin/                 # Auto-sourced feature & plugin modules
    ├── completion.lua      # Native LSP, insert-mode, and cmdline completion ergonomics
    ├── git.lua             # Gitsigns, Neogit, and Diffview setup + mappings
    ├── lsp.lua             # Enabled language servers, gd/<Leader>f, <Leader>li
    ├── nvim-tree.lua       # File explorer sidebar + smart :q
    ├── telescope.lua       # Fuzzy finder setup + <Leader>f* mappings
    └── treesitter.lua      # Parser installation & native Treesitter highlighting
```

---

## Dependencies

### System Tools
- **Neovim** `v0.13.0+`
- **Git** (used by `vim.pack`)
- **C compiler** (`clang` or `gcc`) & **`tree-sitter` CLI** (for building non-bundled Treesitter parsers)
- **`ripgrep`** (`rg`, used by Telescope `live_grep`)
- **Nerd Font** (for UI and file icons)

### Language Servers
- **C / C++:** `clangd`
- **Java:** `jdtls`
- **JavaScript / TypeScript:** `typescript-language-server` (`ts_ls`)
- **Lua:** `lua-language-server` (`lua_ls`)
- **Python:** `pyright`
- **Rust:** `rust-analyzer`

### Plugins (`vim.pack`)
| Plugin | Purpose |
| :--- | :--- |
| [gruvbox.nvim](https://github.com/ellisonleao/gruvbox.nvim) | Colorscheme with native Treesitter & LSP highlights |
| [nvim-web-devicons](https://github.com/nvim-tree/nvim-web-devicons) | Filetype icons |
| [plenary.nvim](https://github.com/nvim-lua/plenary.nvim) | Shared Lua utility library (required by Telescope) |
| [nvim-lspconfig](https://github.com/neovim/nvim-lspconfig) | Default `lsp/` server definitions |
| [nvim-treesitter](https://github.com/nvim-treesitter/nvim-treesitter) | Parser installer (`java`, `javascript`, `python`, `rust`) |
| [telescope.nvim](https://github.com/nvim-telescope/telescope.nvim) | Fuzzy finder for files, grep, buffers, and help |
| [nvim-tree.lua](https://github.com/nvim-tree/nvim-tree.lua) | File explorer sidebar |
| [gitsigns.nvim](https://github.com/lewis6991/gitsigns.nvim) | Git gutter signs, blame, and inline diff toggles |
| [diffview.nvim](https://github.com/sindrets/diffview.nvim) | Side-by-side Git diff viewer |
| [neogit](https://github.com/NeogitOrg/neogit) | Interactive Git client |

Manage plugins with built-in commands:
- `:packupdate` — Fetch updates and review changelog before confirming with `:write`
- `:packupdate ++offline` — Inspect installed plugins and revisions
- `:checkhealth vim.pack` — Verify package health

---

## Keymaps (`<Leader>` = `Space`)

### Core & Windows
| Key | Mode | Action |
| :--- | :--- | :--- |
| `<Leader>w` / `<Leader>q` / `<Leader>x` | `n` | Save / Quit / Save & quit |
| `<Leader>y` | `v` | Yank selection to system clipboard |
| `<Leader>sv` / `<Leader>sh` | `n` | Split vertically / horizontally |
| `<Leader>se` / `<Leader>sx` | `n` | Equalize splits / Close split |
| `<Leader>h` `j` `k` `l` | `n` | Focus window left / below / above / right |

### Navigation & Git
| Key | Mode | Action |
| :--- | :--- | :--- |
| `<Leader>e` | `n` | Toggle `nvim-tree` file explorer |
| `<Leader>ff` / `<Leader>fg` | `n` | Telescope find files / live grep |
| `<Leader>fb` / `<Leader>fh` | `n` | Telescope open buffers / help tags |
| `<Leader>gg` | `n` | Open Neogit status |
| `<Leader>gb` / `<Leader>gB` / `<Leader>gd` | `n` | Toggle blame buffer / inline blame / inline diff |

### LSP & Completion (Built-in Defaults + Custom)
| Key | Mode | Source | Action |
| :--- | :--- | :--- | :--- |
| `K` | `n` | Built-in | Hover documentation |
| `gd` | `n` | Custom | Go to definition |
| `grr` / `gri` / `grt` | `n` | Built-in | References / Implementation / Type definition |
| `grn` / `gra` | `n` / `n,v` | Built-in | Rename symbol / Code action |
| `gO` | `n` | Built-in | Document symbols |
| `<C-s>` | `i` | Built-in | Signature help |
| `<Leader>f` | `n` | Custom | Format buffer via LSP |
| `<Leader>li` | `n` | Custom | Show active LSP clients for buffer |
| `<Tab>` / `<S-Tab>` | `i,s` | Custom | Cycle completion menu or jump snippet tabstops |
| `<CR>` / `<C-y>` | `i` | Custom / Built-in | Confirm selected completion item |
| `<C-Space>` | `i` | Custom | Manually trigger completion menu |
