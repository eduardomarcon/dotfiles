return {
    "nvim-neotest/neotest",
    dependencies = {
        "nvim-neotest/nvim-nio",
        "nvim-lua/plenary.nvim",
        "antoinemadec/FixCursorHold.nvim",
        "nvim-treesitter/nvim-treesitter",
        "fredrikaverpil/neotest-golang",
        "marilari88/neotest-vitest",
    },
    ft = { "go", "typescript", "typescriptreact", "javascript", "javascriptreact" },
    config = function()
        local neotest = require("neotest")

        neotest.setup({
            adapters = {
                require("neotest-golang")({
                    dap_go_enabled = true,
                }),
                require("neotest-vitest"),
            },
        })

        vim.keymap.set("n", "<leader>nr", function()
            neotest.run.run()
        end, { desc = "Neotest: run nearest test" })

        vim.keymap.set("n", "<leader>nf", function()
            neotest.run.run(vim.fn.expand("%"))
        end, { desc = "Neotest: run file tests" })

        vim.keymap.set("n", "<leader>nd", function()
            neotest.run.run({ strategy = "dap" })
        end, { desc = "Neotest: debug nearest test" })

        vim.keymap.set("n", "<leader>ns", function()
            neotest.summary.toggle()
        end, { desc = "Neotest: toggle summary" })

        vim.keymap.set("n", "<leader>no", function()
            neotest.output_panel.toggle()
        end, { desc = "Neotest: toggle output panel" })

        vim.keymap.set("n", "]n", function()
            neotest.jump.next({ status = "failed" })
        end, { desc = "Neotest: next failed test" })

        vim.keymap.set("n", "[n", function()
            neotest.jump.prev({ status = "failed" })
        end, { desc = "Neotest: prev failed test" })
    end,
}
