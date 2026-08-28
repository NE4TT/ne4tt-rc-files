wulf_node_path = '~/.nvm/versions/node/v23.11.0/bin/node'

return {
  {
    'neoclide/coc.nvim',
    branch = 'release',
    config = function()
      -- Use COC for completion
      vim.opt.completeopt = { 'menuone', 'noinsert', 'noselect' }

      -- Use <Tab> and <S-Tab> to navigate through popup menu
      vim.api.nvim_set_keymap('i', '<Tab>', [[coc#pum#visible() ? coc#pum#next(1) : '<Tab>']], { expr = true, silent = true })
      vim.api.nvim_set_keymap('i', '<S-Tab>', [[coc#pum#visible() ? coc#pum#prev(1) : '<S-Tab>']], { expr = true, silent = true })

      -- Remap keys for navigating diagnostics
      vim.api.nvim_set_keymap('n', '[d', '<Plug>(coc-diagnostic-prev)', { silent = true })
      vim.api.nvim_set_keymap('n', ']d', '<Plug>(coc-diagnostic-next)', { silent = true })

      -- Remap keys for code actions
      vim.api.nvim_set_keymap('n', '<leader>ca', '<Plug>(coc-codeaction)', { silent = true })

      -- COC Config
      vim.g.coc_node_path = vim.g.wulf_node_path

      -- Enable TypeScript and Vetur
      -- Uncomment the following lines to enable these extensions
      -- vim.g.coc_global_extensions = {
      --     'coc-vetur',
      --     'coc-svelte',
      -- }

      -- Set global COC extensions
      vim.g.coc_global_extensions = {
          'coc-tsserver',
          'coc-spell-checker',
      }
    end
  },
  { 'norcalli/nvim-colorizer.lua' },
  { 'nvim-tree/nvim-web-devicons', opts = {} },
  { 'tpope/vim-fugitive' },
  {
    'nvim-lualine/lualine.nvim',
    dependencies = { 'nvim-tree/nvim-web-devicons' }, -- Optional for file icons
    config = function()
      require('lualine').setup {
        options = {
          icons_enabled = true,
          theme = 'auto',
          section_separators = { left = '', right = '' },
          component_separators = { right = '' } or { left = '' },
          disabled_filetypes = {
            statusline = {},
            winbar = {},
          },
          ignore_focus = {},
          always_divide_middle = true, always_show_tabline = true,
          globalstatus = false,
          refresh = {
            statusline = 1000,
            tabline = 1000,
            winbar = 1000,
            refresh_time = 16, -- ~60fps
            events = {
              'WinEnter',
              'BufEnter',
              'BufWritePost',
              'SessionLoadPost',
              'FileChangedShellPost',
              'VimResized',
              'Filetype',
              'CursorMoved',
              'CursorMovedI',
              'ModeChanged',
            },
          }
        },
        sections = {
          lualine_a = {'mode'},
          lualine_b = {'branch', 'diff', 'diagnostics'},
          lualine_c = {'filename'},
          lualine_x = {'encoding', 'fileformat', 'filetype'},
          lualine_y = {'progress'},
          lualine_z = {'location'}
        },
        inactive_sections = {
          lualine_a = {},
          lualine_b = {},
          lualine_c = {'filename'},
          lualine_x = {'location'},
          lualine_y = {},
          lualine_z = {}
        },
        tabline = {},
        winbar = {},
        inactive_winbar = {},
        extensions = {}
      }
    end
  }
}
