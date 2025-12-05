return {
    "folke/todo-comments.nvim",
    lazy = false,
    dependencies = { "nvim-lua/plenary.nvim" },
    opts = {

    },
    config = function()
        local smellyColor = "#b77133"
        local freeColor = "#ff0000"
        local ideaColor = "#dddd00"
        local importantColor = "#FF88FF"
        require("todo-comments").setup({
            keywords = {
                SMELLY = { icon = "臭", color = smellyColor, alt = { "QUESTION" } },
                FREE = { icon = "‼", color = freeColor, alt = { "MALLOC" } },
                IDEA = { icon = "?", color = ideaColor, alt = {"Ooo"} },
                IMPORTANT = { icon= "!", color = importantColor},
            },
        })
    end
}

-- examples
-- SMELLY: smelly code has been detected
-- PERF: this piece of code is holy
-- TODO: x and y has to be done
-- HACK: Some funky code
-- FREE: this still has to be freed properly
-- FIX: buggy
-- NOTE: hihi
-- WARNING: watch out
-- Ooo: ooo got an fancy idea
-- IMPORTANT: you should listen to this
