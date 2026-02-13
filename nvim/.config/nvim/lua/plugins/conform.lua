return {
    "stevearc/conform.nvim",
    dependencies = { "williamboman/mason.nvim" },
    event = { "BufWritePre" },
    cmd = { "ConformInfo" },
    config = function()
        require("conform").setup({
            formatters_by_ft = {
                go = { "goimports", "gofumpt", "golines" },
            },
            format_on_save = {
                timeout_ms = 3000,
                lsp_fallback = true,
            },
            formatters = {
                golines = {
                    prepend_args = { "--base-formatter=gofumpt" },
                },
            },
        })

        vim.keymap.set({ "n", "v" }, "<leader>f", function()
            require("conform").format({ async = false, lsp_fallback = true })
        end, { desc = "Format buffer" })
    end,
}
