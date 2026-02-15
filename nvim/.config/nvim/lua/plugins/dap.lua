return {
	{
		"mfussenegger/nvim-dap",
		dependencies = {
			"rcarriga/nvim-dap-ui",
			"nvim-neotest/nvim-nio",
		},
		config = function()
			local dap = require("dap")
			local dapui = require("dapui")

			dap.adapters.delve = {
				type = "server",
				port = "${port}",
				executable = {
					command = "dlv",
					args = { "dap", "-l", "127.0.0.1:${port}" },
					detached = vim.fn.has("win32") == 0,
				},
			}

			dap.configurations.go = {
				{
					type = "delve",
					name = "Debug",
					mode = "debug",
					request = "launch",
					program = "${fileDirname}",
					args = {},
					outputMode = "remote",
				},
			}

			dapui.setup({
				icons = { expanded = "▾", collapsed = "▸" },
				layouts = {
					{
						elements = {
							{ id = "scopes", size = 0.33 },
							{ id = "breakpoints", size = 0.17 },
							{ id = "stacks", size = 0.5 },
						},
						size = 40,
						position = "left",
					},
					{
						elements = {
							{ id = "repl", size = 1 },
						},
						size = 10,
						position = "bottom",
					},
				},
			})

			dap.listeners.after.event_initialized["dapui_config"] = function()
				dapui.open()
			end

			vim.fn.sign_define("DapBreakpoint", { text = "●", texthl = "DapBreakpoint" })
			vim.fn.sign_define("DapStopped", { text = "▶", texthl = "DapStopped" })

			vim.keymap.set("n", "<F8>", dap.continue, { noremap = true, desc = "Continue" })
			vim.keymap.set("n", "<F6>", dap.step_over, { noremap = true, desc = "Step Over" })
			vim.keymap.set("n", "<F7>", dap.step_into, { noremap = true, desc = "Step Into" })
			vim.keymap.set("n", "<F5>", dap.step_out, { noremap = true, desc = "Step Out" })
			vim.keymap.set("n", "<leader>db", dap.toggle_breakpoint, { noremap = true, desc = "Toggle Breakpoint" })
			vim.keymap.set("n", "<leader>dr", dap.run_to_cursor, { noremap = true, desc = "Run to Cursor" })
			vim.keymap.set("n", "<leader>dt", dap.terminate, { noremap = true, desc = "Terminate" })
			vim.keymap.set("n", "<leader>du", dapui.toggle, { noremap = true, desc = "Toggle UI" })
			vim.keymap.set("n", "<leader>de", dapui.eval, { noremap = true, desc = "Evaluate Selection" })
			local win_restore = nil
			vim.keymap.set("n", "<leader>dm", function()
				if win_restore then
					vim.cmd(win_restore)
					win_restore = nil
				else
					win_restore = vim.fn.winrestcmd()
					vim.cmd("wincmd _ | wincmd |")
				end
			end, { noremap = true, desc = "Toggle Minimap" })
		end,
	},

	{
		"rcarriga/nvim-dap-ui",
		dependencies = { "mfussenegger/nvim-dap", "nvim-neotest/nvim-nio" },
	},

	{
		"nvim-neotest/nvim-nio",
	},
}
