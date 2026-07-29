return {
	{
		"github/copilot.vim",
		event = "InsertEnter",
		cmd = "Copilot",
		config = function()
			vim.g.copilot_no_tab_map = true

			vim.keymap.set("i", "<Right>", function()
				local suggestion = vim.fn["copilot#GetDisplayedSuggestion"]()
				if suggestion.text ~= "" then
					return vim.fn["copilot#Accept"]("\\<CR>")
				else
					return vim.api.nvim_replace_termcodes("<Right>", true, false, true)
				end
			end, { expr = true, replace_keycodes = false, desc = "Accept Copilot suggestion or move right" })

			vim.keymap.set("i", "<Esc>", function()
				local suggestion = vim.fn["copilot#GetDisplayedSuggestion"]()
				if suggestion.text ~= "" then
					return "<Plug>(copilot-dismiss)"
				else
					return vim.api.nvim_replace_termcodes("<Esc>", true, false, true)
				end
			end, { expr = true, replace_keycodes = false, desc = "Dismiss Copilot or exit insert" })
		end,
	},
	{
		"olimorris/codecompanion.nvim",
		version = "^19.0.0",
		dependencies = {
			"nvim-lua/plenary.nvim",
			"nvim-treesitter/nvim-treesitter",
		},
		keys = {
			{ "<leader>aa", "<cmd>CodeCompanionChat Toggle<cr>", mode = { "n", "v" }, desc = "Toggle AI chat" },
			{ "<leader>an", "<cmd>CodeCompanionChat<cr>", mode = { "n", "v" }, desc = "New AI chat" },
			{ "<leader>as", "<cmd>CodeCompanion<cr>", mode = { "n", "v" }, desc = "Inline AI prompt" },
			{ "<leader>ac", "<cmd>CodeCompanionActions<cr>", mode = { "n", "v" }, desc = "AI actions" },
			{ "<leader>ae", "<cmd>CodeCompanion /explain<cr>", mode = "v", desc = "Explain selection" },
			{ "<leader>af", "<cmd>CodeCompanion /fix<cr>", mode = "v", desc = "Fix selection" },
			{ "<leader>at", "<cmd>CodeCompanion /tests<cr>", mode = "v", desc = "Generate tests" },
			{ "<leader>al", "<cmd>CodeCompanion /lsp<cr>", mode = { "n", "v" }, desc = "Explain LSP diagnostics" },
		},
		opts = {
			strategies = {
				chat = {
					adapter = "copilot",
					model = "claude-sonnet-4.5",
				},
				inline = {
					adapter = "copilot",
					model = "claude-sonnet-4.5",
				},
				cmd = {
					adapter = "copilot",
					model = "claude-sonnet-4.5",
				},
			},
			display = {
				chat = {
					window = {
						layout = "vertical",
						width = 0.40,
						position = "right",
					},
					show_settings = false,
					show_token_count = true,
				},
				action_palette = {
					provider = "telescope",
				},
			},

			opts = {
				log_level = "ERROR",
				send_code = true,
			},
		},
	},
}
