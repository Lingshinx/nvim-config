local mappings = {}

return setmetatable({
  load = function() require("which-key").add(mappings) end,
}, {
  __call = function(_, opts) mappings[#mappings + 1] = opts end,
})
