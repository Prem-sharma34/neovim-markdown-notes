# Neovim Quick Reference

Leader is **Space**. Press `Space` and wait a moment to see available groups
(`which-key`), or run `:WhichKey` for the full list.

## Notes

```
Space n n    New note (name prompt, saved under ~/notes)
Space n d    Today's daily note
Space n f    Find notes
Space n g    Search inside notes
```

Templates (run in an empty buffer):

```
:NewTemplate meeting
:NewTemplate project
:NewTemplate idea
```

Tags:

```
:NotesByTag work     Search notes for #work
```

Markdown editing (select text first for the formatting keys):

```
Space m b    Bold
Space m i    Italic
Space m c    Inline code
Space m s    Strikethrough
Space m t    Toggle checkbox  [ ] <-> [x]
Space m l    Insert a markdown link
Space m p    Toggle in-buffer markdown rendering
```

Lists continue automatically when you press `Enter` at the end of a line.
Pressing `Enter` on an empty item removes the bullet.

## Files and search

```
Space f f    Find files
Space f g    Live grep the project
Space f r    Recent files
Space f b    Open buffers
Space f h    Help tags
Space f d    Document diagnostics
Space f s    Document symbols
Space e      Toggle the file sidebar
Space E      Reveal the current file in the sidebar
```

Sidebar keys: `Enter` open, `Space` toggle node, `a` add file, `A` add
directory, `d` delete, `r` rename, `y`/`x`/`p` copy/cut/paste, `H` show hidden,
`/` filter, `q` close.

Starting Neovim with a directory (`nvim .`) opens the sidebar automatically.

## Buffers and windows

```
Tab / Shift Tab    Next / previous buffer
Space b d          Delete buffer
Ctrl h/j/k/l       Move between windows
Space s v          Vertical split
Space s h          Horizontal split
Space s c          Close split
Space t t          Open a terminal
Alt l              Leave terminal insert mode
```

## Editing

```
gc                 Toggle comment (built-in)
ys / cs / ds       Add / change / delete surround
Alt j / Alt k      Move line (or selection) down / up
Space w            Save (also Ctrl s)
Space q            Quit window
Space n h          Clear search highlight
Space u f          Toggle format-on-save
u / Ctrl r         Undo / redo
```

## Coding (when an LSP server is attached)

```
gd / gD     Go to definition / declaration
gr / gi     References / implementation
K           Hover documentation
Space r n   Rename symbol
Space c a   Code action
Space c f   Format buffer
Space t d   Line diagnostics
[d / ]d     Previous / next diagnostic
[e / ]e     Previous / next error
```

Language servers are installed on demand, not automatically:

```
:MasonInstall lua-language-server
:MasonInstall pyright
:MasonInstall typescript-language-server
:MasonInstall gopls
:MasonInstall rust-analyzer
:MasonInstall clangd
```

Installed servers and those already on `$PATH` are enabled automatically.

## Git

```
]c / [c     Next / previous hunk
Space h s   Stage hunk
Space h r   Reset hunk
Space h p   Preview hunk
Space h b   Blame line
Space h d   Diff this
```

## Treesitter

Parsers included: bash, c, cpp, css, go, html, javascript, json, lua, markdown,
markdown_inline, python, rust, toml, tsx, typescript, vim, vimdoc, yaml.

```
:TSInstall <language>     Add a parser
:TSUpdate                 Update parsers
```

## Help and maintenance

```
:checkhealth          Diagnose configuration problems
:Lazy                 Plugin manager (install/update/clean)
:Mason                Language server manager
:help                 Neovim help
```

## File locations

```
Config:   ~/.config/nvim/
Notes:    ~/notes/
Daily:    ~/notes/daily/
```

## Common workflows

**Daily journaling**

1. `nvim`
2. `Space n d`
3. Write, then `Space w` to save.

**New project note**

1. `Space n n` and enter a name
2. `:NewTemplate project`
3. Fill it in, `Space w` to save.

**Find an old note**

1. `Space n f`
2. Type part of the name
3. `Enter`
