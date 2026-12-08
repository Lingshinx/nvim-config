return {
  {
    "nvim-mini/mini.icons",
    event = "DeferredUIEnter",
    load_before = "oil.nvim",
    after = function()
      require("mini.icons").setup()
      MiniIcons.mock_nvim_web_devicons()
    end,
  },

  {
    "JezerM/oil-lsp-diagnostics.nvim",
    load_before = "oil.nvim",
  },

  {
    "stevearc/oil.nvim",
    lazy = vim.fn.argc(-1) == 0,
    ---@module 'oil'
    ---@type oil.SetupOpts
    opts = {
      default_file_explorer = true,
      use_default_keymaps = false,
      delete_to_trash = true,
      skip_confirm_for_simple_edits = true,
      watch_for_changes = true,
      keymaps = {
        ["<CR>"] = "actions.select",
        ["|"] = { "actions.select", opts = { vertical = true } },
        ["-"] = { "actions.select", opts = { horizontal = true } },
        ["<Tab>"] = { "actions.select", opts = { tab = true } },
        ["`"] = "actions.tcd",
        ["<C-c>"] = "actions.close",
        ["K"] = "actions.preview",
        ["<BS>"] = "actions.parent",
        ["<C-y>"] = "actions.copy_to_system_clipboard",
        ["<C-p>"] = "actions.paste_from_system_clipboard",
        ["<C-Insert>"] = "actions.yank_entry",
        ["<leader>R"] = "actions.refresh",
        ["g?"] = "actions.show_help",
        ["gx"] = "actions.open_external",
        ["gs"] = "actions.change_sort",
        ["g."] = "actions.toggle_hidden",
        ["gr"] = "actions.toggle_trash",
        ["<leader>:"] = {
          "actions.open_cmdline",
          opts = {
            shorten_path = true,
            modify = ":h",
          },
          desc = "Open the command line with the current directory as an argument",
        },
        ["gd"] = {
          desc = "Oil toggle detail",
          callback = function()
            vim.b.detail = not vim.b.detail
            require("oil").set_columns(vim.b.detail and { "icon", "permissions", "size", "mtime" } or { "icon" })
          end,
        },
        ["<leader>sr"] = {
          desc = "Search / Replace",
          callback = function()
            local prefills = { paths = require("oil").get_current_dir() }
            local grug_far = require "grug-far"
            if not grug_far.has_instance "explorer" then
              grug_far.open {
                instanceName = "explorer",
                prefills = prefills,
                staticTitle = "Find and Replace from Explorer",
              }
            else
              grug_far.get_instance("explorer"):open()
              grug_far.get_instance("explorer"):update_input_values(prefills, false)
            end
          end,
        },
        ["<c-\\>"] = "open_terminal",
        ["<leader>fz"] = {
          desc = "Zoxide",
          callback = function()
            Snacks.picker.zoxide {
              actions = {
                confirm = function(picker, item)
                  picker:close()
                  require("oil").open(item.file)
                end,
              },
            }
          end,
        },
      },
      float = {
        max_height = 30,
        max_width = 80,
      },
    },

    keys = {
      { "<leader>fo", function() require("oil").toggle_float() end, desc = "Oil" },
      {
        "<BS>",
        function()
          if #require("utils.winbuf").norm_wins(0) == 1 and require("utils.winbuf").is_full_size() then
            require("oil").open(nil, { preview = { vertical = true } })
          else
            require("oil").open()
          end
        end,
        desc = "Oil",
      },
    },

    cmd = { "Oil" },

    after = function(spec)
      require("oil").setup(spec.opts)
      vim.api.nvim_create_autocmd("User", {
        pattern = "OilActionsPost",
        callback = function(event)
          if event.data.actions.type == "move" then
            Snacks.rename.on_rename_file(event.data.actions.src_url, event.data.actions.dest_url)
          end
        end,
      })
    end,
  },
}
