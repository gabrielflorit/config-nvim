return {
  "nvim-lualine/lualine.nvim",
  opts = function(_, opts)
    local tsc_status = require("utils.tsc-status")

    -- Add tsc status component to lualine sections
    table.insert(opts.sections.lualine_x, {
      function()
        return tsc_status.get_lualine_component()
      end,
      color = function()
        local status = tsc_status.get_status()
        if status == "running" then
          return { fg = "#ffda7b" } -- yellow
        elseif status == "ok" then
          return { fg = "#9ece6a" } -- green
        elseif status == "error" then
          return { fg = "#f7768e" } -- red
        else
          return nil
        end
      end,
    })

    return opts
  end,
}