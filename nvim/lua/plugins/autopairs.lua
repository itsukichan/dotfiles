return {
  -- 括弧・引用符の自動ペア ( → (), { → {}, [ → [], " → ""
  {
    "windwp/nvim-autopairs",
    event = "InsertEnter",
    config = function()
      require("nvim-autopairs").setup()
      -- nvim-cmp と連携（補完確定時に自動で括弧を追加）
      local cmp_autopairs = require("nvim-autopairs.completion.cmp")
      require("cmp").event:on("confirm_done", cmp_autopairs.on_confirm_done())
    end,
  },

  -- HTML/JSX の自動閉じタグ <div> → <div></div>
  {
    "windwp/nvim-ts-autotag",
    event = "InsertEnter",
    config = function()
      require("nvim-ts-autotag").setup()
    end,
  },
}
