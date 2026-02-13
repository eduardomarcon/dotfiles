return {
    {
        "dracula/vim",
        name = "dracula",
        lazy = true,
    },

    {
        "morhetz/gruvbox",
        lazy = true,
        config = function()
            vim.opt.background = "dark"
        end,
    },

    {
        "arcticicestudio/nord-vim",
        name = "nord",
        lazy = true,
    },

    {
        "catppuccin/nvim",
        name = "catppuccin",
        lazy = true,
        config = function()
            require("catppuccin").setup({
                flavour = "mocha",
                transparent_background = false,
            })
        end,
    },

    {
        "sainnhe/everforest",
        lazy = true,
        config = function()
            vim.opt.background = "dark"
        end,
    },

    {
        "rebelot/kanagawa.nvim",
        lazy = true,
        config = function()
            require("kanagawa").setup({
                background = {
                    dark = "wave",
                    light = "lotus",
                },
            })
        end,
    },

    {
        "joshdick/onedark.vim",
        name = "onedark",
        lazy = true,
    },

    {
        "EdenEast/nightfox.nvim",
        lazy = true,
        config = function()
            require("nightfox").setup({
                options = {
                    transparent = false,
                },
            })
        end,
    },

    {
        "shaunsingh/moonlight.nvim",
        name = "moonlight",
        lazy = true,
    },

    {
        "altercation/vim-colors-solarized",
        name = "solarized",
        lazy = true,
    },

    {
        "mhartington/oceanic-next",
        name = "oceanic-next",
        lazy = true,
    },

    {
        "kaicataldo/material.vim",
        lazy = true,
    },

    {
        "folke/tokyonight.nvim",
        lazy = false,
        priority = 1000,
        config = function()
            require("tokyonight").setup({
                style = "night",
                transparent = false,
                terminal_colors = true,
                styles = {
                    comments = { italic = true },
                    keywords = { italic = false },
                },
            })

            local colorscheme_file = vim.fn.stdpath("data") .. "/colorscheme.txt"

            local f = io.open(colorscheme_file, "r")
            if f then
                local saved = f:read("*l")
                f:close()
                if saved and saved ~= "" then
                    local ok = pcall(vim.cmd.colorscheme, saved)
                    if not ok then
                        vim.cmd.colorscheme("tokyonight")
                    end
                else
                    vim.cmd.colorscheme("tokyonight")
                end
            else
                vim.cmd.colorscheme("tokyonight")
            end

            vim.api.nvim_create_autocmd("ColorScheme", {
                callback = function()
                    local file = io.open(colorscheme_file, "w")
                    if file then
                        file:write(vim.g.colors_name)
                        file:close()
                    end
                end,
            })
        end,
    },
}
