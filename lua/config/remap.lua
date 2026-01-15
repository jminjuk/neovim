-- open Oil
vim.keymap.set("n", "<leader>o", "<cmd>Oil<CR>", { desc = "Open [O]il" })

-- open Lazy
vim.keymap.set("n", "<leader>l", vim.cmd.Lazy, { desc = "Open Lazy" })

-- open Mason
vim.keymap.set("n", "<leader>m", vim.cmd.Mason, { desc = "Open Mason" })

-- simple file manipulation shortcuts
vim.keymap.set("n", ";w", "<cmd>w<CR>", { desc = "[W]rite"})
vim.keymap.set("n", ";a", "<cmd>wa<CR>", { desc = "write [A]ll"})
vim.keymap.set("n", ";q", "<cmd>q<CR>", { desc = "[Q]uit"})
vim.keymap.set("n", ";wq", "<cmd>wq<CR>", { desc = "[W]rite [q]uit"})

-- windows navigation
vim.keymap.set("n", "<S-k>", '<C-w>k')
vim.keymap.set("n", "<S-j>", '<C-w>j')
vim.keymap.set("n", "<S-h>", '<C-w>h')
vim.keymap.set("n", "<S-l>", '<C-w>l')

-- move selection
vim.keymap.set("v", "J", ":m '>+1<CR>gv=gv", { desc = "Move selection down" })
vim.keymap.set("v", "K", ":m '<-2<CR>gv=gv", { desc = "Move selection up" })

-- Jump through tags
vim.keymap.set("n", ";f", "<C-]>", { desc = "[F]ollow tag" }) -- follow the tag
vim.keymap.set("n", ";n", "<C-t>", { desc = "[N]evermind (go tag back)" }) -- go onettag back

-- terminal
vim.keymap.set("n", ";t", "<cmd>botright vsplit | terminal<CR>a", { desc = "[T]erminal" }) -- opens a terminal
vim.keymap.set("t", ";t", "<C-\\><C-n><cmd>q<CR>", { desc = "[T]erminal" }) -- closes terminal and window

