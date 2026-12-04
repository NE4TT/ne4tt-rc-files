return {
  {
    "ms-jpq/chadtree",
    branch = "chad",
    build = "python3 -m chadtree deps",
  },
  {
    'kien/ctrlp.vim',
  },
  {
    'jeetsukumaran/vim-buffergator',
  },
--  {
--    'stevearc/oil.nvim',
--    ---@module 'oil'
--    ---@type oil.SetupOpts
--    opts = {
--      default_file_explorer = true,
--      view_options = {
--        show_hidden = true
--      }
--    },
--    -- Optional dependencies
--    dependencies = { { "nvim-mini/mini.icons", opts = {} } },
--    -- dependencies = { "nvim-tree/nvim-web-devicons" }, -- use if you prefer nvim-web-devicons
--    -- Lazy loading is not recommended because it is very tricky to make it work correctly in all situations.
--    lazy = false,
--  },
  {
    'dmtrKovalenko/fff',
    build = function()
      -- downloads a prebuilt binary or falls back to cargo build
      require("fff.download").download_or_build_binary()
    end,
    -- for nixos:
    -- build = "nix run .#release",
    opts = {
      debug = {
        enabled = true,
        show_scores = true,
      },
    },
    lazy = false, -- the plugin lazy-initialises itself
    keys = {
      { "ff", function() require('fff').find_files() end, desc = 'FFFind files' },
      { "fg", function() require('fff').live_grep() end, desc = 'LiFFFe grep' },
      { "fz",
        function() require('fff').live_grep({ grep = { modes = { 'fuzzy', 'plain' } } }) end,
        desc = 'Live fffuzy grep',
      },
      { "fw",
        function() require('fff').live_grep_under_cursor() end,
        mode = { 'n', 'x' },
        desc = 'Search current word / selection',
      },
    },
  }
}
