return {
    -- Top Picks
    { 'sainnhe/everforest' },
    { 'NLKNguyen/papercolor-theme' },
    { 'ku-s-h/summerfruit256.vim' },
    { 'sainnhe/gruvbox-material' },
    { 'bringsrain/strawberry' },
    { 'catppuccin/nvim' },
    { 'edeneast/nightfox.nvim' },
    { 'ghifarit53/tokyonight-vim' },
    { 'rebelot/kanagawa.nvim' },
    { 'rose-pine/neovim' },
    { 'relastle/bluewery.vim' },
    { 'diegoulloao/neofusion.nvim' },

    -- Probation

    -- Subpar
    {
      'xiyaowong/nvim-transparent',
      config = function()
        vim.api.nvim_set_keymap('n', '<leader>tt', ':lua TransparentToggle()<CR>', { noremap = true, silent = true })
      end
    },
}
