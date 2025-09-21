return {
  "stevearc/oil.nvim",
  opts = {},
  keys = { { "-", "<CMD>Oil<CR>", desc = "Open parent directory" } },
  -- Optional dependencies
  dependencies = { { "nvim-mini/mini.icons", opts = {} } },
  -- Lazy loading is not recommended because it is very tricky to make it work correctly in all situations.
  lazy = false,
  init = function()
    require("oil").setup({
      keymaps = {
        ["<C-s>"] = false,
        ["<C-h>"] = false,
        ["<C-t>"] = false,
        ["<C-p>"] = "actions-preview",
        ["<C-c>"] = false,
        ["<C-l>"] = false,
      },
    })
  end,
}
