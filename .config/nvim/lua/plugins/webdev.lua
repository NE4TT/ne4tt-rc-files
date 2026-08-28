return {
  { 'neovim/nvim-lspconfig' },
  {
    'windwp/nvim-ts-autotag',
    config = function()
      require('nvim-ts-autotag').setup({
        opts = {
          enable_close = false,
          enable_rename = true,
          enable_close_on_slash = false,
        },
        per_filetype = {
          html = {
            enable_close = true,
          },
        },
      })
    end
  },
  {
    'github/copilot.vim',
    config = function()
      -- prevents copilot accept on tab
      vim.g.copilot_no_tab_map = true

      -- disable copilot on startup
      vim.g.copilot_enabled = false

      vim.g.copilot_node_command = wulf_node_path

       -- Key mappings for Copilot
      vim.api.nvim_set_keymap('i', '<A-y>', 'copilot#Accept("<CR>")', { expr = true, silent = true })  -- Accept suggestion
      vim.api.nvim_set_keymap('i', '<A-[>', '<Plug>(copilot-dismiss)', { silent = true })  -- Dismiss suggestion
    end
  },
  {
	  "nvim-treesitter/nvim-treesitter",
	  branch = 'master',
	  lazy = false,
	  build = ":TSUpdate",
    config = function()
        require'nvim-treesitter.configs'.setup {
            ensure_installed = { "typescript", "javascript", "tsx", "html", "css", "lua" }, -- List of parsers to install
            highlight = {
                enable = true,              -- Enable syntax highlighting
                additional_vim_regex_highlighting = false,
            },
            indent = {
                enable = true,              -- Enable indentation based on Treesitter
            },
        }
    end
  },
}
