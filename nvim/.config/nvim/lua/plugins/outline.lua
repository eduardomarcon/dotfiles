return {
    {
        "hedyhli/outline.nvim",
        config = function()
            vim.keymap.set("n", "<leader>o", "<cmd>Outline<CR>")
            require("outline").setup({
                outline_window = {
                    position = "left",
                    width = 25,
                    -- auto_focus = false,
                },
                symbols = {
                    icons = {
                        Package = { icon = "󰏗", hl = "@namespace" },
                        Struct = { icon = "󰙅", hl = "@type" },
                        Interface = { icon = "󰜰", hl = "@type" },
                        Function = { icon = "󰊕", hl = "@function" },
                        Constant = { icon = "󰏿", hl = "@constant" },
                        Variable = { icon = "󰀫", hl = "@variable" },
                    },
                },
            })
        end
    }
}
