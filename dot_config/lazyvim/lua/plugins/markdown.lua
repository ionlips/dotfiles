local function buffer_dir(_, ctx)
    return ctx.dirname
end

return {
    {
        "mason-org/mason.nvim",
        opts = function(_, opts)
            opts.ensure_installed = vim.tbl_filter(function(name)
                return name ~= "markdownlint-cli2" and name ~= "markdown-toc"
            end, opts.ensure_installed or {})
        end,
    },
    {
        "mfussenegger/nvim-lint",
        opts = {
            linters_by_ft = { markdown = { "rumdl" } },
        },
    },
    {
        "stevearc/conform.nvim",
        opts = {
            formatters_by_ft = {
                markdown = { "rumdl" },
                ["markdown.mdx"] = { "rumdl" },
            },
            formatters = {
                rumdl = {
                    command = "rumdl",
                    args = {
                        "fmt",
                        "--silent",
                        "--stdin-filename",
                        "$FILENAME",
                        "-",
                    },
                    stdin = true,
                    cwd = buffer_dir,
                },
            },
        },
    },
}
