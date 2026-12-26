return {
  "nvim-treesitter/nvim-treesitter",
  build = function()
    require("nvim-treesitter").install({
      "html", "css", "javascript", "typescript", "tsx",
      "rust", "python", "go", "gomod",
      "lua", "json", "yaml", "toml", "markdown", "bash", "fish",
      "php", "dockerfile", "vue", "astro",
    })
  end,
}
