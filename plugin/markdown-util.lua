local m = require("markdown-util")

vim.api.nvim_create_augroup("MarkdownInsertLink", { clear = true })

vim.api.nvim_create_autocmd("FileType", {
    pattern = "markdown",
    group = "MarkdownInsertLink",
    callback = function()
        local opts = { buffer = true, silent = true }
        vim.keymap.set("v", "p", m.create_link, opts)
    end,
})

