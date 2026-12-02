-- ============================================================================
-- Plugins
-- ============================================================================

vim.pack.add({
    -- tpope
    "https://github.com/tpope/vim-sensible",
    "https://github.com/tpope/vim-dispatch",
    "https://github.com/tpope/vim-fugitive",
    "https://github.com/X3eRo0/dired.nvim",

    -- VimTeX
    {
        src = "https://github.com/lervag/vimtex",
        version = "v2.15",
    },

    -- Completion / LSP
    "https://github.com/sheerun/vim-polyglot",
    "https://github.com/prabirshrestha/vim-lsp",
    "https://github.com/mattn/vim-lsp-settings",
    "https://github.com/prabirshrestha/asyncomplete.vim",

    -- Colorschemes
    "https://github.com/drsooch/gruber-darker-vim",
    "https://github.com/sainnhe/gruvbox-material",
    "https://github.com/chriskempson/base16-vim",
    "https://github.com/rktjmp/lush.nvim",
    "https://github.com/zenbones-theme/zenbones.nvim",
    "https://github.com/webhooked/kanso.nvim",
    "https://codeberg.org/turysaz/vim-zenmode",
    "https://github.com/AlessandroYorba/Alduin",
    "https://github.com/ficd0/ashen.nvim",

    -- Markdown
    -- "https://github.com/instant-markdown/vim-instant-markdown",
    "https://github.com/iamcco/markdown-preview.nvim",

    -- R
    "https://github.com/hrsh7th/nvim-cmp",
    "https://github.com/hrsh7th/cmp-nvim-lsp",
    "https://github.com/jalvesaq/cmp-vim-r",
    "https://github.com/jalvesaq/Nvim-R",


    -- Other
    "https://github.com/mattn/emmet-vim",
    "https://github.com/jlanzarotta/colorSchemeExplorer",
    "https://github.com/drjam2005/vim-setmake.vim",
    "https://github.com/kaarmu/typst.vim",
    "https://github.com/jbyuki/venn.nvim",
    "https://github.com/obsidian-nvim/obsidian.nvim",
    "https://github.com/folke/zen-mode.nvim",
})

require("obsidian").setup({
  legacy_commands = false, -- this will be removed in 4.0.0
  workspaces = {
    {
      name = "Study",
      path = "~/Documents/ObsidianNotes",
    }
  },
})

vim.opt.conceallevel = 2

require("cmp").setup.filetype("markdown", {
  sources = {
    { name = "nvim_lsp" },
  },
})


-- ============================================================================
-- General settings
-- ============================================================================

vim.g.mapleader = " "

vim.opt.number = true
vim.opt.relativenumber = true

vim.opt.shiftwidth = 4
vim.opt.tabstop = 4
vim.opt.softtabstop = 4

vim.opt.scrolloff = 4
vim.opt.signcolumn = "no"

vim.opt.hidden = true
vim.opt.wrap = false

vim.opt.autochdir = true

vim.opt.termguicolors = true
vim.opt.background = "dark"

vim.opt.path:append("**")

vim.cmd("filetype plugin on")
vim.cmd("syntax enable")


-- ============================================================================
-- Keymaps
-- ============================================================================

vim.keymap.set("i", "<C-Space>", "<C-x><C-o><C-n><C-n>")

vim.keymap.set("n", "gd", "<cmd>LspDefinition<CR>")
vim.keymap.set("n", "gr", "<cmd>LspReferences<CR>")
vim.keymap.set("n", "K", "<cmd>LspHover<CR>")


-- ============================================================================
-- LSP
-- ============================================================================

vim.g.lsp_signature_help_enabled = 0
vim.g.lsp_signature_help_delay = 0
vim.g.lsp_peek_definition_enabled = 0

vim.g.asyncomplete_auto_completeopt = 0
vim.g.lsp_show_message_request_enabled = 0

vim.g.lsp_document_highlight_enabled = 0
vim.g.lsp_diagnostics_virtual_text_enabled = 0

vim.api.nvim_create_autocmd("FileType", {
    pattern = "*",
    callback = function()
        vim.opt_local.omnifunc = "lsp#complete"
    end,
})


-- ============================================================================
-- Filetype-specific settings
-- ============================================================================

vim.api.nvim_create_autocmd("FileType", {
    pattern = { "c", "cpp", "python", "javascript" },
    callback = function()
        vim.opt_local.path:append("**")
    end,
})


-- ============================================================================
-- VimTeX
-- ============================================================================

vim.g.vimtex_view_method = "zathura"
vim.g.vimtex_view_forward_search_on_start = 0

vim.g.vimtex_compiler_latexmk = {
    aux_dir = "/home/james/.texfiles",
    build_dir = "out",
}


-- ============================================================================
-- Markdown
-- ============================================================================

vim.g.instant_markdown_slow = 1
vim.g.instant_markdown_autostart = 0
vim.g.instant_markdown_allow_unsafe_content = 1
vim.g.instant_markdown_allow_external_content = 1
vim.g.instant_markdown_logfile = "/tmp/instant_markdown.log"
vim.g.instant_markdown_autoscroll = 1
vim.g.instant_markdown_port = 8888

-- vim.g.instant_markdown_theme = "dark"


-- ============================================================================
-- Colorscheme
-- ============================================================================

-- vim.cmd("colorscheme base16-atelier-plateau")
vim.cmd("colorscheme gruvbox-material")

vim.api.nvim_set_hl(0, "Normal", {
    bg = "NONE",
})

vim.api.nvim_set_hl(0, "StatusLine", {
    fg = "#d0d0d0",
    bg = "#1c1c1c",
})

vim.api.nvim_set_hl(0, "StatusLineNC", {
    fg = "#707070",
    bg = "#121212",
})

vim.api.nvim_set_hl(0, "Macro", {
    fg = "#777777",
})

vim.api.nvim_set_hl(0, "PreProc", {
    fg = "#777777",
})

vim.api.nvim_set_hl(0, "Include", {
    fg = "#777777",
})

vim.api.nvim_set_hl(0, "LineNr", {
    fg = "#808080",
    bg = "NONE",
})

vim.api.nvim_set_hl(0, "VertSplit", {
    fg = "#676767",
    bg = "NONE",
})

vim.api.nvim_set_hl(0, "EndOfBuffer", {
    bg = "NONE",
})

vim.api.nvim_set_hl(0, "Function", {
    fg = "#dddddd",
})

vim.api.nvim_set_hl(0, "LspErrorHighlight", {
    fg = "#ff6c6b",
    bg = "NONE",
    underline = true,
})

vim.api.nvim_set_hl(0, "LspWarningHighlight", {
    fg = "#ECBE7B",
    bg = "NONE",
    underline = true,
})

vim.api.nvim_set_hl(0, "cppSTLvariable", {
    fg = "#ffffff",
})

require("zen-mode").setup({
        window = {
            width = 0.7
        }
    })

