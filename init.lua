-- Make sure to setup `mapleader` and `maplocalleader` before
-- loading lazy.nvim so that mappings are correct.
-- This is also a good place to setup other settings (vim.opt)
vim.g.mapleader = " "
vim.g.maplocalleader = "\\"

-- line numbers
vim.opt.nu = true
vim.opt.relativenumber = true

-- mouse
vim.opt.mouse = "a"
vim.opt.cursorline = true

-- indent
vim.opt.tabstop = 4
vim.opt.softtabstop = 4
vim.opt.shiftwidth = 4
vim.opt.expandtab = true
vim.opt.smartindent = true

-- wrap
vim.opt.wrap = false

--backup
vim.opt.swapfile = false
vim.opt.backup = false

-- search
vim.opt.hlsearch = false
vim.opt.incsearch = false

vim.opt.updatetime = 50

-- screen stuff
vim.opt.scrolloff = 10
vim.opt.signcolumn = "yes"
vim.opt.colorcolumn = "100"

-- files
vim.opt.isfname:append("@-@")

-- shell
vim.opt.shell = "/usr/bin/fish"

-- copy/paste
vim.api.nvim_set_option_value("clipboard", "unnamedplus", {})

-- diagnostics
vim.diagnostic.enable()
vim.diagnostic.config({
    virtual_text = true,
})

-- load config
require("config.remap")
require("autocommands")

-- Bootstrap lazy.nvim
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not (vim.uv or vim.loop).fs_stat(lazypath) then
    local lazyrepo = "https://github.com/folke/lazy.nvim.git"
    local out = vim.fn.system({ "git", "clone", "--filter=blob:none", "--branch=stable", lazyrepo, lazypath })
    if vim.v.shell_error ~= 0 then
        vim.api.nvim_echo({
            { "Failed to clone lazy.nvim:\n", "ErrorMsg" },
            { out,                            "WarningMsg" },
            { "\nPress any key to exit..." },
        }, true, {})
        vim.fn.getchar()
        os.exit(1)
    end
end
vim.opt.rtp:prepend(lazypath)

-- Setup lazy.nvim
require("lazy").setup({
    spec = {
        -- import plugins
        { import = "plugins" },
    },
})
