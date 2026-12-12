vim.opt.makeprg = "nix flake check"
vim.opt_local.errorformat = {
  "%-C%\\s%#at «%.%#",
  "%-C%\\s%#at /nix/store/%.%#",
  "%A%\\s%#at %f:%l:%c:",
  "%Z%trror: %m",
  "%-C%.%#",
  "%-G%.%#",
}
