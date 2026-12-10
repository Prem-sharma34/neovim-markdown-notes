# Neovim: lightweight editor + notes

A small, fast Neovim 0.12 configuration for coding and note-taking. It aims to
feel like a modern editor without becoming a distribution.

## What you get

- **LSP** via Neovim's built-in client + `nvim-lspconfig` + Mason (servers installed on demand)
- **Completion** with `nvim-cmp` (LSP, paths, buffer words, LSP snippets)
- **Treesitter** highlighting on the Neovim 0.12-compatible `main` branch
- **Fuzzy finding** with `fzf-lua` (files, grep, buffers, recent files, diagnostics, symbols)
- **File explorer** with `neo-tree.nvim` (left sidebar)
- **Git** hunk signs and actions with `gitsigns.nvim`
- **Formatting** on save when the active LSP supports it
- **Editing** niceties: `which-key`, `nvim-surround`, `nvim-autopairs`, indent guides
- **Notes**: daily notes, templates, tag search, markdown formatting, checkbox toggling, in-buffer markdown rendering
- **One theme**: `vscode.nvim` (dark)
- Built-in `gc` commenting (Neovim 0.11+)

No auto-save. Buffers are written only when you save.

## Requirements

- **Neovim 0.12+** (`nvim --version`)
- `git`
- `ripgrep` (`rg`) for grep
- `fzf` for `fzf-lua`
- `tree-sitter` CLI **0.26.1+** for `nvim-treesitter` (not the npm package)
- `curl`, `tar`, and a C compiler for parser/tool installs
- Optional: a Nerd Font. The config uses plain text/Unicode symbols, so it works without one.

## Install

```bash
cd path/to/neovim_notetaking
chmod +x install.sh
./install.sh
```

The installer backs up any existing `~/.config/nvim`, copies `init.lua` and
`lua/`, and creates `~/notes` with a welcome note.

Manual install:

```bash
cp init.lua ~/.config/nvim/init.lua
cp -r lua ~/.config/nvim/lua
```

First launch installs plugins and treesitter parsers, so give it a minute.

## Keybindings

Leader is **Space**.

### Files and search

| Key | Action |
|-----|--------|
| `Space f f` | Find files |
| `Space f g` | Live grep project |
| `Space f r` | Recent files |
| `Space f b` | Buffers |
| `Space f h` | Help tags |
| `Space f d` | Document diagnostics |
| `Space f s` | Document symbols |
| `Space e` | Toggle the file sidebar |
| `Space E` | Reveal the current file in the sidebar |

Inside the sidebar:

| Key | Action |
|-----|--------|
| `Enter` | Open file or toggle folder |
| `Space` | Toggle the node under the cursor |
| `a` / `A` | Add file / directory |
| `d` | Delete |
| `r` | Rename |
| `y` / `x` / `p` | Copy / cut / paste |
| `H` | Toggle hidden files |
| `/` | Filter the tree |
| `q` | Close the sidebar |

Starting Neovim with a directory, such as `nvim .`, opens the sidebar automatically.

### Notes

| Key | Action |
|-----|--------|
| `Space n n` | New note |
| `Space n d` | Daily note |
| `Space n f` | Find notes |
| `Space n g` | Search note contents |
| `Space m t` | Toggle task checkbox |
| `Space m l` | Insert markdown link |
| `Space m p` | Toggle in-buffer markdown rendering |
| `Space m b/i/c/s` | Bold / italic / code / strikethrough (visual mode) |

Commands:

```vim
:NotesByTag work
:NewTemplate meeting
:NewTemplate project
:NewTemplate idea
```

### Buffers, windows, terminal

| Key | Action |
|-----|--------|
| `Tab` / `Shift Tab` | Next / previous buffer |
| `Space b d` | Delete buffer |
| `Ctrl h/j/k/l` | Move between windows |
| `Space s v` | Vertical split |
| `Space s h` | Horizontal split |
| `Space s c` | Close split |
| `Space t t` | Open terminal |
| `Alt l` | Terminal normal mode |

### Editing

| Key | Action |
|-----|--------|
| `gc` | Toggle comment (built-in) |
| `ys`, `cs`, `ds` | Add / change / delete surround |
| `Alt j` / `Alt k` | Move line (or selection) down / up |
| `Space w`, `Ctrl s` | Save |
| `Space n h` | Clear search highlight |
| `Space u f` | Toggle format-on-save |

### LSP (when a server is attached)

| Key | Action |
|-----|--------|
| `gd` / `gD` | Definition / declaration |
| `gr` / `gi` | References / implementation |
| `K` | Hover documentation |
| `Space r n` | Rename symbol |
| `Space c a` | Code action |
| `Space c f` | Format buffer |
| `Space t d` | Line diagnostics |
| `[d` / `]d` | Previous / next diagnostic |
| `[e` / `]e` | Previous / next error |

### Git

| Key | Action |
|-----|--------|
| `]c` / `[c` | Next / previous hunk |
| `Space h s` | Stage hunk |
| `Space h r` | Reset hunk |
| `Space h p` | Preview hunk |
| `Space h b` | Blame line |
| `Space h d` | Diff this |

## Language servers

Servers are intentionally **not** installed automatically, to keep the setup
small. Install only what you use:

```vim
:MasonInstall lua-language-server
:MasonInstall pyright
:MasonInstall typescript-language-server
:MasonInstall gopls
:MasonInstall rust-analyzer
:MasonInstall clangd
:MasonInstall bash-language-server
:MasonInstall yaml-language-server
:MasonInstall json-lsp
```

Mason-installed servers are enabled automatically. Servers already on `$PATH`
are enabled too. Check status with `:checkhealth vim.lsp` or `:Mason`.

### Treesitter parsers

Installed by default: bash, c, cpp, css, go, html, javascript, json, lua,
markdown, markdown_inline, python, rust, toml, tsx, typescript, vim, vimdoc,
yaml.

Add more with:

```vim
:TSInstall <language>
```

## Structure

```
~/.config/nvim/
├── init.lua
└── lua/
    ├── config/
    │   ├── keymaps.lua
    │   ├── lazy.lua
    │   ├── notes.lua
    │   └── options.lua
    └── plugins/
        ├── completion.lua
        ├── editor.lua
        ├── explorer.lua
        ├── finder.lua
        ├── lsp.lua
        ├── markdown.lua
        ├── theme.lua
        ├── treesitter.lua
        └── ui.lua
```

## Performance

On the development machine (Neovim 0.12.6):

- Startup: roughly 20–50 ms
- Plugins: 21
- Plugin + parser disk use: ~76 MB (down from ~90 MB)
- No language server starts unless a matching filetype is opened and its binary exists

## Troubleshooting

```vim
:checkhealth
:Lazy
:Mason
```

- **Icons look like boxes**: the config uses plain text/Unicode symbols, not Nerd
  Font glyphs. If you install a Nerd Font, add `mini.icons` or
  `nvim-web-devicons` and remove the text icon overrides in
  `lua/plugins/markdown.lua` if you want the original render-markdown glyphs.
- **No completion or diagnostics**: install the relevant server with `:MasonInstall`.
- **Treesitter errors**: run `:TSUpdate`, then `:checkhealth nvim-treesitter`.
- **Reset plugins**: remove `~/.local/share/nvim/lazy` and `~/.config/nvim/lazy-lock.json`,
  then restart Neovim.

## Customize

- Options: `lua/config/options.lua`
- Keymaps: `lua/config/keymaps.lua`
- Plugins: `lua/plugins/*.lua`
- Notes behaviour: `lua/config/notes.lua`
- Add a theme: add a spec in `lua/plugins/theme.lua` and change the `colorscheme` call.
