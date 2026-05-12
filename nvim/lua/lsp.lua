
-- Mason: installs clangd, cmake-language-server, etc.
require("mason").setup()
require("mason-lspconfig").setup({
  ensure_installed = { "clangd" },
})

-- v0.12 new API: vim.lsp.config + vim.lsp.enable
-- This reads files from lsp/ directory automatically
vim.lsp.enable({ "clangd" })

-- Global on_attach keymaps (applied to all LSP clients)
vim.api.nvim_create_autocmd("LspAttach", {
  callback = function(args)
    local opts = { buffer = args.buf, silent = true }
    vim.keymap.set("n", "gd",  vim.lsp.buf.definition,      opts)
    vim.keymap.set("n", "gD",  vim.lsp.buf.declaration,     opts)
    vim.keymap.set("n", "gr",  vim.lsp.buf.references,      opts)
    vim.keymap.set("n", "gi",  vim.lsp.buf.implementation,  opts)
    vim.keymap.set("n", "K",   vim.lsp.buf.hover,           opts)
    vim.keymap.set("n", "<leader>rn", vim.lsp.buf.rename,   opts)
    vim.keymap.set("n", "<leader>ca", vim.lsp.buf.code_action, opts)
    vim.keymap.set("n", "<leader>fo", function()
      vim.lsp.buf.format({ async = true })
    end, opts)
    vim.keymap.set("n", "ge", vim.diagnostic.open_float, opts)
  end,
})

