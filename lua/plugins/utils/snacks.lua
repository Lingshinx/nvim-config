local map = require "utils.keymaps"
local plug = map.config

local utils = require "utils.plugin.snacks"
local terminal = utils.terminal

return {
  {
    "folke/snacks.nvim",
    lazy = false,
    cmd = { "Pick", "PickFiles" },
    keys = {
      {
        plug "ToggleTerminal",
        terminal.toggle,
        desc = "Toggle",
        mode = { "n", "i", "x", "t" },
      },
      { plug "OpenTerminalSplit", terminal.split, desc = "Split" },
      { plug "OpenTerminalVertical", terminal.vertical, desc = "Vertical" },
      { plug "OpenTerminalTab", terminal.tab, desc = "Tab" },
      { plug "OpenTerminalFloat", terminal.float, desc = "Float" },
      { plug "SelectTerminal", terminal.select, desc = "Select" },
      {
        plug "Notifications",
        function() Snacks.notifier.show_history() end,
        desc = "Notifications",
      },
      {
        plug "BufDelete",
        function() Snacks.bufdelete.delete() end,
        desc = "Notifications",
      },
      {
        plug "BufDeleteInvisible",
        function() Snacks.bufdelete.invisible() end,
        desc = "Notifications",
      },
      {
        plug "BufDeleteOthers",
        function() Snacks.bufdelete.other() end,
        desc = "Notifications",
      },
      {
        "K",
        utils.hover_image,
        desc = "Image hover",
        ft = "markdown",
      },
      {
        "<Plug>(ConfigLazygit)",
        function() Snacks.lazygit() end,
      },
      icon = true,
      { "<leader>fs", function() Snacks.scratch() end, icon = "󰯂", desc = "Scratch Buffer" },
      { "<leader>fS", function() Snacks.scratch.select() end, icon = "󰯂", desc = "Select Scratch" },
    },
    ---@module "snacks"
    ---@type snacks.Config
    opts = {
      scroll = { enabled = true },
      statuscolumn = { enabled = true },
      bigfile = { enabled = true },
      zen = { enabled = true },
      input = { enabled = true },
      dim = { enabled = true },
      indent = { enabled = true },
      notifier = { enabled = true },
      quickfile = { enabled = true },
      explorer = { enabled = false },
      words = { enabled = true },
      styles = {
        input = { relative = "cursor", row = -3, col = 3 },
        terminal = {
          border = "rounded",
        },
      },
    },
    after = function(spec)
      ---@diagnostic disable-next-line
      require("snacks.dashboard").sections.session = function(item)
        if not package.loaded["persistence"] then require("lz.n").trigger_load "persistence.nvim" end
        return setmetatable({ -- add the action and disable the section
          action = ':lua require("persistence").load()',
          section = false,
        }, { __index = item })
      end
      local snacks = require "snacks"
      snacks.setup(spec.opts)
      function Snacks.terminal.tid(cmd, opts) return tostring(cmd) .. tostring(opts and opts.count or vim.v.count1) end
      require "load.pickers"
      vim.o.statuscolumn = [[%!v:lua.require'snacks.statuscolumn'.get()]]
      vim.api.nvim_create_user_command("Pick", function(opts) snacks.picker[opts.args]() end, {
        nargs = 1,
        desc = "Snacks picker wrapper",
      })
      vim.api.nvim_create_user_command("PickFiles", function(opts) snacks.picker.files { cwd = opts.args } end, {
        nargs = 1,
        desc = "Snacks pick files wrapper",
      })
      vim.api.nvim_create_user_command("Lazygit", function() Snacks.lazygit.open() end, {
        nargs = 0,
      })
    end,
  },
}
