-- In-buffer markdown rendering. Uses only plain text/Unicode symbols so it
-- does not require a Nerd Font.
--
-- render-markdown ships Nerd Font glyphs for callouts and per-site link icons.
-- Replace them with text so they do not show up as empty boxes here.

local callout_labels = {
  note = "NOTE",
  tip = "TIP",
  important = "IMPORTANT",
  warning = "WARNING",
  caution = "CAUTION",
  abstract = "ABSTRACT",
  summary = "SUMMARY",
  tldr = "TLDR",
  info = "INFO",
  todo = "TODO",
  hint = "HINT",
  success = "SUCCESS",
  check = "CHECK",
  done = "DONE",
  question = "QUESTION",
  help = "HELP",
  faq = "FAQ",
  attention = "ATTENTION",
  failure = "FAILURE",
  fail = "FAIL",
  missing = "MISSING",
  danger = "DANGER",
  error = "ERROR",
  bug = "BUG",
  example = "EXAMPLE",
  quote = "QUOTE",
  cite = "CITE",
}

local callouts = {}
for key, label in pairs(callout_labels) do
  callouts[key] = { rendered = label }
end

-- Keep the per-site link matching, but drop the icon glyph itself.
local link_custom = {}
for _, key in ipairs({
  "web",
  "apple",
  "discord",
  "github",
  "gitlab",
  "google",
  "hackernews",
  "linkedin",
  "microsoft",
  "neovim",
  "reddit",
  "slack",
  "stackoverflow",
  "steam",
  "twitter",
  "wikipedia",
  "x",
  "youtube",
  "youtube_short",
}) do
  link_custom[key] = { icon = "" }
end

return {
  {
    "MeanderingProgrammer/render-markdown.nvim",
    ft = "markdown",
    dependencies = { "nvim-treesitter/nvim-treesitter" },
    opts = {
      heading = {
        sign = false,
        icons = { "# ", "## ", "### ", "#### ", "##### ", "###### " },
      },
      bullet = {
        icons = { "•", "◦", "▪" },
      },
      checkbox = {
        unchecked = { icon = "[ ] " },
        checked = { icon = "[x] " },
        custom = {
          todo = { raw = "[-]", rendered = "[~] ", highlight = "RenderMarkdownTodo" },
        },
      },
      code = {
        sign = false,
        language_icon = false,
      },
      callout = callouts,
      link = {
        image = "[img] ",
        email = "[mail] ",
        hyperlink = "[link] ",
        footnote = { icon = "[^] " },
        wiki = { icon = "[[ ]] " },
        custom = link_custom,
      },
    },
  },
}
