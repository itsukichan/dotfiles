return {
	"rebelot/kanagawa.nvim",
	lazy = false,
	priority = 1000,
	config = function()
		require("kanagawa").setup({
			transparent = true,
			theme = "wave",
			background = {
				dark = "wave",
				light = "lotus",
			},
			overrides = function(colors)
				return {
					-- 行番号エリア
					LineNr = { bg = "NONE" },
					CursorLineNr = { bg = "NONE" },
					-- サインカラム・折りたたみカラム
					SignColumn = { bg = "NONE" },
					FoldColumn = { bg = "NONE" },
					-- ステータスライン
					StatusLine = { bg = "NONE" },
					StatusLineNC = { bg = "NONE" },
					-- 縦分割線
					VertSplit = { bg = "NONE" },
					WinSeparator = { bg = "NONE" },
					-- タブライン
					TabLine = { bg = "NONE" },
					TabLineFill = { bg = "NONE" },
					-- カーソル行
					CursorLine = { bg = "NONE" },
					-- エンドオブバッファ(~表示エリア)
					EndOfBuffer = { bg = "NONE" },
				}
			end,
		})
		vim.cmd.colorscheme("kanagawa")
	end,
}
