return {
    "nvim-tree/nvim-tree.lua",
    dependencies = {
      "nvim-tree/nvim-web-devicons",
    },
    config = function()
      require("nvim-tree").setup({
        sort_by = "case_sensitive",
        view = {
          width = 30,
        },
        renderer = {
          group_empty = true,
          icons = {
            show = {
              git = true,
              file = true,
              folder = true,
              folder_arrow = true,
            },
          },
        },
        filters = {
          dotfiles = false,
        },
        git = {
          enable = true,
          ignore = false,
        },
        -- Auto focus on current file
        update_focused_file = {
          enable = true,
          update_root = false, -- Don't change root directory
          ignore_list = {},
        },
        -- Sync when opening a file
        sync_root_with_cwd = true,
        respect_buf_cwd = true,
      })
    end,
  }
