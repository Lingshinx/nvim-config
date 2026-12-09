local register = require("utils.keymap.icons").register
return function(keymaps)
  return vim
    .iter(keymaps)
    :filter(function(keymap)
      if keymap.icon then
        register {
          keymap[1],
          icon = keymap.icon,
          group = keymap.group,
        }
      end
      return not keymap.group
    end)
    :totable()
end
