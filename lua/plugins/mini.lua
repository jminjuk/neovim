return {
	'nvim-mini/mini.nvim',
	version = false,
	config = function()
		-- automatically place " ' ` [ ( { 
		require('mini.pairs').setup()
		-- add mappings ^ for <

		-- a/i
		require('mini.ai').setup()

		-- operators
		require('mini.operators').setup()

		-- surround
		require('mini.surround').setup()
	end
}

