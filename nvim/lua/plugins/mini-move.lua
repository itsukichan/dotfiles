return {
	"echasnovski/mini.move",
	event = { "BufReadPost", "BufNewFile" },
	config = function()
		require("mini.move").setup({
			mappings = {
				-- Visual モード: 選択範囲を移動
				left = "<M-h>",
				right = "<M-l>",
				down = "<M-j>",
				up = "<M-k>",
				-- Normal モード: 現在行を移動
				line_left = "<M-h>",
				line_right = "<M-l>",
				line_down = "<M-j>",
				line_up = "<M-k>",
			},
		})
	end,
}
