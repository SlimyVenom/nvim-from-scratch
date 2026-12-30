return {
    "neovim/nvim-lspconfig",

    dependencies = {
        "saghen/blink.cmp",
    },

    config = function()
        -- ========================================================
        -- CAPABILITIES
        -- ========================================================

        local capabilities = require("blink.cmp").get_lsp_capabilities()

        -- ========================================================
        -- CLANGD
        -- ========================================================

        vim.lsp.config("clangd", {
            capabilities = capabilities,

            cmd = {
                "clangd",     
                "--header-insertion=never",
            },

            filetypes = {
                "c",
                "cpp",
                "objc",
                "objcpp",
            },
        })

        -- ========================================================
        -- ENABLE
        -- ========================================================

        vim.lsp.enable("clangd")
    end,
}

