return {
  "stevearc/oil.nvim",
  config = function()
    require("oil").setup({
      -- Netrw の代わりに oil を使う
      default_file_explorer = true,
      -- 隠しファイルを表示
      view_options = {
        show_hidden = true,
      },
    })
    -- <Space>e でカレントファイルのディレクトリを開く
    vim.keymap.set("n", "<leader>e", "<cmd>Oil<cr>", { desc = "Open file explorer" })
  end,
}
