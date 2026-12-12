vim.keymap.set("n", "<leader>rp", function()
    vim.cmd("!pdflatex -interaction=nonstopmode \"" .. vim.fn.expand("%") .. "\"")
end, { desc = "[R]ender [P]review" })
