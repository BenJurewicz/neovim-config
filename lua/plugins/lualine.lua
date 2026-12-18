return {
    "nvim-lualine/lualine.nvim",
    opts = function(_, opts)
        opts.sections.lualine_y[2][1] = "%l:%v"
    end,
}
