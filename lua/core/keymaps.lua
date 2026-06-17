local opts = { noremap = true, silent = true }

vim.g.mapleader = " "
vim.g.maplocalleader = " "

vim.keymap.set("v", "J", ":m '>+1<CR>gv=gv", {desc = "moves lins down in visual selection"})
vim.keymap.set("v", "K", ":m '<-2<CR>gv=gv", {desc = "moves lins up in visual selection"})

vim.keymap.set("i", "<A-t>", "<Esc>")
vim.keymap.set("n", "<C-c>", ":nohl<CR>", {desc = "clear search hl", silent = true})

vim.keymap.set("n", "<leader>f", vim.lsp.buf.format)

vim.api.nvim_create_autocmd("TextYankPost", {
    desc = "Highlight when yanking text",
    group = vim.api.nvim_create_augroup("kickstart-highlight-yank", {clear = true}),
    callback = function()
        vim.highlight.on_yank()
    end,
})

vim.keymap.set("n", "<leader>to", "<cmd>tabnew<CR>") -- open new tab
vim.keymap.set("n", "<leader>tx", "<cmd>tabclose<CR>") -- close current tab
vim.keymap.set("n", "<leader>tn", "<cmd>tabn<CR>") -- go to next tab
vim.keymap.set("n", "<leader>tp", "<cmd>tabp<CR>") -- go to previous
vim.keymap.set("n", "<leader>tf", "<cmd>tabnew %<CR>") -- open current tab in new 

vim.keymap.set("n", "<leader>fp", function()
    local filePath = vim.fn.expand("%:~") -- gets the file path relative to the home directory
    vim.fn.setreg("+", filePath) -- Copy the file path to the clipboard register
    print("File path copied to clipboard" .. filePath)
end, {desc = "copy file path to cliopboard"})
