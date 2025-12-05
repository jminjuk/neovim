return {
	-- "rose-pine/neovim",
	-- name = "rose-pine",
	-- config = function()
	-- 	-- fix colors and bg
	-- 	-- function Color(color)
	-- 	-- 	color = color or "rose-pine"
	-- 	-- 	vim.cmd.colorscheme(color)
	-- 	--
	-- 	-- 	-- vim.api.nvim_set_hl(100, "Normal", {})
	-- 	-- 	-- vim.api.nvim_set_hl(100, "NormalFloat", {})
	-- 	-- end
	-- 	-- Color()
	--
	-- 	vim.cmd("colorscheme rose-pine")
	-- end

    -- {
    --     "navarasu/onedark.nvim",
    --     priority = 1000, -- make sure to load this before all the other start plugins
    --     config = function()
    --         require('onedark').setup {
    --             style = 'deep'
    --         }
    --         require('onedark').load()
    --     end
    -- }

    -- {
    --     "catppuccin/nvim",
    --     name = "catppuccin",
    --     priority = 1000,
    --     config = function ()
    --         require('catppuccin').setup({
    --             flavour= "mocha",
    --             transparent_background=true,
    --             float = {
    --                 transparent=true
    --             },
    --         })
    --         vim.cmd.colorscheme "catppuccin"
    --     end
    -- }

    {
        "rebelot/kanagawa.nvim",
        name="kanagawa",
        config=function ()
            -- Default options:
            require('kanagawa').setup({
                compile = true,             -- enable compiling the colorscheme run :KanagawaCompile each time you change this
                undercurl = true,            -- enable undercurls
                commentStyle = { italic = true },
                functionStyle = {},
                keywordStyle = { italic = true},
                statementStyle = { bold = true },
                typeStyle = {},
                transparent = true,         -- do not set background color
                dimInactive = false,         -- dim inactive window `:h hl-NormalNC`
                terminalColors = true,       -- define vim.g.terminal_color_{0,17}
                colors = {                   -- add/modify theme and palette colors
                    palette = {},
                    theme = { wave = {}, lotus = {}, dragon = {}, all = {} },
                },
                overrides = function(colors) -- add/modify highlights
                    return {}
                end,
                theme = "wave",              -- Load "wave" theme
                background = {               -- map the value of 'background' option to a theme
                    dark = "wave",           -- try "dragon" !
                    light = "lotus"
                },
            })

            -- setup must be called before loading
            vim.cmd("colorscheme kanagawa")
        end
    }
}
