vim.scriptencoding = 'utf-8'
vim.opt.encoding = 'utf-8'
vim.opt.fileencoding = 'utf-8'
vim.cmd('set encoding=utf-8')

vim.wo.number = true

vim.opt.title = true
vim.opt.autoindent = true
vim.opt.smartindent = true
vim.opt.hlsearch = true
vim.opt.backup = false
vim.opt.showcmd = true
vim.opt.expandtab = true
vim.opt.smarttab = true
vim.opt.shiftwidth = 2
vim.opt.tabstop = 2
vim.opt.wrap = false
vim.opt.shadafile = 'none'
vim.opt.shada = ''
vim.opt.swapfile = false;
vim.opt.termguicolors = true;

vim.opt.ignorecase = true
vim.opt.smartcase = true
vim.opt.incsearch = true
vim.opt.hlsearch = true

vim.o.scrolloff = 8
vim.o.sidescrolloff = 8

-- Genel renk ayarları
--vim.cmd([[
 --highlight Normal guifg=#FFFFFF guibg=NONE ctermfg=White ctermbg=NONE
  --highlight NonText guifg=#FFFFFF guibg=NONE ctermfg=White ctermbg=NONE
  --highlight LineNr guibg=NONE ctermfg=White ctermbg=NONE
  --highlight Folded guibg=NONE ctermfg=White ctermbg=NONE
  --highlight EndOfBuffer guibg=NONE ctermbg=NONE
--]])

-- init.lua

vim.o.number = true
vim.o.cursorline = true
vim.o.termguicolors = true
vim.cmd [[syntax on]]

-- Satır numaraları
vim.cmd [[
highlight LineNr         guifg=#6b75b3 guibg=NONE
highlight CursorLineNr   guifg=#d0d6ff guibg=NONE
highlight CursorLine     guibg=NONE
]]

-- Parlaklaştırılmış TokyoNight benzeri renkler
vim.cmd [[
highlight Normal         guibg=NONE    guifg=#c0c8ff
highlight Comment        guifg=#6b75b3 gui=italic
highlight Constant       guifg=#ffb86c
highlight Identifier     guifg=#82cfff
highlight Statement      guifg=#caa9ff gui=bold
highlight PreProc        guifg=#82cfff
highlight Type           guifg=#38d3e0
highlight Function       guifg=#7ab2ff gui=bold
highlight Keyword        guifg=#caa9ff gui=bold
highlight String         guifg=#b8e986
highlight Number         guifg=#ffb86c
]]


-- Satır taşmasını etkinleştir
vim.opt.wrap = true

-- Uzun satırları kırarken kelime bütünlüğünü koru
vim.opt.linebreak = true

-- devam eden satırları içerir.
vim.opt.breakindent = true
