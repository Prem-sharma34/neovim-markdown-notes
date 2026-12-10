-- Sidebar file explorer (neo-tree). Loaded on demand so it costs nothing at
-- startup. Plain-text icons are used so it looks correct without a Nerd Font.
return {
  {
    "nvim-neo-tree/neo-tree.nvim",
    branch = "v3.x",
    cmd = "Neotree",
    dependencies = {
      "nvim-lua/plenary.nvim",
      "MunifTanjim/nui.nvim",
    },
    opts = {
      close_if_last_window = true,
      popup_border_style = "rounded",
      enable_git_status = true,
      enable_diagnostics = true,
      sort_case_insensitive = true,
      default_component_configs = {
        indent = {
          indent_size = 2,
          padding = 1,
          with_markers = true,
          indent_marker = "│",
          last_indent_marker = "└",
          highlight = "NeoTreeIndentMarker",
          with_expanders = false,
          expander_collapsed = "▸",
          expander_expanded = "▾",
          expander_highlight = "NeoTreeExpander",
        },
        icon = {
          folder_closed = "▸",
          folder_open = "▾",
          folder_empty = "▸",
          folder_empty_open = "▾",
          selected = "",
          default = "·",
          use_filetype = false,
        },
        modified = { symbol = "+" },
        name = {
          highlight_opened_files = true,
        },
        git_status = {
          symbols = {
            added = "+",
            modified = "~",
            deleted = "-",
            renamed = "→",
            untracked = "?",
            ignored = "",
            unstaged = "!",
            staged = "✓",
            conflict = "!",
          },
        },
        diagnostics = {
          symbols = { hint = "H", info = "I", warn = "W", error = "E" },
        },
        file_size = { enabled = false },
        type = { enabled = false },
        last_modified = { enabled = false },
      },
      window = {
        position = "left",
        width = 32,
        mappings = {
          ["q"] = "close_window",
          ["?"] = "show_help",
        },
      },
      filesystem = {
        filtered_items = {
          visible = false,
          hide_dotfiles = true,
          hide_gitignored = true,
        },
        follow_current_file = { enabled = true },
        hijack_netrw_behavior = "open_default",
      },
    },
  },
}
