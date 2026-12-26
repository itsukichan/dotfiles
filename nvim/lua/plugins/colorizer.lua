return {
  "NvChad/nvim-colorizer.lua",
  event = { "BufReadPost", "BufNewFile" },
  config = function()
    require("colorizer").setup({
      filetypes = {
        "html", "css", "scss", "javascript", "typescript",
        "javascriptreact", "typescriptreact", "vue", "astro",
        "lua", "json",
      },
      user_default_options = {
        css = true,
        tailwind = true,
        mode = "background",
      },
    })
  end,
}
