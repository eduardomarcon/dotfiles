return {
    {
        "mfussenegger/nvim-dap",
        dependencies = {
            "rcarriga/nvim-dap-ui",
            "nvim-neotest/nvim-nio",
            "williamboman/mason.nvim",
        },
        config = function()
            local dap = require("dap")
            local dapui = require("dapui")

            dap.adapters.delve = {
                type = "executable",
                command = vim.fn.exepath("dlv"),
                args = { "dap" },
            }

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

            dap.configurations.go = {
                {
                    type = "delve",
                    name = "Debug (cmd/server)",
                    mode = "debug",
                    request = "launch",
                    program = "${workspaceFolder}/cmd/server",
                    cwd = "${workspaceFolder}",
                    env = function() return load_env("variables.env") end,
                    args = {},
                    showLog = true,
                    console = "internalConsole",
                    outputMode = "remote",
                },
                {
                    type = "delve",
                    name = "Debug (current file dir)",
                    mode = "debug",
                    request = "launch",
                    program = "${fileDirname}",
                    args = {},
                },
                {
                    type = "delve",
                    name = "Debug Package",
                    mode = "debug",
                    request = "launch",
                    program = "${workspaceFolder}",
                    args = {},
                },
            }

            -- JS/TS debug adapter (install via :MasonInstall js-debug-adapter)
            pcall(function()
                local js_debug_path = require("mason-registry")
                    .get_package("js-debug-adapter")
                    :get_install_path() .. "/js-debug/src/dapDebugServer.js"

                dap.adapters["pwa-chrome"] = {
                    type = "server",
                    host = "localhost",
                    port = "${port}",
                    executable = {
                        command = "node",
                        args = { js_debug_path, "${port}" },
                    },
                }

                dap.configurations.typescriptreact = {
                    {
                        type = "pwa-chrome",
                        request = "launch",
                        name = "Launch Chrome (Vite)",
                        url = "http://localhost:5173",
                        webRoot = "${workspaceFolder}",
                        sourceMaps = true,
                    },
                }
                dap.configurations.typescript = dap.configurations.typescriptreact
                dap.configurations.javascript = dap.configurations.typescriptreact
                dap.configurations.javascriptreact = dap.configurations.typescriptreact
            end)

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
                    {
                        elements = {
                            { id = "repl", size = 1 },
                        },
                        size = 15,
                        position = "bottom",
                    },
                },
            })

            dap.listeners.after.event_initialized["dapui_config"] = function()
                dapui.open()
            end
            dap.listeners.before.event_terminated["dapui_config"] = function()
                dapui.close()
            end
            dap.listeners.before.event_exited["dapui_config"] = function()
                dapui.close()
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
            local dap_maximized = false
            vim.keymap.set("n", "<leader>dm", function()
                if dap_maximized then
                    dapui.close()
                    dapui.open()
                    dap_maximized = false
                else
                    vim.cmd("wincmd _ | wincmd |")
                    dap_maximized = true
                end
            end, { noremap = true, desc = "Toggle maximize panel" })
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
