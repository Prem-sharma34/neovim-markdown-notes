-- General keymaps. Plugin-specific maps live next to their plugin config.
local map = vim.keymap.set

-- Saving / quitting
map("n", "<leader>w", "<Cmd>update<CR>", { desc = "Save buffer" })
map("n", "<C-s>", "<Cmd>update<CR>", { desc = "Save buffer" })
map("i", "<C-s>", "<C-o>:update<CR>", { desc = "Save buffer" })
map("n", "<leader>q", "<Cmd>quit<CR>", { desc = "Quit window" })
map("n", "<leader>Q", "<Cmd>quitall<CR>", { desc = "Quit all" })

-- Window navigation
map("n", "<C-h>", "<C-w>h", { desc = "Window left" })
map("n", "<C-j>", "<C-w>j", { desc = "Window down" })
map("n", "<C-k>", "<C-w>k", { desc = "Window up" })
map("n", "<C-l>", "<C-w>l", { desc = "Window right" })

-- Splits
map("n", "<leader>sv", "<Cmd>vsplit<CR>", { desc = "Split vertical" })
map("n", "<leader>sh", "<Cmd>split<CR>", { desc = "Split horizontal" })
map("n", "<leader>sc", "<Cmd>close<CR>", { desc = "Close split" })

-- Buffers
map("n", "<Tab>", "<Cmd>bnext<CR>", { desc = "Next buffer" })
map("n", "<S-Tab>", "<Cmd>bprevious<CR>", { desc = "Previous buffer" })
map("n", "<leader>bd", "<Cmd>bdelete<CR>", { desc = "Delete buffer" })

-- Keep selection while indenting.
map("v", "<", "<gv", { desc = "Indent left" })
map("v", ">", ">gv", { desc = "Indent right" })

-- Move lines up/down.
map("n", "<A-j>", "<Cmd>m .+1<CR>==", { desc = "Move line down" })
map("n", "<A-k>", "<Cmd>m .-2<CR>==", { desc = "Move line up" })
map("v", "<A-j>", ":m '>+1<CR>gv=gv", { desc = "Move selection down" })
map("v", "<A-k>", ":m '<-2<CR>gv=gv", { desc = "Move selection up" })

-- Clear search highlight
map("n", "<leader>nh", "<Cmd>noh<CR>", { desc = "Clear search highlight" })

-- Sidebar file explorer (neo-tree)
map("n", "<leader>e", "<Cmd>Neotree toggle left<CR>", { desc = "Toggle file sidebar" })
map("n", "<leader>E", "<Cmd>Neotree reveal left<CR>", { desc = "Reveal current file in sidebar" })

-- Terminal
map("n", "<leader>tt", function()
  vim.cmd("botright split")
  vim.cmd("terminal")
  vim.cmd("startinsert")
end, { desc = "Open terminal" })
map("t", "<A-l>", "<C-\\><C-n>", { desc = "Terminal normal mode" })

-- Fuzzy finding. These require fzf-lua only when invoked.
local function fzf(name, opts)
  return function()
    local ok, mod = pcall(require, "fzf-lua")
    if not ok then
      vim.notify("fzf-lua is not available", vim.log.levels.ERROR)
      return
    end
    mod[name](opts)
  end
end

map("n", "<leader>ff", fzf("files"), { desc = "Find files" })
map("n", "<leader>fg", fzf("live_grep"), { desc = "Grep project" })
map("n", "<leader>fr", fzf("oldfiles"), { desc = "Recent files" })
map("n", "<leader>fb", fzf("buffers"), { desc = "Buffers" })
map("n", "<leader>fh", fzf("help_tags"), { desc = "Help" })
map("n", "<leader>fd", fzf("diagnostics_document"), { desc = "Document diagnostics" })
map("n", "<leader>fs", fzf("lsp_document_symbols"), { desc = "Document symbols" })

-- Keep terminal mode friendly: Alt-l gets you back to normal mode.

-- Starting Neovim with a directory (for example `nvim .`) opens the sidebar.
vim.api.nvim_create_autocmd("VimEnter", {
  callback = function()
    local arg = vim.fn.argv(0)
    if arg ~= "" and vim.fn.isdirectory(arg) == 1 then
      vim.cmd("Neotree show")
    end
  end,
})
