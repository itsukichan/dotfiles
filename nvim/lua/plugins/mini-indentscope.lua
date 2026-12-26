return {
  "echasnovski/mini.indentscope",
  event = { "BufReadPost", "BufNewFile" },
  config = function()
    require("mini.indentscope").setup({
      symbol = "│",
      options = {
        try_as_border = true,
      },
    })

    -- ダッシュボードなど特定のファイルタイプでは無効化
    vim.api.nvim_create_autocmd("FileType", {
      pattern = { "dashboard", "lazy", "mason", "help", "toggleterm" },
      callback = function()
        vim.b.miniindentscope_disable = true
      end,
    })
  end,
}
