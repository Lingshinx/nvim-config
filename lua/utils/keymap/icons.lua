local mappings = {}

return {
  load = function() require("which-key").add(mappings) end,
  register = function(opts)
    mappings[#mappings + 1] = {
      opts[1],
      icon = opts.icon,
      group = opts.group,
    }
  end,
}
