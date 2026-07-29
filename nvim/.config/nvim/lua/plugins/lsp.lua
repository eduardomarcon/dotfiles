return {
    {
        "williamboman/mason.nvim",
        build = ":MasonUpdate",
        config = function()
            require("mason").setup()
        end,
    },

    {
        "williamboman/mason-lspconfig.nvim",
        dependencies = { "williamboman/mason.nvim" },
        config = function()
            require("mason-lspconfig").setup({
                ensure_installed = {
                    "gopls",
                    "lua_ls",
                    "biome",
                    "cssls",
                    "jsonls",
                    "html",
                    "sqls",
                },
                automatic_installation = true,
            })
        end,
    },

    {
        "ThePrimeagen/refactoring.nvim",
        dependencies = {
            "nvim-lua/plenary.nvim",
            "nvim-treesitter/nvim-treesitter",
            "lewis6991/async.nvim",
        },
        keys = {
            { "<leader>cv", function() return require("refactoring").extract_var() end, mode = "x", expr = true, desc = "Extract Variable" },
            { "<leader>cf", function() return require("refactoring").extract_func() end, mode = "x", expr = true, desc = "Extract Function" },
            { "<leader>ci", function() return require("refactoring").inline_var() end,  mode = { "n", "x" }, expr = true, desc = "Inline Variable" },
        },
        opts = {},
    },

    {
        "neovim/nvim-lspconfig",
        dependencies = {
            "williamboman/mason.nvim",
            "williamboman/mason-lspconfig.nvim",
            "hrsh7th/cmp-nvim-lsp",
            "hrsh7th/cmp-buffer",
            "hrsh7th/cmp-path",
            "hrsh7th/cmp-cmdline",
            "hrsh7th/nvim-cmp",
        },
        config = function()
            local capabilities = require("cmp_nvim_lsp").default_capabilities()

            -- Keymaps globais
            vim.keymap.set("n", "gd", vim.lsp.buf.definition, { noremap = true })
            vim.keymap.set("n", "gD", vim.lsp.buf.declaration, { noremap = true })
            vim.keymap.set("n", "gi", vim.lsp.buf.implementation, { noremap = true })
            vim.keymap.set("n", "gr", vim.lsp.buf.references, { noremap = true })
            vim.keymap.set("n", "K", vim.lsp.buf.hover, { noremap = true })
            vim.keymap.set("n", "<leader>cn", vim.lsp.buf.rename, { noremap = true })
            vim.keymap.set("n", "<leader>ca", vim.lsp.buf.code_action, { noremap = true })

            -- Diagnóstico navigation
            vim.keymap.set("n", "[d", vim.diagnostic.goto_prev, { desc = "Prev diagnostic" })
            vim.keymap.set("n", "]d", vim.diagnostic.goto_next, { desc = "Next diagnostic" })
            vim.keymap.set("n", "<leader>e", vim.diagnostic.open_float, { desc = "Diagnostic float" })
            vim.keymap.set("n", "<leader>q", vim.diagnostic.setloclist, { desc = "Diagnostics to loclist" })

            -- Inlay hints toggle
            vim.keymap.set("n", "<leader>li", function()
                vim.lsp.inlay_hint.enable(not vim.lsp.inlay_hint.is_enabled())
            end, { desc = "Toggle inlay hints" })

            -- Diagnósticos
            vim.diagnostic.config({
                virtual_text = true,
                underline = true,
            })

            vim.lsp.config("lua_ls", {
                cmd = { "lua-language-server" },
                filetypes = { "lua" },
                root_dir = function(fname)
                    return vim.fn.getcwd()
                end,
                capabilities = capabilities,
                settings = {
                    Lua = {
                        runtime = {
                            version = "LuaJIT",
                            path = vim.split(package.path, ";"),
                        },
                        diagnostics = {
                            globals = { "vim" },
                        },
                        workspace = {
                            checkThirdParty = false,
                        },
                        telemetry = {
                            enable = false,
                        },
                    },
                },
            })

            vim.lsp.config("gopls", {
                cmd = { "gopls" },
                filetypes = { "go", "gomod", "gowork" },
                root_markers = { "go.work", "go.mod", ".git" },
                capabilities = capabilities,
                settings = {
                    gopls = {
                        gofumpt = true,
                        completeUnimported = true,
                        usePlaceholders = false,
                        analyses = {
                            unusedparams = true,
                            shadow = true,
                            unusedwrite = true,
                            unusedvariable = true,
                            nilness = true,
                            useany = true,
                        },
                        staticcheck = true,
                        vulncheck = "Imports",
                        semanticTokens = true,
                        hints = {
                            assignVariableTypes = true,
                            compositeLiteralFields = true,
                            compositeLiteralTypes = true,
                            constantValues = true,
                            functionTypeParameters = true,
                            parameterNames = true,
                            rangeVariableTypes = true,
                        },
                        codelenses = {
                            gc_details = true,
                            generate = true,
                            run_govulncheck = true,
                            test = true,
                            tidy = true,
                        },
                    },
                },
            })

            vim.lsp.config("biome", {
                cmd = { "biome", "lsp-proxy" },
                filetypes = {
                    "javascript", "javascriptreact",
                    "typescript", "typescriptreact",
                    "json", "jsonc",
                    "css",
                },
                root_markers = { "biome.json", "biome.jsonc" },
                capabilities = capabilities,
            })

            vim.lsp.config("cssls", {
                cmd = { "vscode-css-language-server", "--stdio" },
                filetypes = { "css", "scss", "less" },
                root_markers = { "package.json", ".git" },
                capabilities = capabilities,
            })

            vim.lsp.config("jsonls", {
                cmd = { "vscode-json-language-server", "--stdio" },
                filetypes = { "json", "jsonc" },
                root_markers = { ".git" },
                capabilities = capabilities,
            })

            vim.lsp.config("html", {
                cmd = { "vscode-html-language-server", "--stdio" },
                filetypes = { "html" },
                root_markers = { "package.json", ".git" },
                capabilities = capabilities,
            })

            vim.lsp.config("sqls", {
                cmd = { "sqls" },
                filetypes = { "sql", "mysql" },
                root_markers = { ".git" },
                capabilities = capabilities,
            })

            vim.lsp.enable("gopls")
            vim.lsp.enable("lua_ls")
            vim.lsp.enable("biome")
            vim.lsp.enable("cssls")
            vim.lsp.enable("jsonls")
            vim.lsp.enable("html")
            vim.lsp.enable("sqls")
        end,
    },

    {
        "pmizio/typescript-tools.nvim",
        dependencies = {
            "nvim-lua/plenary.nvim",
            "neovim/nvim-lspconfig",
        },
        ft = { "typescript", "typescriptreact", "javascript", "javascriptreact" },
        opts = {
            settings = {
                tsserver_file_preferences = {
                    includeInlayParameterNameHints = "all",
                    includeInlayFunctionParameterTypeHints = true,
                    includeInlayVariableTypeHints = true,
                    includeInlayPropertyDeclarationTypeHints = true,
                    includeInlayFunctionLikeReturnTypeHints = true,
                    includeInlayEnumMemberValueHints = true,
                },
                jsx_close_tag = {
                    enable = true,
                    filetypes = { "javascriptreact", "typescriptreact" },
                },
            },
        },
    },
}
