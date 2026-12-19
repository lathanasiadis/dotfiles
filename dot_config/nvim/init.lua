vim.loader.enable()
require("config.keymaps")
require("config.options")
--require("config.autocmds")
require("config.lazy")

vim.lsp.enable("pylsp")
vim.lsp.enable("clojure-lsp")
vim.diagnostic.config({
    virtual_text = true,
    signs = true,
    underline = true,
    severity_sort = true,
})
vim.o.winborder = 'rounded'
