local function create() end
local function open() end
local function toggle() end
local function float() end
local function tab() end
local function vsplit() end
local function split() end

local M = {}

---@type table<string, { buf: integer, job: integer, cmd: string[] }>
local terms = {}

local default_term_win_opts = {}

---@param count? integer
---@param cmd? string[]
---@param win_opts? vim.api.keyset.win_config
function M.toggle(count, cmd, win_opts)
  count = count or 1
  local term = terms[count]

  if term and vim.api.nvim_buf_is_valid(term.buf) then
    local win = vim.fn.bufwinid(term.buf)
    if win then
      vim.api.nvim_win_close(win, true)
    else
      vim.api.nvim_open_win(term.buf, true, win_opts or default_term_win_opts)
      vim.cmd.startinsert()
    end
    return
  end

  local buf = vim.api.nvim_create_buf(false, true)
  vim.bo[buf].bufhidden = "hide"

  vim.api.nvim_open_win(buf, true, win_opts or default_term_win_opts)

  cmd = cmd or { vim.o.shell }
  local job = vim.fn.jobstart(cmd, {
    term = true,
    on_exit = function(_, code)
      terms[count] = nil
      if code == 0 and vim.api.nvim_buf_is_valid(buf) then
        vim.schedule(function() vim.api.nvim_buf_delete(buf, { force = true }) end)
      end
    end,
  })

  terms[count] = { buf = buf, job = job, cmd = cmd }
  vim.cmd.startinsert()
end

---@param id integer
---@param text string
function M.send(id, text)
  local term = terms[id]
  if term and vim.api.nvim_buf_is_valid(term.buf) then vim.api.nvim_chan_send(term.job, text .. "\n") end
end

function M.list()
  local active = {}
  for id, term in pairs(terms) do
    if vim.api.nvim_buf_is_valid(term.buf) then
      local pid = vim.fn.jobpid(term.job)
      table.insert(active, {
        id = id,
        buf = term.buf,
        job = term.job,
        pid = pid,
        visible = not vim.tbl_isempty(vim.fn.win_findbuf(term.buf)),
      })
    end
  end
  return active
end

return M
