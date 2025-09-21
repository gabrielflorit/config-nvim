local M = {}

M.status = "idle" -- "idle", "running", "ok", "error"
M.errors = {}

function M.set_running()
  M.status = "running"
  M.errors = {}
end

function M.set_ok()
  M.status = "ok"
  M.errors = {}
end

function M.set_error(errors)
  M.status = "error"
  M.errors = errors or {}
end

function M.get_status()
  return M.status
end

function M.get_errors()
  return M.errors
end

function M.get_lualine_component()
  if M.status == "running" then
    return "LINTING ⏳"
  elseif M.status == "ok" then
    return "LINTING: OK"
  elseif M.status == "error" then
    return "LINTING: ERROR"
  else
    return ""
  end
end

-- Parse tsc output into diagnostic format
function M.parse_tsc_output(output)
  local diagnostics = {}

  for line in output:gmatch("[^\r\n]+") do
    -- Match tsc error format: filename(line,col): error TS#### message
    local file, line_num, col, code, message = line:match("([^%(]+)%((%d+),(%d+)%):%s*error%s+(TS%d+):%s*(.+)")

    if file and line_num and col and message then
      table.insert(diagnostics, {
        filename = file,
        lnum = tonumber(line_num),
        col = tonumber(col),
        text = string.format("[%s] %s", code or "", message),
        type = "E"
      })
    end
  end

  return diagnostics
end

-- Set diagnostics in quickfix or trouble
function M.set_quickfix(diagnostics)
  if #diagnostics > 0 then
    vim.fn.setqflist(diagnostics, "r")

    -- Try to use trouble if available, otherwise fallback to quickfix
    local ok, trouble = pcall(require, "trouble")
    if ok then
      trouble.open("quickfix")
    else
      vim.cmd("copen")
    end
  else
    -- Close both trouble and quickfix
    local ok, trouble = pcall(require, "trouble")
    if ok then
      trouble.close()
    end
    vim.cmd("cclose")
  end
end

return M