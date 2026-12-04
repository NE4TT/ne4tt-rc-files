require("config.lazy")

------------------------------------------------
-- Variables
------------------------------------------------
vim.g.wulf_node_path = vim.fn.expand('~/.nvm/versions/node/v23.11.0/bin')

-- This is how to start the ts lsp manually, COC is handling most of this so it's not neede
-- vim.lsp.start({
--   name = 'ts-server-lsp',
--   cmd = { vim.g.wulf_node_path .. '/typescript-language-server', '--stdio'},
--   root_dir = vim.fs.dirname(vim.fs.find({'tsconfig.json', 'package.json'}, { upward = true })[1]),
-- })

------------------------------------------------
-- Custom Commands
------------------------------------------------
vim.cmd("command! Trim :%s/\\s\\+$//e")
vim.cmd("command! ClearBuffs :up | %bd | e#")

------------------------------------------------
-- Keymappings
------------------------------------------------
-- Train me in the ways of Ctrl+[ for escape
vim.api.nvim_set_keymap('n', '<C-c>', '<Nop>', { noremap = true })

-- Custom
vim.api.nvim_set_keymap('n', '<silent> <Esc><Esc>', ':nohlsearch<CR>', { noremap = true })

-- NERDTree Config
vim.api.nvim_set_keymap('n', '<C-n>t', ':CHADopen<CR>', { noremap = true })
-- vim.api.nvim_set_keymap('n', '<C-n>f', ':NERDTreeFind<CR>', { noremap = true })

-- Oil Config
-- vim.keymap.set("n", "-", "<CMD>Oil<CR>", { desc = "Open parent directory" })
-- vim.keymap.set("n", "<C-n>t", "<CMD>Oil<CR>", { desc = "Open parent directory" })

-- COC Config
vim.api.nvim_set_keymap('n', '<silent> <space>j', ':<C-u>CocNext<CR>', { noremap = true })
vim.api.nvim_set_keymap('n', '<silent> <space>k', ':<C-u>CocPrev<CR>', { noremap = true })
vim.api.nvim_set_keymap('n', '<silent> <space>p', ':<C-u>CocListResume<CR>', { noremap = true })
vim.api.nvim_set_keymap('n', '<silent> gd', '<Plug>(coc-definition)', {})
vim.api.nvim_set_keymap('n', '<silent> gy', '<Plug>(coc-type-definition)', {})
vim.api.nvim_set_keymap('n', '<silent> gi', '<Plug>(coc-implementation)', {})
vim.api.nvim_set_keymap('n', '<silent> gr', '<Plug>(coc-references)', {})
-- Unused mappings for reference
-- vim.api.nvim_set_keymap('n', '<silent> <space>a', ':<C-u>CocList diagnostics<CR>', { noremap = true })
-- vim.api.nvim_set_keymap('n', '<silent> <space>e', ':<C-u>CocList extensions<CR>', { noremap = true })
-- vim.api.nvim_set_keymap('n', '<silent> <space>c', ':<C-u>CocList commands<CR>', { noremap = true })
-- vim.api.nvim_set_keymap('n', '<silent> <space>o', ':<C-u>CocList outline<CR>', { noremap = true })
-- vim.api.nvim_set_keymap('n', '<silent> <space>s', ':<C-u>CocList -I symbols<CR>', { noremap = true })

-- GoTo code navigation
vim.api.nvim_set_keymap('n', 'gd', '<Plug>(coc-definition)', { noremap = true, silent = true })
vim.api.nvim_set_keymap('n', 'gy', '<Plug>(coc-type-definition)', { noremap = true, silent = true })
vim.api.nvim_set_keymap('n', 'gi', '<Plug>(coc-implementation)', { noremap = true, silent = true })
vim.api.nvim_set_keymap('n', 'gr', '<Plug>(coc-references)', { noremap = true, silent = true })

-- Applying codeAction to the selected region.
vim.api.nvim_set_keymap('x', '<leader>a', '<Plug>(coc-codeaction-selected)', {})
vim.api.nvim_set_keymap('n', '<leader>a', '<Plug>(coc-codeaction-selected)', {})
vim.api.nvim_set_keymap('n', '<leader>ac', '<Plug>(coc-codeaction)', {})

-- clear search highlighting
vim.api.nvim_set_keymap('n', '<Esc><Esc>', ':set hlsearch!<CR>', { noremap = true, silent = true })
vim.api.nvim_set_keymap( 'n', '<leader>fw', '<cmd>lua require(\'telescope.builtin\').grep_string({search = vim.fn.expand("<cword>")})<cr>', {})

-- CtrlP config
vim.g.ctrlp_custom_ignore = {
  dir  = '\\v[\\/]\\.(git|hg|svn|node_modules|build)$',
}

------------------------------------------------
-- Vim Configs
------------------------------------------------
vim.opt.termguicolors = true
vim.cmd("filetype plugin indent on")
-- vim.opt.omnifunc = 'syntaxcomplete#Complete'
vim.opt.hidden = true
vim.opt.tabstop = 2
vim.opt.softtabstop = 2
vim.opt.shiftwidth = 2
vim.opt.expandtab = true
vim.opt.splitbelow = true
vim.opt.splitright = true
vim.opt.number = true
vim.opt.relativenumber = true
vim.opt.termguicolors = true
vim.opt.background = 'dark'

vim.cmd("colorscheme strawberry-dark")
vim.opt.listchars = { eol = '¬', tab = '>·', trail = '~', extends = '>', precedes = '<', space = '·' }
-- vim.opt.list = true
vim.opt.wildmenu = true
vim.opt.wildignore:append("*/node_modules/*,*/platforms/*,*/platform-tools/*,*/www/*,*/plugins/*,*/selenium/*,*/docs/*,*/dist/*,*/out/*")
vim.opt.exrc = true
vim.opt.spell = false
vim.opt.spelllang = 'en_us'
vim.opt.undodir = vim.fn.expand('~/.local/share/nvim/undo')
vim.opt.undofile = true

------------------------------------------------
-- netrw Configs
------------------------------------------------
vim.g.netrw_winsize = 15
vim.g.netrw_banner = 0
vim.g.netrw_liststyle = 3
vim.g.netrw_browse_split = 4
-- vim.g.netrw_altv = 1

------------------------------------------------
-- COC Config
------------------------------------------------
vim.g.coc_node_path = vim.g.wulf_node_path .. '/node'

-- Enable typescript and vetur
-- vim.g.coc_global_extensions = { 'coc-vetur', 'coc-svelte' }

vim.g.coc_global_extensions = {
    'coc-tsserver',
    'coc-html',
    'coc-json',
    'coc-css',
    'coc-kotlin',
    'coc-java',
    'coc-spell-checker',
    'coc-markdownlint',
    'coc-sh',
}
