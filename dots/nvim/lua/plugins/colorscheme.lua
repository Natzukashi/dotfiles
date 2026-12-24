return {
    {
        'folke/tokyonight.nvim',
        config = function()
            require("tokyonight").setup({
                transparent = true,
                styles = {
                    sidebars = "transparent",
                    floats = "transparent",
                },
            })
            vim.cmd.colorscheme ('tokyonight')
        end
    },
    {
        'xiyaowong/transparent.nvim',
        lazy = false,
        config = function()
            require('transparent').setup()
            require('transparent').clear_prefix 'lualine_c'
            require('transparent').clear_prefix 'lualine_x'
        end,
    },
}
