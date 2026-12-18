if not (vim.pack and vim.pack.add) then
    print('[Error] (pluginsList.lua): vim.pack not found (needs Neovim 0.12+). Skipping loading of plugins.')
    return
end

vim.loader.enable()

local function gh(repo) return 'https://github.com/' .. repo end

local function setup_cfg(config)
    local ok, err = pcall(require, config)
    if not ok then
        vim.notify('[Error] (pluginsList.lua): invalid config =  ' .. tostring(err), vim.log.levels.ERROR)
    end
end
local function setup_fn(fn)
    local ok, err = pcall(fn)
    if not ok then
        vim.notify('[Error] (pluginsList.lua): invalid function =  ' .. tostring(err), vim.log.levels.ERROR)
    end
end

-- Small configs all in single file to avoid multiple small files, one function per plugin
local misc = require('config/plugins/general/misc')

-- ########################################################
-- All the used plugins
-- ########################################################

local plugins = {
    ----------------------------------------------
    -- THEMES
    ----------------------------------------------
    {
        src = gh('sainnhe/gruvbox-material'),
        data = function()
            -- vim.g.gruvbox_material_background = 'hard'
            -- vim.g.gruvbox_material_foreground = 'original'
            vim.g.gruvbox_material_diagnostic_virtual_text = 'colored'
            vim.cmd.colorscheme('gruvbox-material')
        end,
    },
    -- {
    --     src = gh('navarasu/onedark.nvim'),
    --     data = function()
    --         require('onedark').setup {
    --             style = 'warm'
    --         }
    --         require('onedark').load()
    --     end,
    -- },

    --------------------------------------------------
    -- LSP
    --------------------------------------------------

    -- Collection of configurations for built-in LSP client
    { src = gh('neovim/nvim-lspconfig'), data = 'config/plugins/LSP' },
    -- Symbol Browser ------------------------------
    { src = gh('stevearc/aerial.nvim'), data = 'config/plugins/LSP/utils/aerial' },
    { src = gh('stevearc/conform.nvim'), data = 'config/plugins/general/conform' },

    -- --------------------------------------------------
    -- -- Utilities
    -- --------------------------------------------------

    -- FZF ----------------------------------------
    { src = gh('ibhagwan/fzf-lua'), data = 'config/plugins/general/fzf-lua' },
    -- Better Yank (Cycle paste, more history, etc) ---------------------------
    gh('kkharji/sqlite.lua'),
    { src = gh('gbprod/yanky.nvim'), data = 'config/plugins/general/yanky' },
    -- Autocompletion plugin ---------------------
    -- Release tags (1.x) come with a prebuilt fuzzy matcher; the default branch needs a Rust build
    { src = gh('saghen/blink.cmp'), version = vim.version.range('1.*'), data = 'config/plugins/general/blink' },
    -- Snippets plugin ----------------------------
    gh('rafamadriz/friendly-snippets'),
    -- Surround with characters -------------------
    gh('tpope/vim-surround'),
    -- Better git tools --------------------------
    gh('tpope/vim-fugitive'),
    -- Build, Run tasks (commands) in background asynchronously
    gh('skywind3000/asyncrun.vim'),
    { src = gh('skywind3000/asynctasks.vim'), data = 'config/plugins/general/asyncRunTasks' },
    -- Terminal conveniences plugin (filebrowser with vifm, lazygit etc)
    { src = gh('voldikss/vim-floaterm'), data = 'config/plugins/general/floaterm' },

    -- -- -----------------------------------------------
    -- -- UI/LOOK
    -- -- -----------------------------------------------
    --
    -- Statusline (default branch, as `version = false` was) ---------
    { src = gh('RayZ0rr/mini.statusline'), data = 'config/plugins/general/statusline/miniline' },
    -- Icon set ---------------------------------
    { src = gh('nvim-tree/nvim-web-devicons'), data = misc.devicons() },
    gh('onsails/lspkind.nvim'),
    -- Add git related info in the signs columns and popups
    { src = gh('lewis6991/gitsigns.nvim'), data = misc.gitsigns() },
    -- StartScreen -----------------------------------
    { src = gh('goolord/alpha-nvim'), data = 'config/plugins/general/alpha' },
    -- Higlight occurances of word under cursor
    { src = gh('RRethy/vim-illuminate'), data = misc.illuminate() },
    -- Better quickfix --------------------------
    gh('kevinhwang91/nvim-bqf'),
    -- Highlight, navigate, and operate on sets of matching text
    { src = gh('andymass/vim-matchup'), data = 'config/plugins/general/vim-matchup' },
    -- Show colours around hex code ------------------
    { src = gh('catgoose/nvim-colorizer.lua'), data = misc.colorizer() },
    -- Highlight cursorline during jump ---------------
    {
        src = gh('y3owk1n/undo-glow.nvim'),
        version = vim.version.range('*'),
        data = 'config/plugins/general/undo-glow',
    },
    -- -- Trailing whitspaces higlight and trim ------
    { src = gh('ntpeters/vim-better-whitespace'), data = misc.better_whitespace() },
    -- Show marks and bookmarks -------------------
    { src = gh('chentoast/marks.nvim'), data = 'config/plugins/general/marks' },

    -- gh('ravitemer/codecompanion-history.nvim'),
    -- gh('nvim-treesitter/nvim-treesitter'),
    -- {
    --     src = gh('olimorris/codecompanion.nvim'),
    --     version = 'v17.33.0',
    --     data = 'config/plugins/general/codecompanion',
    -- },
}

local ok, err = pcall(vim.pack.add, plugins)
if not ok then
    vim.notify('[pluginsList.lua] ' .. tostring(err), vim.log.levels.ERROR)
end

for _, spec in ipairs(plugins) do
    local config = type(spec) == 'table' and spec.data
    if type(config) == 'string' then
        setup_cfg(config)
    elseif config then
        setup_fn(config)
    end
end

-- Built-in undotree plugin not installed by vim.pack
setup_fn(misc.undotree())
