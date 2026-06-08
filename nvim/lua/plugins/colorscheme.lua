return{
    {
    dir = "~/.config/nvim",
    name = "mytheme",
    lazy = false,
    priority = 1000,
    config = function()
        vim.cmd("colorscheme mytheme")
    end
}
}

