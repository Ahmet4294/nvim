require("remap")
require("packer_config")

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
" ===== GENEL =====
highlight Normal         guifg=#c9d1d9   guibg=NONE
highlight Comment        guifg=#8b949e   gui=italic

" ===== LITERAL =====
highlight String         guifg=#a5d6ff
highlight Character      guifg=#a5d6ff
highlight Number         guifg=#79c0ff
highlight Boolean        guifg=#79c0ff
highlight Float          guifg=#79c0ff
highlight Constant       guifg=#ffa657

" ===== IDENTIFIER =====
highlight Identifier     guifg=#c9d1d9
highlight Function       guifg=#d2a8ff

" ===== STATEMENT =====
highlight Statement      guifg=#ff7b72
highlight Keyword        guifg=#ff7b72
highlight Conditional    guifg=#ff7b72
highlight Repeat         guifg=#ff7b72
highlight Operator       guifg=#c9d1d9

" ===== PREPROC =====
highlight PreProc        guifg=#79c0ff
highlight Include        guifg=#79c0ff
highlight Define         guifg=#79c0ff
highlight Macro          guifg=#79c0ff

" ===== TYPE =====
highlight Type           guifg=#7ee787
highlight StorageClass   guifg=#7ee787
highlight Structure      guifg=#7ee787
highlight Typedef        guifg=#7ee787
]]

vim.g.mapleader = " "
vim.keymap.set("n", "<leader>e", vim.cmd.Ex)

-- ==================================================
-- TAB / INDENT
-- ==================================================
vim.opt.tabstop = 2
vim.opt.shiftwidth = 2
vim.opt.softtabstop = 2
vim.opt.expandtab = true
vim.opt.autoindent = true
vim.opt.smartindent = false

vim.cmd("filetype plugin indent on")
vim.g.editorconfig = false

-- ==================================================
-- AUTOCMD GROUP (TEMİZ BAŞLANGIÇ)
-- ==================================================
local group = vim.api.nvim_create_augroup("CleanWhitespace", { clear = true })

-- ==================================================
-- FAZLA BOŞLUK TEMİZLİĞİ (SAF LUA)
-- ==================================================
vim.api.nvim_create_autocmd("BufWritePre", {
  group = group,
  pattern = "*",
  callback = function()
    local lines = vim.api.nvim_buf_get_lines(0, 0, -1, false)
    if #lines == 0 then return end

    local new_lines = {}
    local empty_count = 0

    for _, line in ipairs(lines) do
      -- satır sonu space / tab temizle
      local cleaned = line:gsub("[ \t]+$", "")

      if cleaned == "" then
        empty_count = empty_count + 1
        -- en fazla 1 boş satıra izin ver
        if empty_count <= 1 then
          table.insert(new_lines, "")
        end
      else
        empty_count = 0
        table.insert(new_lines, cleaned)
      end
    end

    vim.api.nvim_buf_set_lines(0, 0, -1, false, new_lines)
  end,
})

-- ==================================================
-- UI
-- ==================================================
vim.opt.number = true
vim.opt.signcolumn = "yes"

vim.api.nvim_create_autocmd("BufWritePre", {
  pattern = "*",
  callback = function()
    local view = vim.fn.winsaveview()
    vim.cmd("normal! gg=G")
    vim.fn.winrestview(view)
  end,
})

vim.api.nvim_create_autocmd("BufWritePre", {
  pattern = "*.css",
  callback = function()
    local bufnr = vim.api.nvim_get_current_buf()
    local view = vim.fn.winsaveview()
    local tab = string.rep(" ", vim.o.shiftwidth)
    local indent_level = 0

    for i = 0, vim.api.nvim_buf_line_count(bufnr)-1 do
      local line = vim.api.nvim_buf_get_lines(bufnr, i, i+1, false)[1]
      local stripped = line:gsub("^%s+", "")

      if stripped:find("{") then
        vim.api.nvim_buf_set_lines(bufnr, i, i+1, false, {string.rep(tab, indent_level) .. stripped})
        indent_level = indent_level + 1
      elseif stripped:find("}") then
        indent_level = math.max(indent_level - 1, 0)
        vim.api.nvim_buf_set_lines(bufnr, i, i+1, false, {string.rep(tab, indent_level) .. stripped})
      else
        vim.api.nvim_buf_set_lines(bufnr, i, i+1, false, {string.rep(tab, indent_level) .. stripped})
      end
    end

    vim.fn.winrestview(view)
  end
})
-- Packer'ı yükle (opsiyonel olarak yüklenmemişse hata vermez)
vim.cmd [[packadd packer.nvim]]

-- Packer setup
return require('packer').startup(function(use)
  -- Packer kendisi
  use 'wbthomason/packer.nvim'

  -- Telescope
  use {
    'nvim-telescope/telescope.nvim',
    tag = '0.1.5',
    requires = { 'nvim-lua/plenary.nvim' },
    config = function()
      require('telescope').setup{}
    end
  }

  -- NERDTree
  use 'preservim/nerdtree'

  -- Ayu Mirage renk şeması (arka plan transparan)
  use {
    "Shatur/neovim-ayu",
    config = function()
      require("ayu").setup({
        mirage = true,
        overrides = function()
          return {
            Normal      = { bg = "none" },
            NormalNC    = { bg = "none" },
            NormalFloat = { bg = "none" },
            SignColumn  = { bg = "none" },
            EndOfBuffer = { bg = "none" },
          }
        end,
      })
      vim.cmd("colorscheme ayu-mirage")
    end
  }

  -- Autopairs
  use {
    "windwp/nvim-autopairs",
    config = function()
      require("nvim-autopairs").setup()
    end
  }

  -- Lualine
  use {
    "nvim-lualine/lualine.nvim",
    requires = { "nvim-tree/nvim-web-devicons" }
  }
end)
local builtin = require('telescope.builtin')

vim.keymap.set('n', '<leader>f', builtin.find_files, {})
vim.keymap.set('n', '<leader>g', builtin.live_grep, {})
vim.keymap.set('n', '<leader>b', builtin.buffers, {})
vim.keymap.set("n", "<leader>ps", function()
  builtin.grep_string({ search = vim.fn.input("Grep > ") })
end)

-- Satır taşmasını etkinleştir
vim.opt.wrap = true

-- Uzun satırları kırarken kelime bütünlüğünü koru
vim.opt.linebreak = true

-- devam eden satırları içerir.
vim.opt.breakindent = true
-- =========================
-- NERDTree Ayarları
-- =========================

-- Gizli dosyaları göster
vim.g.NERDTreeShowHidden = 1

-- Minimal UI
vim.g.NERDTreeMinimalUI = 1

-- Tree açıldığında cwd değişsin
vim.g.NERDTreeChDirMode = 2

-- Minimum pencere genişliği
vim.g.NERDTreeWinSize = 30

-- Line number kapalı
vim.g.NERDTreeShowLineNumbers = 0

-- Otomatik ortalama
vim.g.NERDTreeAutoCenter = 1

-- Dosya açıldığında NERDTree kapansın
vim.g.NERDTreeQuitOnOpen = 1

-- =========================
-- Keymap'ler
-- =========================

-- Toggle NERDTree
vim.keymap.set('n', '<leader>e', ':NERDTreeToggle<CR>', { silent = true })

-- Aktif dosyayı tree'de bul
vim.keymap.set('n', '<leader>f', ':NERDTreeFind<CR>', { silent = true })

-- =========================
-- Tree ↔ Dosya geçişi
-- =========================

-- NERDTree içindeyken <leader>e ile dosyaya dön
vim.api.nvim_create_autocmd("FileType", {
  pattern = "nerdtree",
  callback = function()
    vim.keymap.set('n', '<leader>e', '<C-w>l', {
      buffer = true,
      silent = true,
    })
  end
})

--------------------------------------------------
-- MODERN STATUSLINE + BUILD INFO + FILE NAME
--------------------------------------------------

-- Global değişkenler
vim.g.build_file = ""
vim.g.build_status = "" -- "", "OK", "ERR"

-- Lualine kontrolü
local ok, lualine = pcall(require, "lualine")
if not ok then return end

-- Renk paleti (modern, soft)
local colors = {
  fg       = "#c0caf5",
  bg       = "#1f2335",
  green    = "#9ece6a",
  red      = "#f7768e",
  yellow   = "#ffcb6b",
  blue     = "#7aa2f7",
  insert   = "#7dcfff",
  visual   = "#ff9e64",
  replace  = "#ff5370",
  command  = "#c792ea",
}

-- Build component fonksiyonu (renkli)
local function build_component()
  if vim.g.build_file == "" then return "" end
  local icon = ""
  if vim.g.build_status == "ERR" then
    return "%#StatusLineError# "..icon.." "..vim.g.build_file.." "
  elseif vim.g.build_status == "OK" then
    return "%#StatusLineSuccess# "..icon.." "..vim.g.build_file.." "
  else
    return "%#StatusLineWarning# "..icon.." "..vim.g.build_file.." "
  end
end

-- Lualine setup
lualine.setup({
  options = {
    theme = {
      normal  = { a = { fg = colors.fg, bg = colors.bg, gui="bold" } },
      insert  = { a = { fg = colors.bg, bg = colors.insert, gui="bold" } },
      visual  = { a = { fg = colors.bg, bg = colors.visual, gui="bold" } },
      replace = { a = { fg = colors.bg, bg = colors.replace, gui="bold" } },
      command = { a = { fg = colors.bg, bg = colors.command, gui="bold" } },
    },
    component_separators = { left = "", right = "" },
    section_separators = { left = "", right = "" },
    globalstatus = true,
  },
  sections = {
    lualine_a = { "mode" },
    lualine_b = { "branch", "diff" },
    lualine_c = {
      { "filename", path = 1 }, -- Dosya adı her zaman görünür
      build_component,          -- Build durumu
    },
    lualine_x = { "filetype", "encoding", "progress" },
    lualine_y = { "location" },
    lualine_z = {},
  },
})

-- Highlight grupları (renkli)
vim.cmd [[
hi! StatusLineSuccess guifg=#9ece6a guibg=#1f2335 gui=bold
hi! StatusLineError   guifg=#f7768e guibg=#1f2335 gui=bold
hi! StatusLineWarning guifg=#ffcb6b guibg=#1f2335 gui=bold
]]

--------------------------------------------------
-- BUILD KOMUTU
--------------------------------------------------

vim.api.nvim_create_user_command("Build", function()
  local file = vim.fn.expand("%:t")
  local ft = vim.bo.filetype

  vim.g.build_file = file
  vim.g.build_status = "" -- build başlarken boş

  local success = true
  if ft == "javascript" or ft == "typescript" then
    success = vim.fn.system("npm run build") == 0
  elseif ft == "go" then
    success = vim.fn.system("go build " .. file) == 0
  elseif ft == "rust" then
    success = vim.fn.system("cargo build") == 0
  elseif ft == "c" then
    success = vim.fn.system("gcc " .. file) == 0
  else
    print("Bu dosya tipi için build tanımlı değil")
    success = false
  end

  if success then
    vim.g.build_status = "OK"
  else
    vim.g.build_status = "ERR"
  end
end, {})

-- Kısayol <leader>b
vim.keymap.set("n", "<leader>b", ":Build<CR>", { silent = true })

