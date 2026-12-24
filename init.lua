-- Basic config

vim.g.mapleader = " "
vim.g.maplocalleader = "\\"

vim.opt.number = true
vim.opt.relativenumber = true

vim.opt.mouse = "a"
vim.opt.cursorline = true

vim.opt.wrap = false

vim.opt.tabstop = 4
vim.opt.softtabstop = 4
vim.opt.shiftwidth = 4
vim.opt.expandtab = true
vim.opt.smartindent = true

vim.opt.swapfile = false
vim.opt.backup = false

vim.opt.hlsearch = false
vim.opt.incsearch = false

vim.opt.updatetime = 50
vim.opt.scrolloff = 10
vim.opt.signcolumn = "yes"
vim.opt.colorcolumn = "100"
vim.opt.termguicolors = true

vim.opt.isfname:append("@-@")

vim.opt.shell = "/usr/bin/zsh"

vim.api.nvim_set_option_value("clipboard", "unnamedplus", {})

------------------------------------------------------------------------
-- Package manager

vim.pack.add({
		{src = "https://github.com/ellisonleao/gruvbox.nvim"},
        {src = "https://github.com/neovim/nvim-lspconfig"},
        {src = "https://github.com/nvim-mini/mini.pick"},
        {src = "https://github.com/stevearc/oil.nvim"},
        {src = "https://github.com/folke/flash.nvim"},
})

------------------------------------------------------------------------
-- Keymaps

-- Windows
vim.keymap.set("n", "<S-k>", '<C-w>k')
vim.keymap.set("n", "<S-j>", '<C-w>j')
vim.keymap.set("n", "<S-h>", '<C-w>h')
vim.keymap.set("n", "<S-l>", '<C-w>l')


vim.keymap.set("n", "<A-h>", '<C-w><', {desc = "Resize window <"})
vim.keymap.set("n", "<A-l>", '<C-w>>', {desc = "Resize window >"})
vim.keymap.set("n", "<A-j>", '<C-w>+', {desc = "Resize window +"})
vim.keymap.set("n", "<A-k>", '<C-w>-', {desc = "Resize window -"})

-- File edit
vim.keymap.set('n', '<leader>o', ':update<CR>:source<CR>')
vim.keymap.set('n', ';w', ':update<CR>') -- only if there are changes
vim.keymap.set('n', ';a', ':wall<CR>') -- only if there are changes
vim.keymap.set('n', ';q', ':quit<CR>')
vim.keymap.set('n', ';cd', ':cd %:p:h<CR>') -- set neovim's current working dir to the current file


-- LSP
vim.keymap.set("n", "gl", vim.diagnostic.open_float)

-- Mini.Pick
vim.keymap.set("n", ";f", ":Pick files<CR>")
vim.keymap.set("n", ";g", ":Pick grep<CR>")
vim.keymap.set("n", ";h", ":Pick help<CR>")

-- Oil
vim.keymap.set("n", ";o", ":Oil<CR>")

-- Falsh
vim.keymap.set({"n", "x", "o"}, ";s", function() require("flash").jump() end)



------------------------------------------------------------------------
-- package configs

-- LSP
vim.lsp.enable({"lua_ls", "rust_analyzer"})

-- colorscheme
vim.o.background = "dark"
require("gruvbox").setup({
  transparent_mode = true,
})
vim.cmd([[colorscheme gruvbox]])
vim.cmd(":hi StatusLine guibg=NONE") -- make statusline bg transparent

-- Mini.Pick
require("mini.pick").setup()

-- Oil
require("oil").setup({
    view_options = {
        show_hidden = true,
    },
    keymaps = {
        -- ["g?"] = { "actions.show_help", mode = "n" },
        ["n"] = "actions.select",
        ["<C-j>"] = "actions.select",
        -- ["<C-s>"] = { "actions.select", opts = { vertical = true } },
        -- ["<C-h>"] = { "actions.select", opts = { horizontal = true } },
        -- ["<C-t>"] = { "actions.select", opts = { tab = true } },
        -- ["<C-p>"] = "actions.preview",
        -- ["<C-c>"] = { "actions.close", mode = "n" },
        -- ["<C-l>"] = "actions.refresh",
        ["b"] = { "actions.parent", mode = "n" },
        -- ["_"] = { "actions.open_cwd", mode = "n" },
        -- ["`"] = { "actions.cd", mode = "n" },
        -- ["~"] = { "actions.cd", opts = { scope = "tab" }, mode = "n" },
        -- ["gs"] = { "actions.change_sort", mode = "n" },
        -- ["gx"] = "actions.open_external",
        -- ["g."] = { "actions.toggle_hidden", mode = "n" },
        -- ["g\\"] = { "actions.toggle_trash", mode = "n" },
    },
})

-- Flash
require("flash").setup({
    modes = {
        char = {
            enabled = false,
        },
        search = {
            enabled = false,
        },
    },
})
