return {
	'nvim-telescope/telescope.nvim', tag = '0.1.8',
	-- or                              , branch = '0.1.x',
	dependencies = { 'nvim-lua/plenary.nvim' },
	config = function()
        local actions = require('telescope.actions')
        require('telescope').setup({
            defaults = {
                mappings = {
                    i = {
                        ["<C-j>"] = actions.select_default,
                        ["<C-n>"] = actions.move_selection_previous,
                        ["<C-p>"] = actions.move_selection_next,
                    },
                    n = {
                        ["<C-j>"] = actions.select_default,
                        ["<C-n>"] = actions.move_selection_previous,
                        ["<C-p>"] = actions.move_selection_next,
                    }
                },
                layout_strategy = 'center',
                preview = false, -- I don't like it :(
                layout_config = {
                    center = {
                        height = 0.3,
                        prompt_position = "top",
                        width = 0.5
                    }
                },
                border=false,
                -- borderchars = { "-", "|", "-", "|", "/", "\\", "/", "\\"},
                winblend = 20
            }
        })

		local builtin = require('telescope.builtin')

		vim.keymap.set('n', '<leader>ff', builtin.find_files, { desc = 'Telescope find files' })
		vim.keymap.set('n', '<leader>fg', builtin.live_grep, { desc = 'Telescope live grep' })
		vim.keymap.set('n', '<leader>fs', builtin.grep_string, { desc = 'Telescope grep string' })
        vim.keymap.set('v', '<leader>fs', function ()
            -- first save the unnamed register
            local save = vim.fn.getreg('"')
            local save_type = vim.fn.getregtype('"')

            -- to make this work we yank
            vim.cmd('silent! normal! "xy')
            local selection = vim.fn.getreg('"')

            -- restore the " register
            vim.fn.setreg('"', save, save_type)

            builtin.grep_string({search = selection})
        end, { desc = 'Telescope grep string' })
		vim.keymap.set('n', '<leader>fb', builtin.buffers, { desc = 'Telescope buffers' })
		vim.keymap.set('n', '<leader>fh', builtin.help_tags, { desc = 'Telescope help tags' })
		vim.keymap.set('n', '<leader>fm', builtin.marks, { desc = 'Telescope marks' })
		vim.keymap.set('n', '<leader>ft', "<cmd>TodoTelescope<CR>", { desc = 'Telescope todo\'s' })

	end
}
