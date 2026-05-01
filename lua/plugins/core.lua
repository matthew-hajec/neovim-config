return {
    -- Notifications
    "rcarriga/nvim-notify",
    -- Directory Tree
    "preservim/nerdtree",
    "lewis6991/gitsigns.nvim",
    -- Dotnet support
    {
        "GustavEikaas/easy-dotnet.nvim",
        dependencies = { "nvim-lua/plenary.nvim", "nvim-telescope/telescope.nvim" },
        opts = {
            lsp = { enabled = true }
        }
    },
    -- Syntax Highlighting
    {
        "nvim-treesitter/nvim-treesitter",
        build = ":TSUpdate",
        opts = {
            ensure_installed = { "html", "css", "javascript", "lua", "c_sharp", "razor" },
            highlight = { enable = true },
            indent = { enable = true },
        },
    },
    -- Auto-pairing and renaming for HTML tags
    {
        "windwp/nvim-ts-autotag",
        dependencies = "nvim-treesitter/nvim-treesitter",
        config = function()
            require("nvim-ts-autotag").setup()
        end,
    }
}
