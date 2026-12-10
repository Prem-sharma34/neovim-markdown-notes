-- Notes workflow: daily notes, templates, tag search, markdown helpers.
local map = vim.keymap.set
local notes_dir = vim.fs.normalize(vim.fn.expand("~/notes"))

vim.fn.mkdir(notes_dir, "p")
vim.fn.mkdir(notes_dir .. "/daily", "p")

local function edit(path)
  vim.cmd({ cmd = "edit", args = { path } })
end

local function new_note()
  local name = vim.fn.input("Note name: ")
  if name == "" then
    return
  end

  local path = vim.fs.normalize(notes_dir .. "/" .. name)
  local base = notes_dir .. "/"
  if path:sub(1, #base) ~= base then
    vim.notify("Note names must stay inside " .. notes_dir, vim.log.levels.ERROR)
    return
  end

  if path:lower():sub(-3) ~= ".md" then
    path = path .. ".md"
  end

  vim.fn.mkdir(vim.fs.dirname(path), "p")
  edit(path)
end

local function daily_note()
  local date = os.date("%Y-%m-%d")
  local path = notes_dir .. "/daily/" .. date .. ".md"
  local exists = vim.fn.filereadable(path) == 1

  edit(path)

  if not exists then
    vim.api.nvim_buf_set_lines(0, 0, -1, false, {
      "# Daily Note - " .. date,
      "",
      "## Tasks",
      "- [ ] ",
      "",
      "## Notes",
      "",
      "## Ideas",
      "",
    })
    vim.cmd("write")
  end
end

local function fzf()
  return require("fzf-lua")
end

local function search_notes()
  if vim.fn.executable("rg") ~= 1 then
    vim.notify("Install ripgrep (rg) to search notes.", vim.log.levels.ERROR)
    return
  end
  fzf().grep({ cwd = notes_dir })
end

-- Note keymaps
map("n", "<leader>nn", new_note, { desc = "New note" })
map("n", "<leader>nd", daily_note, { desc = "Daily note" })
map("n", "<leader>nf", function()
  fzf().files({ cwd = notes_dir })
end, { desc = "Find notes" })
map("n", "<leader>ng", search_notes, { desc = "Search notes" })

-- Markdown formatting (visual selection)
map("v", "<leader>mb", 'c**<C-r>"**<Esc>', { desc = "Bold" })
map("v", "<leader>mi", 'c*<C-r>"*<Esc>', { desc = "Italic" })
map("v", "<leader>mc", 'c`<C-r>"`<Esc>', { desc = "Code" })
map("v", "<leader>ms", 'c~~<C-r>"~~<Esc>', { desc = "Strikethrough" })

-- Toggle a task checkbox.
map("n", "<leader>mt", function()
  local line = vim.api.nvim_get_current_line()
  local row = vim.api.nvim_win_get_cursor(0)[1]
  local new

  if line:match("%[ %]") then
    new = line:gsub("%[ %]", "[x]", 1)
  elseif line:match("%[[xX]%]") then
    new = line:gsub("%[[xX]%]", "[ ]", 1)
  else
    new = line:gsub("^(%s*[-*+]%s+)", "%1[ ] ", 1)
  end

  if new ~= line then
    vim.api.nvim_buf_set_lines(0, row - 1, row, false, { new })
  end
end, { desc = "Toggle checkbox" })

-- Insert a markdown link.
map("n", "<leader>ml", function()
  local url = vim.fn.input("URL: ")
  local text = vim.fn.input("Link text: ")
  if url ~= "" and text ~= "" then
    vim.api.nvim_put({ "[" .. text .. "](" .. url .. ")" }, "c", true, true)
  end
end, { desc = "Insert link" })

-- Toggle in-buffer markdown rendering.
map("n", "<leader>mp", function()
  local ok = pcall(vim.cmd, "RenderMarkdown buf_toggle")
  if not ok then
    vim.notify("render-markdown.nvim is not available", vim.log.levels.WARN)
  end
end, { desc = "Toggle markdown rendering" })

-- Markdown buffer settings + list continuation.
vim.api.nvim_create_autocmd("FileType", {
  pattern = "markdown",
  callback = function()
    vim.opt_local.wrap = true
    vim.opt_local.linebreak = true
    vim.opt_local.spell = true
    vim.opt_local.spelllang = "en"

    vim.keymap.set("i", "<CR>", function()
      local line = vim.api.nvim_get_current_line()
      local col = vim.api.nvim_win_get_cursor(0)[2]

      -- Only continue lists when the cursor is at the end of the line.
      if col < #line then
        return "<CR>"
      end

      -- Empty bullet: remove the marker instead of creating another one.
      local empty_indent = line:match("^(%s*)[-*+]%s*$")
      if empty_indent then
        return string.rep("<BS>", #line - #empty_indent) .. "<CR>"
      end
      empty_indent = line:match("^(%s*)%d+%.%s*$")
      if empty_indent then
        return string.rep("<BS>", #line - #empty_indent) .. "<CR>"
      end

      -- Task list
      local indent, marker, task = line:match("^(%s*)([-*+])%s+%[[ xX]%]%s*(.*)$")
      if marker then
        if task:match("^%s*$") then
          return string.rep("<BS>", #line - #indent) .. "<CR>"
        end
        return "<CR>" .. indent .. marker .. " [ ] "
      end

      -- Plain bullet list
      indent, marker, task = line:match("^(%s*)([-*+])%s+(.*)$")
      if marker then
        if task:match("^%s*$") then
          return string.rep("<BS>", #line - #indent) .. "<CR>"
        end
        return "<CR>" .. indent .. marker .. " "
      end

      -- Numbered list
      local number
      indent, number, task = line:match("^(%s*)(%d+)%.%s+(.*)$")
      if number then
        if task:match("^%s*$") then
          return string.rep("<BS>", #line - #indent) .. "<CR>"
        end
        local next_number = tonumber(number)
        if next_number then
          return "<CR>" .. indent .. (next_number + 1) .. ". "
        end
      end

      return "<CR>"
    end, { expr = true, buffer = true, desc = "Continue markdown list" })
  end,
})

-- :NotesByTag work
vim.api.nvim_create_user_command("NotesByTag", function(opts)
  local tag = opts.args
  if tag == "" then
    tag = vim.fn.input("Tag: ")
  end
  if tag ~= "" then
    fzf().grep({ cwd = notes_dir, search = "#" .. tag })
  end
end, { nargs = "?" })

-- :NewTemplate meeting|project|idea
vim.api.nvim_create_user_command("NewTemplate", function(opts)
  local template_type = opts.args
  local current_file = vim.api.nvim_buf_get_name(0)

  if vim.bo.modified or (current_file ~= "" and vim.fn.filereadable(current_file) == 1) then
    vim.notify("Templates can only be applied to a new, unmodified buffer.", vim.log.levels.WARN)
    return
  end

  local templates = {
    meeting = {
      "# Meeting Notes - " .. os.date("%Y-%m-%d"),
      "",
      "**Date:** " .. os.date("%Y-%m-%d %H:%M"),
      "**Attendees:** ",
      "",
      "## Agenda",
      "",
      "## Discussion",
      "",
      "## Action Items",
      "- [ ] ",
      "",
      "## Next Steps",
      "",
    },
    project = {
      "# Project: ",
      "",
      "**Status:** Planning",
      "**Created:** " .. os.date("%Y-%m-%d"),
      "",
      "## Overview",
      "",
      "## Goals",
      "",
      "## Tasks",
      "- [ ] ",
      "",
      "## Resources",
      "",
      "## Notes",
      "",
    },
    idea = {
      "# Idea: ",
      "",
      "**Date:** " .. os.date("%Y-%m-%d"),
      "**Tags:** #idea",
      "",
      "## Description",
      "",
      "## Potential",
      "",
      "## Next Steps",
      "",
    },
  }

  local lines = templates[template_type]
  if not lines then
    vim.notify("Unknown template type. Available: meeting, project, idea", vim.log.levels.ERROR)
    return
  end

  vim.api.nvim_buf_set_lines(0, 0, -1, false, lines)
  vim.bo.filetype = "markdown"
end, { nargs = 1 })
