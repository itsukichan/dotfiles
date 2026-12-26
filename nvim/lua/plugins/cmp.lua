return {
	"hrsh7th/nvim-cmp",
	event = "InsertEnter",
	dependencies = {
		"hrsh7th/cmp-nvim-lsp", -- LSP からの補完
		"hrsh7th/cmp-buffer", -- バッファ内の単語
		"hrsh7th/cmp-path", -- ファイルパス
		"L3MON4D3/LuaSnip", -- スニペットエンジン
		"saadparwaiz1/cmp_luasnip",
	},
	config = function()
		local cmp = require("cmp")
		local luasnip = require("luasnip")

		cmp.setup({
			snippet = {
				expand = function(args)
					luasnip.lsp_expand(args.body)
				end,
			},
			mapping = cmp.mapping.preset.insert({
				["<C-n>"] = cmp.mapping.select_next_item(), -- 次の候補
				["<C-p>"] = cmp.mapping.select_prev_item(), -- 前の候補
				["<C-d>"] = cmp.mapping.scroll_docs(4),
				["<C-u>"] = cmp.mapping.scroll_docs(-4),
				["<CR>"] = cmp.mapping.confirm({ select = true }), -- Enter で確定
				["<C-e>"] = cmp.mapping.abort(), -- 補完を閉じる
			}),
			sources = cmp.config.sources({
				{ name = "nvim_lsp" },
				{ name = "luasnip" },
			}, {
				{ name = "buffer" },
				{ name = "path" },
			}),
		})
	end,
}
