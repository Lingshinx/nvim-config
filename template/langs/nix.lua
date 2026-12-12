return {
  formatter = "nixfmt",
  ftplugin = function() vim.cmd.compiler "nix" end,
  lsp = {
    nixd = {
      -- nixd 的配置项
      settings = {
        nixd = {
          nixpkgs = {
            expr = "import <nixpkgs> {}",
          },
          options = {
            nixos = {
              expr = "(import <nixpkgs/nixos> {}).options",
            },
            home_manager = {
              expr = "(import <home-manager> {}).options",
            },
          },
        },
      },
    },
  },
}
