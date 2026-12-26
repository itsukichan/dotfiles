-- 構文を読み取って色を付ける。言語ごとの部品（パーサー）は、
-- tree-sitter コマンド（Brewfile の tree-sitter-cli）で組み立てて入れる
local languages = {
  "html", "css", "javascript", "typescript", "tsx",
  "rust", "python", "go", "gomod",
  "lua", "json", "yaml", "toml", "markdown", "bash", "fish",
  "php", "dockerfile", "vue", "astro",
}

return {
  "nvim-treesitter/nvim-treesitter",
  lazy = false, -- 遅延読み込みに対応していない
  build = ":TSUpdate",
  config = function()
    -- 足りない部品だけを裏で入れる（そろっていれば何もしない）
    if vim.fn.executable("tree-sitter") == 1 then
      require("nvim-treesitter").install(languages)
    end

    -- main ブランチの版は自動で色を付けないので、ファイルを開いたときに始める。
    -- 部品がない言語では、Neovim の標準の色付けのままにする
    vim.api.nvim_create_autocmd("FileType", {
      group = vim.api.nvim_create_augroup("treesitter_highlight", { clear = true }),
      callback = function(args)
        pcall(vim.treesitter.start, args.buf)
      end,
    })
  end,
}
