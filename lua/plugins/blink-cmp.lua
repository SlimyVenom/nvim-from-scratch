return {
    "saghen/blink.cmp",

    version = "1.*",

    dependencies = {
        "rafamadriz/friendly-snippets",
    },

    opts = {
        -- ========================================================
        -- KEYMAPS
        -- ========================================================

        keymap = {
            preset = "enter",

            ["<C-Space>"] = {
                "show",
                "show_documentation",
                "hide_documentation",
            },

            ["<C-k>"] = {
                "show_signature",
                "hide_signature",
                "fallback",
            },

            ["<C-b>"] = {
                "scroll_documentation_up",
                "fallback",
            },

            ["<C-f>"] = {
                "scroll_documentation_down",
                "fallback",
            },
        },

        -- ========================================================
        -- APPEARANCE
        -- ========================================================

        appearance = {
            nerd_font_variant = "mono",
        },

        -- ========================================================
        -- COMPLETION
        -- ========================================================

        completion = {
            menu = {
                auto_show = true,
            },

            documentation = {
                auto_show = false,

                window = {
                    max_width = 60,
                    max_height = 15,
                    border = "rounded",
                },
            },
        },

        -- ========================================================
        -- SIGNATURE HELP
        -- ========================================================

        signature = {
            enabled = true,

            trigger = {
                enabled = false,
            },

            window = {
                show_documentation = true,
                border = "rounded",
            },
        },

        -- ========================================================
        -- SNIPPETS
        -- ========================================================

        snippets = {
            preset = "default",
        },

        -- ========================================================
        -- SOURCES
        -- ========================================================

        sources = {
            default = {
                "lsp",
                "path",
                "snippets",
                "buffer",
            },

            providers = {
                snippets = {
                    opts = {
                        friendly_snippets = true,

                        search_paths = {
                            vim.fn.stdpath("config") .. "/snippets",
                        },
                    },
                },
            },
        },

        -- ========================================================
        -- FUZZY MATCHING
        -- ========================================================

        fuzzy = {
            implementation = "prefer_rust_with_warning",
        },
    },
}

