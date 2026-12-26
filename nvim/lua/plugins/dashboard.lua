return {
  "nvimdev/dashboard-nvim",
  event = "VimEnter",
  dependencies = { "nvim-tree/nvim-web-devicons" },
  config = function()
    require("dashboard").setup({
      theme = "hyper",
      config = {
        week_header = { enable = true },
        shortcut = {
          { desc = " Find File", group = "Label", action = "Telescope find_files", key = "f" },
          { desc = " Recent Files", group = "Label", action = "Telescope oldfiles", key = "r" },
          { desc = " Grep Text", group = "Label", action = "Telescope live_grep", key = "g" },
          { desc = " Restore Session", group = "Label", action = "lua require('persistence').load()", key = "s" },
          { desc = " Lazy", group = "Label", action = "Lazy", key = "l" },
          { desc = " Quit", group = "Label", action = "qa", key = "q" },
        },
      },
    })
  end,
}
