return {
  "folke/lazydev.nvim",
  ft = "lua",
  cmd = "LazyDev",
  opts = {
    library = {
      { path = "${3rd}/luv/library", words = { "vim%.uv" } },
      { path = "snacks.nvim", words = { "Snacks" } },
      { path = "mini.icons", words = { "MiniIcon" } },
      { path = "mini.test", words = { "MiniTest" } },
    },
  },
}
