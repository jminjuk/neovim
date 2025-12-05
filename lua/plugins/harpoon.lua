return {
    "ThePrimeagen/harpoon",
    branch = "harpoon2",
    dependencies = { "nvim-lua/plenary.nvim" },
    config = function ()
        local harpoon = require("harpoon")

        -- REQUIRED
        harpoon:setup()
        -- REQUIRED

        vim.keymap.set("n", "<leader>a", function() harpoon:list():add() end, { desc = "[A]dd buffer to harpoon" })
        vim.keymap.set("n", "<leader>e", function() harpoon.ui:toggle_quick_menu(harpoon:list()) end, { desc = "show harpoon list"})

        vim.keymap.set("n", "<leader>v", function() harpoon:list():select(1) end, { desc = "Switch to buffer 1" })
        vim.keymap.set("n", "<leader>b", function() harpoon:list():select(2) end, { desc = "Switch to buffer 2" })
        vim.keymap.set("n", "<leader>n", function() harpoon:list():select(3) end, { desc = "Switch to buffer 3" })
        vim.keymap.set("n", "<leader>j", function() harpoon:list():select(4) end, { desc = "Switch to buffer 4" })
        -- add more if you like ...

        -- Toggle previous & next buffers stored within Harpoon list
        vim.keymap.set("n", "<C-p>", function() harpoon:list():prev() end)
        vim.keymap.set("n", "<C-n>", function() harpoon:list():next() end)

        -- NOTE: to delete entries in the list is analogous like oil! just edit the list like its a file
    end
}
