local M = {}

function M.edit_blame(file, line, ignore_immutable)
  vim.system({
    "jj",
    "file",
    "annotate",
    vim.fs.normalize(file),
    "--template",
    'commit.change_id() ++ "\\n"',
  }, { stdout = true, stderr = true }, function(result)
    if result.code ~= 0 then return vim.notify(result.stderr, vim.log.levels.ERROR) end
    local rev = vim.split(result.stdout, "\n", { plain = true })[line]
    vim.system({
      "jj",
      "edit",
      rev,
      ignore_immutable and "--ignore-immutable" or nil,
    }, { stderr = true }, function(ret)
      if ret.code ~= 0 then return vim.notify(ret.stderr, vim.log.levels.ERROR) end
      vim.schedule(vim.cmd.checktime)
      vim.notify("edit " .. string.sub(rev, 1, 8))
    end)
  end)
end

function M.index_split()
  vim.system({
    "jj",
    "split",
    "--message",
    "",
    "--config",
    'ui.diff-editor=["fish", "-c", "git diff | patch -R -p1 -d $output"]',
  }, { stderr = true }, function(ret)
    if ret.code ~= 0 then return vim.notify(ret.stderr, vim.log.levels.ERROR) end
    vim.schedule(function() require("jj.cmd").describe(nil, "@-") end)
  end)
end

return M
