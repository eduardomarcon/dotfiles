return {
    {
        "supermaven-inc/supermaven-nvim",
        event = "InsertEnter",
        config = function()
            require("supermaven-nvim").setup({
                keymaps = {
                    accept_suggestion = nil,
                    clear_suggestion = nil,
                    accept_word = nil,
                },
                disable_keymaps = true,
                color = {
                    suggestion_color = "#585858",
                },
            })

            vim.keymap.set("i", "<Right>", function()
                local preview = require("supermaven-nvim.completion_preview")
                if preview.has_suggestion() then
                    preview.on_accept_suggestion()
                else
                    vim.api.nvim_feedkeys(
                        vim.api.nvim_replace_termcodes("<Right>", true, false, true), "n", false
                    )
                end
            end, { desc = "Supermaven: accept suggestion or move right" })

            vim.keymap.set("i", "<Esc>", function()
                local preview = require("supermaven-nvim.completion_preview")
                if preview.has_suggestion() then
                    preview.on_dispose_inlay()
                else
                    vim.api.nvim_feedkeys(
                        vim.api.nvim_replace_termcodes("<Esc>", true, false, true), "n", false
                    )
                end
            end, { desc = "Supermaven: clear suggestion or exit insert" })

            local binary = require("supermaven-nvim.binary.binary_handler")
            binary.open_popup = function(self)
                self:use_free_version()
            end
        end,
    },

    -- {
    --     "github/copilot.vim",
    --     event = "InsertEnter",
    --     config = function()
    --         vim.g.copilot_no_tab_map = true
    --
    --         vim.keymap.set("i", "<Right>", function()
    --             local suggestion = vim.fn["copilot#GetDisplayedSuggestion"]()
    --             if suggestion.text ~= "" then
    --                 return vim.fn["copilot#Accept"]("\\<CR>")
    --             else
    --                 return vim.api.nvim_replace_termcodes("<Right>", true, false, true)
    --             end
    --         end, { expr = true, replace_keycodes = false, desc = "Accept Copilot suggestion or move right" })
    --
    --         vim.keymap.set("i", "<Esc>", function()
    --             local suggestion = vim.fn["copilot#GetDisplayedSuggestion"]()
    --             if suggestion.text ~= "" then
    --                 return "<Plug>(copilot-dismiss)"
    --             else
    --                 return vim.api.nvim_replace_termcodes("<Esc>", true, false, true)
    --             end
    --         end, { expr = true, replace_keycodes = false, desc = "Dismiss Copilot or exit insert" })
    --     end,
    -- },

    {
        "yetone/avante.nvim",
        event = "VeryLazy",
        version = false,
        build = "make",
        dependencies = {
            "nvim-treesitter/nvim-treesitter",
            "stevearc/dressing.nvim",
            "nvim-lua/plenary.nvim",
            "MunifTanjim/nui.nvim",
        },
        opts = {
            provider = vim.env.ANTHROPIC_API_KEY and "claude" or "copilot",
            providers = {
                claude = {
                    model = "claude-sonnet-4-5-20250929",
                },
                copilot = {
                    model = "claude-sonnet-4-5-20250929",
                },
            },
        },
        keys = {
            { "<leader>aa", "<cmd>AvanteToggle<cr>", desc = "Avante: Toggle" },
            { "<leader>aa", "<cmd>AvanteToggle<cr>", desc = "Avante: Toggle", mode = "v" },
        },
    },
}
