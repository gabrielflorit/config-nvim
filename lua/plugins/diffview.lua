return {
  "sindrets/diffview.nvim",
  opts = function()
    local actions = require("diffview.actions")
    return {
      enhanced_diff_hl = true,
      keymaps = {
        view = {
          ["<CR>"] = actions.focus_files,
        },
        file_history_panel = {
          ["j"] = actions.select_next_entry,
          ["k"] = actions.select_prev_entry,
          ["<CR>"] = actions.focus_entry,
          ["<TAB>"] = "<CMD>tabnext<CR>",
        },
        file_panel = {
          ["j"] = actions.select_next_entry,
          ["k"] = actions.select_prev_entry,
          ["<CR>"] = actions.focus_entry,
          ["cc"] = "<CMD>Git commit -q <bar> wincmd J<CR>",
          ["ca"] = "<CMD>Git commit --amend <bar> wincmd J<CR>",
          ["<TAB>"] = "<CMD>tabnext<CR>",
        },
      },
      file_panel = {
        win_config = {
          width = 50,
        },
      },
    }
  end,
  keys = {
    { "<leader>od", "<CMD>DiffviewOpen<CR>", desc = "Open diffview" },
    { "<leader>oh", "<CMD>DiffviewFileHistory<CR>", desc = "Open diffview in file history mode" },
    { "<leader>or", "<CMD>DiffviewOpen origin/HEAD..HEAD --imply-local<CR>", desc = "Open diffview to review PR" },
  },
}
