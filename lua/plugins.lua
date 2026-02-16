-- This file can be loaded by calling `lua require('plugins')` from your init.vim
local myplugins = {}


-- define path to the packer.nvim setup here
local packer_root = '~/.config/packer_nvim'

-- add the packer_root to packpath
vim.opt.runtimepath:prepend(packer_root)
vim.opt.packpath:prepend(packer_root)


-- try to install packer.nvim if not found
local packer_found, packer = pcall(require, 'packer')
if not packer_found then
    os.execute(
        'git clone --depth 1 https://github.com/wbthomason/packer.nvim '
        .. vim.fn.expand(packer_root) .. '/pack/packer/start/packer.nvim')
    vim.cmd [[packadd packer.nvim]]
    packer = require('packer')
end
local util = require('packer.util')


-- initialize packer.nvim
local packer_configs = {
    package_root = util.join_paths(packer_root, 'pack'),
    compile_path = util.join_paths(packer_root, 'plugin', 'packer_compiled.lua'),
}

-- actual initialization
myplugins.init = packer.init(packer_configs)
myplugins.startup = packer.startup(
    function()
        use 'wbthomason/packer.nvim' -- Packer can manage itself

        use 'neovim/nvim-lspconfig' -- lsp configuration collection
        use 'pepo-le/win-ime-con.nvim' -- manage on-offs for IME
        use 'jlanzarotta/bufexplorer'

        use 'junegunn/rainbow_parentheses.vim' -- color parenthesis
        vim.cmd [[autocmd BufEnter * RainbowParentheses]]
        vim.g['rainbow#pairs'] = { { '(', ')' }, { '[', ']' }, { '[[', ']]' }, { '{', '}' } }

        -- use 'ctrlpvim/ctrlp.vim'
        -- vim.g['ctrlp_cmd'] = 'CtrlPBuffer'
    end
)



--[[
-- Appendix A:
-- Default Config for packer.nvim

local packer_configs = {
  ensure_dependencies   = true, -- Should packer install plugin dependencies?
  package_root   = util.join_paths(vim.fn.stdpath('data'), 'site', 'pack'),
  compile_path = util.join_paths(vim.fn.stdpath('config'), 'plugin', 'packer_compiled.lua'),
  plugin_package = 'packer', -- The default package for plugins
  max_jobs = nil, -- Limit the number of simultaneous jobs. nil means no limit
  auto_clean = true, -- During sync(), remove unused plugins
  compile_on_sync = true, -- During sync(), run packer.compile()
  disable_commands = false, -- Disable creating commands
  opt_default = false, -- Default to using opt (as opposed to start) plugins
  transitive_opt = true, -- Make dependencies of opt plugins also opt by default
  transitive_disable = true, -- Automatically disable dependencies of disabled plugins
  auto_reload_compiled = true, -- Automatically reload the compiled file after creating it.
  git = {
    cmd = 'git', -- The base command for git operations
    subcommands = { -- Format strings for git subcommands
      update         = 'pull --ff-only --progress --rebase=false',
      install        = 'clone --depth %i --no-single-branch --progress',
      fetch          = 'fetch --depth 999999 --progress',
      checkout       = 'checkout %s --',
      update_branch  = 'merge --ff-only @{u}',
      current_branch = 'branch --show-current',
      diff           = 'log --color=never --pretty=format:FMT --no-show-signature HEAD@{1}...HEAD',
      diff_fmt       = '%%h %%s (%%cr)',
      get_rev        = 'rev-parse --short HEAD',
      get_msg        = 'log --color=never --pretty=format:FMT --no-show-signature HEAD -n 1',
      submodules     = 'submodule update --init --recursive --progress'
    },
    depth = 1, -- Git clone depth
    clone_timeout = 60, -- Timeout, in seconds, for git clones
    default_url_format = 'https://github.com/%s' -- Lua format string used for "aaa/bbb" style plugins
  },
  display = {
    non_interactive = false, -- If true, disable display windows for all operations
    open_fn  = nil, -- An optional function to open a window for packer's display
    open_cmd = '65vnew \\[packer\\]', -- An optional command to open a window for packer's display
    working_sym = '⟳', -- The symbol for a plugin being installed/updated
    error_sym = '✗', -- The symbol for a plugin with an error in installation/updating
    done_sym = '✓', -- The symbol for a plugin which has completed installation/updating
    removed_sym = '-', -- The symbol for an unused plugin which was removed
    moved_sym = '→', -- The symbol for a plugin which was moved (e.g. from opt to start)
    header_sym = '━', -- The symbol for the header line in packer's display
    show_all_info = true, -- Should packer show all update details automatically?
    prompt_border = 'double', -- Border style of prompt popups.
    keybindings = { -- Keybindings for the display window
      quit = 'q',
      toggle_info = '<CR>',
      diff = 'd',
      prompt_revert = 'r',
    }
  },
  luarocks = {
    python_cmd = 'python' -- Set the python command to use for running hererocks
  },
  log = { level = 'warn' }, -- The default print log level. One of: "trace", "debug", "info", "warn", "error", "fatal".
  profile = {
    enable = false,
    threshold = 1, -- integer in milliseconds, plugins which load faster than this won't be shown in profile output
  }
}

]]

return myplugins
