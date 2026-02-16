local my = require('my')
local nvim_lsp = require('lspconfig')

--[=[
nvim_lsp.clangd.setup {
    on_attach = my.on_attach,
}
]=]

--[=[
nvim_lsp.vimls.setup{
    on_attach = my.on_attach,
    cmd = {"PATH\\TO\\vim-language-server.cmd", "--stdio"}
}
]=]

--[=[
nvim_lsp.pyright.setup{
    on_attach = my.on_attach,
    cmd = {"\\PATH\\TO\\pyright-langserver.cmd", "--stdio"}
}
]=]

--[=[
nvim_lsp.pylsp.setup {
    on_attach = my.on_attach,
}
]=]

--[=[
require 'lspconfig'.powershell_es.setup {
    on_attach = my.on_attach,
    bundle_path = [[\PATH\TO\PowerShellEditorServices\]],
}
]=]

-- nvim_lsp.jsonls.setup {
--     on_attach = my.on_attach,
--     cmd = {"PATH\\TO\\vscode-json-languageserver.cmd", "--stdio"},
--     commands = {
--       Format = {
--         function()
--           vim.lsp.buf.range_formatting({},{0,0},{vim.fn.line("$"),0})
--         end
--       }
--     }
-- }
