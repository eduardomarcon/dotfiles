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

            dap.adapters.delve = function(callback, config)
                local port = config.port or 38697
                callback({
                    type = "server",
                    port = port,
                    executable = {
                        command = vim.fn.exepath("dlv"),
                        args = { "dap", "-l", "127.0.0.1:" .. port },
                    },
                    options = {
                        initialize_timeout_sec = 20,
                    },
                })
            end

            local function load_env(file)
                local env = {}
                local path = vim.fn.getcwd() .. "/" .. file
                if vim.fn.filereadable(path) == 1 then
                    for _, line in ipairs(vim.fn.readfile(path)) do
                        local key, val = line:match("^([%w_]+)=(.+)$")
                        if key then
                            env[key] = val
                        end
                    end
                end
                return env
            end

            dap.configurations.go = { {
                    type = "delve",
                    name = "Debug (cmd/server)",
                    mode = "debug",
                    request = "launch",
                    program = "${workspaceFolder}/cmd/server",
                    port = 38697,
                    env = function() return load_env("variables.env") end,
                    args = {},
                    showLog = true,
                    console = "internalConsole",
                    outputMode = "remote",
                },
                {
                    type = "delve",
                    name = "Debug (current file)",
                    mode = "debug",
                    request = "launch",
                    program = "${fileDirname}",
                    port = 38697,
                    args = {},
                },
                {
                    type = "delve",
                    name = "Debug Package",
                    mode = "debug",
                    request = "launch",
                    program = "${workspaceFolder}",
                    port = 38697,
                    args = {},
                },
            }

            dapui.setup({
                icons = { expanded = "▾", collapsed = "▸" },
                layouts = {
                    {
                        elements = {
                            { id = "scopes",      size = 0.33 },
                            { id = "breakpoints", size = 0.17 },
                            { id = "stacks",      size = 0.5 },
                        },
                        size = 40,
                        position = "left",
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
            vim.keymap.set("n", "<leader>du", dapui.toggle, { noremap = true, desc = "Toggle UI" })
            vim.keymap.set("n", "<leader>dt", dap.terminate, { noremap = true, desc = "Terminate" })
            vim.keymap.set("n", "<leader>dr", dap.restart, { noremap = true, desc = "Restart" })
            vim.keymap.set("n", "<leader>dh", function() require("dap.ui.widgets").hover() end, { noremap = true, desc = "Hover Variables" })
            vim.keymap.set("n", "<leader>dc", dap.clear_breakpoints, { noremap = true, desc = "Clear Breakpoints" })
            vim.keymap.set("n", "<leader>dB", function()
                dap.set_breakpoint(vim.fn.input("Breakpoint condition: "))
            end, { noremap = true, desc = "Conditional Breakpoint" })
            vim.keymap.set("n", "<leader>de", function()
                dapui.eval(vim.fn.input("Expression: "))
            end, { noremap = true, desc = "Evaluate Expression" })
            vim.keymap.set("v", "<leader>de", dapui.eval, { noremap = true, desc = "Evaluate Selection" })
            vim.keymap.set("n", "<leader>dh", require("dap.ui.widgets").hover, { noremap = true, desc = "Hover Variables" })
            vim.keymap.set("n", "<leader>dp", require("dap.ui.widgets").preview, { noremap = true, desc = "Preview" })
            vim.keymap.set("n", "<leader>dR", function()
                dapui.float_element("repl", { width = 80, height = 20, enter = true })
            end, { noremap = true, desc = "Open REPL (float)" })
            local win_restore = nil
            vim.keymap.set("n", "<leader>dm", function()
                if win_restore then
                    vim.cmd(win_restore)
                    win_restore = nil
                else
                    win_restore = vim.fn.winrestcmd()
                    vim.cmd("wincmd _ | wincmd |")
                end
            end, { noremap = true, desc = "Toggle maximize window" })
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
