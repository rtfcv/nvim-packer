local my = require('my')

local nvim_lsp = require 'lspconfig'
local configs = require 'lspconfig.configs'

-- create a configuration
configs.myjson = {
    default_config = {
        cmd       = {
            [[path\to\vscode-json-languageserver.cmd]],
            '--stdio'
        },
        filetypes = { 'json' },
        on_attach = my.on_attach,
        root_dir  = my.anyroot,
        log_level = vim.lsp.protocol.MessageType.Warning,
        settings  = {},
    },
}
-- set the above configuration up
nvim_lsp.myjson.setup { on_attach = my.on_attach }
