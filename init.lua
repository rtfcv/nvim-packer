-- initialize packer.nvim
require('plugins')


-- lsp settings (external files)
require('loadlsp')
require('customlsp')
require('lualsp')


vim.g['skip_loading_mswin'] = 1


-- remote plugin host settings
-- vim.g['python3_host_prog'] = [[]]


-- map c-w N to terminal normal mode
vim.api.nvim_set_keymap('t', [[<C-w>N]], [[<C-\><C-n>]], { noremap = true, silent = true })


-- ordinary settings
vim.opt.number = true        -- show line number
vim.opt.cursorline = true    -- highlight cursor
vim.opt.termguicolors = true -- use full color

vim.opt.ignorecase = true    -- ignore case
vim.opt.smartcase = true     -- do mind case if a letter is capitalized

vim.opt.expandtab = true     -- convert tabs into space
vim.opt.shiftwidth = 4       -- width of a tab

vim.opt.list = true          -- render whitespaces
vim.opt.listchars:append('lead:-')
vim.opt.listchars:append('tab:>-')

vim.opt.signcolumn = 'auto:9'                           -- use up to 9 chars on displaying signs on the left

vim.opt.clipboard:prepend({ 'unnamedplus', 'unnamed' }) -- use clipboard as unnamed buffer
vim.opt.mouse:prepend('a')                              -- use mouse on everything

vim.opt.fencs:remove('latin1')                          -- additional encodings
vim.opt.fencs:append({ 'sjis', 'eucjp', 'latin1' })     -- additional encodings

vim.api.nvim_create_autocmd("BufEnter", { pattern = "*", command = "RainbowParentheses", })
vim.g['rainbow#pairs'] = { { '(', ')' }, { '[', ']' }, { '[[', ']]' }, { '{', '}' } }
