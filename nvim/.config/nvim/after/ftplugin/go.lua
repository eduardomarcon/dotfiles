-- Disable hard wrap for Go files
vim.opt_local.textwidth = 0
vim.opt_local.formatoptions:remove("t")

-- Go uses tabs, not spaces
vim.opt_local.expandtab = false

-- Snippet: if err != nil { return err }
vim.keymap.set("n", "<leader>ge", function()
    local line = vim.api.nvim_win_get_cursor(0)[1]
    local indent = vim.fn.indent(line)
    local pad = string.rep("\t", math.floor(indent / vim.bo.tabstop) + 1)
    local base_pad = string.rep("\t", math.floor(indent / vim.bo.tabstop))
    vim.api.nvim_buf_set_lines(0, line, line, false, {
        base_pad .. "if err != nil {",
        pad .. "return err",
        base_pad .. "}",
    })
end, { buffer = true, desc = "Insert if err != nil { return err }" })

-- gotests: generate test for function under cursor
vim.keymap.set("n", "<leader>gtf", function()
    local func = vim.fn.expand("<cword>")
    local file = vim.api.nvim_buf_get_name(0)
    vim.fn.system(string.format("gotests -w -only %s %s",
        vim.fn.shellescape(func), vim.fn.shellescape(file)))
    vim.notify("Generated test for " .. func)
end, { buffer = true, desc = "Generate test for function" })

-- gotests: generate tests for all functions in file
vim.keymap.set("n", "<leader>gtF", function()
    local file = vim.api.nvim_buf_get_name(0)
    vim.fn.system(string.format("gotests -w -all %s", vim.fn.shellescape(file)))
    vim.notify("Generated tests for all functions")
end, { buffer = true, desc = "Generate tests for all functions" })

-- gomodifytags: add struct tags
vim.keymap.set("n", "<leader>gta", function()
    local tag = vim.fn.input("Add tag: ")
    if tag == "" then return end
    local cursor = vim.api.nvim_win_get_cursor(0)
    local file = vim.api.nvim_buf_get_name(0)
    local cmd = string.format("gomodifytags -file %s -line %d -add-tags %s -w",
        vim.fn.shellescape(file), cursor[1], vim.fn.shellescape(tag))
    vim.fn.system(cmd)
    vim.cmd("edit!")
end, { buffer = true, desc = "Add struct tag" })

-- gomodifytags: remove struct tags
vim.keymap.set("n", "<leader>gtr", function()
    local tag = vim.fn.input("Remove tag: ")
    if tag == "" then return end
    local cursor = vim.api.nvim_win_get_cursor(0)
    local file = vim.api.nvim_buf_get_name(0)
    local cmd = string.format("gomodifytags -file %s -line %d -remove-tags %s -w",
        vim.fn.shellescape(file), cursor[1], vim.fn.shellescape(tag))
    vim.fn.system(cmd)
    vim.cmd("edit!")
end, { buffer = true, desc = "Remove struct tag" })
