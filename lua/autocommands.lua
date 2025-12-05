-- highlight yank
vim.api.nvim_create_autocmd("TextYankPost", {
    desc = "Highlight Yank",
    group = vim.api.nvim_create_augroup("highlight-yank", { clear = true }),
    callback = function()
        vim.highlight.on_yank()
    end,
})
