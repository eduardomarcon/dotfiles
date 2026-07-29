return {
    "mg979/vim-visual-multi",
    branch = "master",
    init = function()
        vim.g.VM_leader = "\\"
        vim.cmd([[
            if !exists('g:VM_maps')
                let g:VM_maps = {}
            endif
            let g:VM_maps['Yank'] = "+\"+y"
        ]])
    end,
}
