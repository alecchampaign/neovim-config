-- ~/.config/nvim/lua/plugins/colorschemes.lua
return {
    {
        "Mofiqul/dracula.nvim",
        lazy = false,
        priority = 1000,
        config = function()
            vim.cmd.colorscheme("dracula")
        end
    }
}
