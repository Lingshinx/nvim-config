local function get_terminal_count()
  if vim.v.count ~= 0 then vim.t.snacks_recent_terminal = vim.v.count end
  return vim.t.snacks_recent_terminal
end

local function open_terminal(win)
  local count = get_terminal_count()
  local term = Snacks.terminal.get(nil, { count = count, create = false })
  if not term then
    Snacks.terminal.open(nil, {
      count = count,
      win = win,
    })
  else
    term.opts = win
    term:toggle()
  end
end

local float_opts = {
  wo = {
    winhighlight = "NormalFloat:Normal,FloatBorder:Normal",
  },
  relative = "editor",
  position = "float",
  width = 0.8,
  max_width = 130,
  height = 0.85,
  min_height = 20,
  backdrop = 100,
}

return {
  ---@param count integer
  ---@param cycle boolean?
  ---@return fun()
  word_goto = function(count, cycle)
    return function() Snacks.words.jump(count, cycle) end
  end,

  terminal = {
    toggle = function() Snacks.terminal.toggle(nil, { count = get_terminal_count(), win = float_opts }) end,
    split = function() open_terminal { style = "split" } end,
    vertical = function() open_terminal { position = "right", width = 0.3, backdrop = 100 } end,
    float = function() open_terminal(float_opts) end,
    tab = function() vim.cmd [[tabnew | term]] end,
    select = function() end,
  },

  hover_image = function()
    if Snacks.image.supports_terminal() then
      Snacks.image.hover()
    else
      Snacks.image.doc.at_cursor(vim.ui.open)
    end
  end,
}
