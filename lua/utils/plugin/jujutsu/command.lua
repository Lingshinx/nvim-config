vim.api.nvim_create_user_command("JEditBlame", function(args)
  if not args.bang and vim.o.modified then return vim.notify("Save before edit blame", vim.log.levels.WARN) end
  require("utils.plugin.jujutsu").edit_blame(vim.api.nvim_buf_get_name(0), args.line1, args.bang)
end, { range = true })
