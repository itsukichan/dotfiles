return {
  "olrtg/nvim-emmet",
  ft = { "html", "css", "javascript", "typescript", "javascriptreact", "typescriptreact", "vue", "astro", "php" },
  config = function()
    vim.keymap.set({ "n", "v" }, "<leader>xe", require("nvim-emmet").wrap_with_abbreviation, { desc = "Emmet wrap" })
  end,
}
