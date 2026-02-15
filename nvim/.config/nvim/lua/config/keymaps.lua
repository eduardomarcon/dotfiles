local keymap = vim.keymap.set
local opts = { noremap = true, silent = true }

vim.g.mapleader = " "
vim.g.maplocalleader = " "

-- general
keymap("i", "kj", "<Esc>")
keymap("i", ";s", "<Esc>:w<CR>", { desc = "save file" })
keymap({ "n", "i" }, ";q", "<Esc>:wq<CR>", { desc = "save file and quit" })
keymap("n", ";a", "<Esc>:qall<CR>", { desc = "quit all" })

keymap("n", "<C-c>", ":nohl<CR>", { desc = "Clear search hl", silent = true })

keymap("n", "<leader><leader>", function()
    vim.cmd("so")
end)

keymap("v", "J", ":m '>+1<CR>gv=gv", { desc = "moves lines down in visual selection" })
keymap("v", "K", ":m '<-2<CR>gv=gv", { desc = "moves lines up in visual selection" })

keymap("n", "J", "mzJ`z")
keymap("n", "<C-d>", "<C-d>zz", { desc = "move down in buffer with cursor centered" })
keymap("n", "<C-u>", "<C-u>zz", { desc = "move up in buffer with cursor centered" })
keymap("n", "n", "nzzzv")
keymap("n", "N", "Nzzzv")

keymap("v", "<", "<gv", opts)
keymap("v", ">", ">gv", opts)

-- the how it be paste
keymap("x", "<leader>p", [["_dP]])

-- remember yanked
keymap("v", "p", '"_dp', opts)

-- Copies or Yank to system clipboard
keymap("n", "<leader>Y", [["+Y]], opts)

-- leader d delete wont remember as yanked/clipboard when delete pasting
keymap({ "n", "v" }, "<leader>d", [["_d]])

-- movements
keymap("i", "<C-b>", "<ESC>^i", { desc = "move beginning of line" })
keymap("i", "<C-e>", "<End>", { desc = "move end of line" })
keymap("i", "<C-h>", "<Left>", { desc = "move left" })
keymap("i", "<C-l>", "<Right>", { desc = "move right" })
keymap("i", "<C-j>", "<Down>", { desc = "move down" })
keymap("i", "<C-k>", "<Up>", { desc = "move up" })

-- format without prettier using the built in
keymap("n", "<leader>f", vim.lsp.buf.format)

-- Unmaps Q in normal mode
keymap("n", "Q", "<nop>")

--Stars new tmux session from in here
keymap("n", "<C-f>", "<cmd>silent !tmux neww tmux-sessionizer<CR>")

-- prevent x delete from registering when next paste
keymap("n", "x", '"_x', opts)

-- Replace the word cursor is on globally
keymap("n", "<leader>s", [[:%s/\<<C-r><C-w>\>/<C-r><C-w>/gI<Left><Left><Left>]],
    { desc = "Replace word cursor is on globally" })

-- Replace the selection on globally
keymap("v", "<leader>s", '"hy:%s/<C-r>h//gc<left><left><left>',
    { desc = "Replace selection globally" })

-- Executes shell command from in here making file executable
keymap("n", "<leader>x", "<cmd>!chmod +x %<CR>", { silent = true, desc = "makes file executable" })

-- Hightlight yanking
vim.api.nvim_create_autocmd("TextYankPost", {
    desc = "Highlight when yanking (copying) text",
    group = vim.api.nvim_create_augroup("kickstart-highlight-yank", { clear = true }),
    callback = function()
        vim.hl.on_yank()
    end,
})

-- tab stuff
keymap("n", "<leader>to", "<cmd>tabnew<CR>")   --open new tab
keymap("n", "<leader>tx", "<cmd>tabclose<CR>") --close current tab
keymap("n", "<leader>tn", "<cmd>tabn<CR>")     --go to next
keymap("n", "<leader>tp", "<cmd>tabp<CR>")     --go to pre
keymap("n", "<leader>tf", "<cmd>tabnew %<CR>") --open current tab in new tab

--split management
keymap("n", "<leader>sv", "<C-w>v", { desc = "Split window vertically" })
-- split window vertically
keymap("n", "<leader>sh", "<C-w>s", { desc = "Split window horizontally" })
-- split window horizontally
keymap("n", "<leader>se", "<C-w>=", { desc = "Make splits equal size" }) -- make split windows equal width & height
-- close current split window
keymap("n", "<leader>sx", "<cmd>close<CR>", { desc = "Close current split" })

-- Copy filepath to the clipboard
keymap("n", "<leader>fp", function()
    local filePath = vim.fn.expand("%:~") -- Gets the file path relative to the home directory
    vim.fn.setreg("+", filePath)          -- Copy the file path to the clipboard register
    print("File path copied to clipboard: " .. filePath)
end, { desc = "Copy file path to clipboard" })

-- Toggle LSP diagnostics visibility
local isLspDiagnosticsVisible = true
keymap("n", "<leader>lx", function()
    isLspDiagnosticsVisible = not isLspDiagnosticsVisible
    vim.diagnostic.config({
        virtual_text = isLspDiagnosticsVisible,
        underline = isLspDiagnosticsVisible
    })
end, { desc = "Toggle LSP diagnostics" })

-- Themes
local themes = {
    "tokyonight",
    "dracula",
    "gruvbox",
    "nord",
    "catppuccin",
    "everforest",
    "kanagawa",
    "onedark",
    "nightfox",
    "moonlight",
    "solarized",
    "oceanic-next",
    "material",
}

local function change_theme(theme_name)
    local ok, _ = pcall(vim.cmd, "colorscheme " .. theme_name)
    if ok then
        vim.notify("Theme: " .. theme_name, vim.log.levels.INFO)
    else
        vim.notify("Theme not found: " .. theme_name, vim.log.levels.ERROR)
    end
end

vim.api.nvim_create_user_command("ThemeList", function()
    print("Themes available:")
    for i, theme in ipairs(themes) do
        print(i .. ". " .. theme)
    end
end, {})

vim.api.nvim_create_user_command("Theme", function(opts)
    if opts.args == "" then
        print("Usage: :Theme <theme_name>")
        print("Themes: " .. table.concat(themes, ", "))
        return
    end
    change_theme(opts.args)
end, {
    nargs = 1,
    complete = function()
        return themes
    end
})

vim.keymap.set("n", "<leader>th", ":Theme ", { noremap = true, desc = "Change theme" })
vim.keymap.set("n", "<leader>t1", function() change_theme("tokyonight") end, { noremap = true, desc = "Tokyonight" })
vim.keymap.set("n", "<leader>t2", function() change_theme("dracula") end, { noremap = true, desc = "Dracula" })
vim.keymap.set("n", "<leader>t3", function() change_theme("gruvbox") end, { noremap = true, desc = "Gruvbox" })
vim.keymap.set("n", "<leader>t4", function() change_theme("nord") end, { noremap = true, desc = "Nord" })
vim.keymap.set("n", "<leader>t5", function() change_theme("catppuccin") end, { noremap = true, desc = "Catppuccin" })
vim.keymap.set("n", "<leader>t6", function() change_theme("everforest") end, { noremap = true, desc = "Everforest" })
vim.keymap.set("n", "<leader>t7", function() change_theme("kanagawa") end, { noremap = true, desc = "Kanagawa" })
vim.keymap.set("n", "<leader>t8", function() change_theme("onedark") end, { noremap = true, desc = "OneDark" })
vim.keymap.set("n", "<leader>t9", function() change_theme("nightfox") end, { noremap = true, desc = "Nightfox" })
vim.keymap.set("n", "<leader>t0", function() change_theme("moonlight") end, { noremap = true, desc = "Moonlight" })
