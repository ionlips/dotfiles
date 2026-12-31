return {
    {
        "neovim/nvim-lspconfig",
        opts = { servers = { ruff = { mason = false } } },
    },
    {
        "stevearc/conform.nvim",
        opts = { formatters_by_ft = { python = { "ruff_format" } } },
    },
}
