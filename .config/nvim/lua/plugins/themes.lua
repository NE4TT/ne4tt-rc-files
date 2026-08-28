return {
    -- Top Picks
    { 'sainnhe/everforest' },
    { 'jnurmine/Zenburn' },
    { 'vigoux/oak' },
    { 'NLKNguyen/papercolor-theme' },
    { 'foxbunny/vim-amber' },
    { 'ku-s-h/summerfruit256.vim' },
    { 'sainnhe/gruvbox-material' },

    -- Probation
    { 'mustardfrog/pinkish_day' },
    { 'bringsrain/strawberry' },
    { 'sts10/vim-pink-moon' },
    { 'catppuccin/nvim' },
    { 'edeneast/nightfox.nvim' },
    { 'ghifarit53/tokyonight-vim' },
    { 'rebelot/kanagawa.nvim' },
    { 'rose-pine/neovim' },
    { 'relastle/bluewery.vim' },
    { 'katawful/kat.nvim' },
    { 'diegoulloao/neofusion.nvim' },
    { 'lmintmate/blue-mood-vim' },
    { 'vim-scripts/blue.vim' },

    -- Subpar
    {
      'xiyaowong/nvim-transparent',
      config = function()
        vim.api.nvim_set_keymap('n', '<leader>tt', ':lua TransparentToggle()<CR>', { noremap = true, silent = true })
      end
    },
}
