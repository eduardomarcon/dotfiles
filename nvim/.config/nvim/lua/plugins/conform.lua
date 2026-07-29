return {
    "stevearc/conform.nvim",
    dependencies = { "williamboman/mason.nvim" },
    event = { "BufWritePre" },
    cmd = { "ConformInfo" },
    config = function()
        require("conform").setup({
            formatters_by_ft = {
                lua = { "stylua" },
                go = { "goimports", "gofumpt", "golines" },
                javascript = { "biome" },
                javascriptreact = { "biome" },
                typescript = { "biome" },
                typescriptreact = { "biome" },
                json = { "biome" },
                jsonc = { "biome" },
                css = { "biome" },
                sql = { "sql_formatter" },
            },
            format_on_save = function(bufnr)
                -- Don't format special buffers or SQL files on save
                if vim.bo[bufnr].buftype ~= "" or vim.bo[bufnr].filetype == "sql" then
                    return
                end
                return {
                    timeout_ms = 3000,
                    lsp_fallback = true,
                }
            end,
            formatters = {
                golines = {
                    prepend_args = { "--base-formatter=gofumpt" },
                },
                biome = {
                    command = function()
                        local local_biome = vim.fn.findfile("node_modules/.bin/biome", ".;")
                        if local_biome ~= "" then
                            return local_biome
                        end
                        return "biome"
                    end,
                },
            },
        })

        vim.keymap.set({ "n", "v" }, "<leader>f", function()
            require("conform").format({ async = false, lsp_fallback = true })
        end, { desc = "Format buffer" })
    end,
}
