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

    {
      "coder/claudecode.nvim",
      dependencies = { "folke/snacks.nvim" },
      config = true,
      keys = {
        { "<leader>a", nil, desc = "AI/Claude Code" },
        { "<leader>ac", "<cmd>ClaudeCode<cr>", desc = "Toggle Claude" },
        { "<leader>af", "<cmd>ClaudeCodeFocus<cr>", desc = "Focus Claude" },
        { "<leader>ar", "<cmd>ClaudeCode --resume<cr>", desc = "Resume Claude" },
        { "<leader>aC", "<cmd>ClaudeCode --continue<cr>", desc = "Continue Claude" },
        { "<leader>am", "<cmd>ClaudeCodeSelectModel<cr>", desc = "Select Claude model" },
        { "<leader>ab", "<cmd>ClaudeCodeAdd %<cr>", desc = "Add current buffer" },
        { "<leader>as", "<cmd>ClaudeCodeSend<cr>", mode = "v", desc = "Send to Claude" },
        {
          "<leader>as",
          "<cmd>ClaudeCodeTreeAdd<cr>",
          desc = "Add file",
          ft = { "NvimTree", "neo-tree", "oil", "minifiles", "netrw" },
        },
        -- Diff management
        { "<leader>aa", "<cmd>ClaudeCodeDiffAccept<cr>", desc = "Accept diff" },
        { "<leader>ad", "<cmd>ClaudeCodeDiffDeny<cr>", desc = "Deny diff" },
      },
    }
}
