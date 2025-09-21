-- Autocmds are automatically loaded on the VeryLazy event
-- Default autocmds that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/autocmds.lua
--
-- Add any additional autocmds here
-- with `vim.api.nvim_create_autocmd`
--
-- Or remove existing autocmds by their group name (which is prefixed with `lazyvim_` for the defaults)
-- e.g. vim.api.nvim_del_augroup_by_name("lazyvim_wrap_spell")

-- Run tsc on the entire repo when saving TypeScript files
vim.api.nvim_create_autocmd("BufWritePost", {
  pattern = "*.ts",
  callback = function()
    local tsc_status = require("utils.tsc-status")

    tsc_status.set_running()
    vim.cmd("redrawstatus") -- Force lualine update

    -- Run tsc asynchronously
    vim.fn.jobstart("tsc --noEmit", {
      stdout_buffered = true,
      stderr_buffered = true,
      on_exit = function(_, exit_code)
        if exit_code == 0 then
          tsc_status.set_ok()
        else
          tsc_status.set_error()
        end
        vim.cmd("redrawstatus")

        -- Auto-clear status after 3 seconds if OK
        if exit_code == 0 then
          vim.defer_fn(function()
            if tsc_status.get_status() == "ok" then
              tsc_status.status = "idle"
              vim.cmd("redrawstatus")
            end
          end, 3000)
        end
      end,
      on_stderr = function(_, data)
        if data and #data > 0 then
          local output = table.concat(data, "\n")
          local tsc_status = require("utils.tsc-status")
          local diagnostics = tsc_status.parse_tsc_output(output)
          tsc_status.set_quickfix(diagnostics)
        end
      end,
    })
  end,
  desc = "Run tsc on TypeScript file save with status tracking",
})
