vim.cmd("autocmd!")

vim.cmd("syntax enable")
vim.cmd("filetype plugin indent on")

vim.scriptencoding = "utf-8"
vim.opt.encoding = "utf-8"
vim.opt.fileencoding = "utf-8"

vim.opt.swapfile = false
vim.opt.backup = false
vim.opt.writebackup = false
vim.opt.shadafile = "None"
vim.opt.undofile = false

vim.opt.tabstop = 2
vim.opt.shiftwidth = 2
vim.opt.softtabstop = 2
vim.opt.expandtab = true
vim.opt.number = true
vim.opt.relativenumber = true
vim.opt.cursorline = true

vim.opt.termguicolors = true

require("tokyonight").setup({
  transparent = true,
  terminal_colors = true,

  styles = {
    comments = { italic = true },
    keywords = { italic = true },
    functions = {},
    variables = {},
  },

  sidebars = { "qf", "help", "terminal" },

  dim_inactive = false,

  lualine_bold = true,

  on_colors = function(colors)
    colors.border = colors.blue
  end,

  on_highlights = function(hl, colors)
    hl.CursorLine = { bg = colors.bg_highlight }
    hl.LineNr = { fg = colors.comment }
    hl.CursorLineNr = { fg = colors.orange, bold = true }

    hl.Comment = { fg = colors.comment, italic = true }

    hl.Visual = {
      bg = colors.bg_visual,
    }

    hl.Search = {
      fg = colors.bg,
      bg = colors.yellow,
    }

    hl.MatchParen = {
      fg = colors.blue,
      bold = true,
      underline = true,
    }
  end,
})

vim.cmd("colorscheme tokyonight")

vim.keymap.set("n", "<S-l>", "gt")
vim.keymap.set("n", "<S-h>", "gT")
vim.keymap.set("n", "<S-j>", "10<C-e>")
vim.keymap.set("n", "<S-k>", "10<C-y>")

vim.opt.clipboard = "unnamedplus"
