return {
	"lukas-reineke/indent-blankline.nvim",
	main = "ibl",
	event = { "BufReadPost", "BufNewFile" },
	config = function()
		require("ibl").setup({
			scope = {
				enabled = false, -- スコープ表示は mini.indentscope に任せる
			},
		})
	end,
}
