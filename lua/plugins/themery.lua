return {
    "zaldih/themery.nvim",
    lazy = false,

    config = function()
        require("themery").setup({
            themes = {
                -- ============================================================
                -- 1. BIG NAMES
                -- ============================================================

                "tokyonight-night",
                "tokyonight-storm",
                "tokyonight-moon",
                "kanagawa-wave",
                "kanagawa-dragon",
                "rose-pine",
                "rose-pine-moon",
                "nord",
                "gruvbox-material",
                "carbonfox",

                -- ============================================================
                -- 2. CLASSIC & POPULAR
                -- ============================================================

                "dracula",
                "onedark",
                "everforest",
                "sonokai",
                "gruvbox",

                -- ============================================================
                -- 3. MODERN & VIBRANT
                -- ============================================================

                "cyberdream",
                "oxocarbon",
                "github_dark",
                "material",
                "vscode",

                -- ============================================================
                -- 4. MINIMAL & AESTHETIC
                -- ============================================================

                "ayu-dark",
                "melange",
                "moonfly",
                "nightfly",
                "bamboo",
                "vague",
                "everblush",

                -- ============================================================
                -- 5. MORE INTERESTING PICKS
                -- ============================================================

                "fluoromachine",
                "night-owl",
                "edge",
                "tender",

                -- ============================================================
                -- 6. CATPPUCCIN VARIANTS
                -- ============================================================

                {
                    name = "Catppuccin Mocha",
                    colorscheme = "catppuccin",
                    before = [[
                        require("catppuccin").setup({
                            flavour = "mocha",
                        })
                    ]],
                },
                {
                    name = "Catppuccin Macchiato",
                    colorscheme = "catppuccin",
                    before = [[
                        require("catppuccin").setup({
                            flavour = "macchiato",
                        })
                    ]],
                },
                {
                    name = "Catppuccin Frappé",
                    colorscheme = "catppuccin",
                    before = [[
                        require("catppuccin").setup({
                            flavour = "frappe",
                        })
                    ]],
                },
                {
                    name = "Catppuccin Latte",
                    colorscheme = "catppuccin",
                    before = [[
                        require("catppuccin").setup({
                            flavour = "latte",
                        })
                    ]],
                },
            },

            livePreview = true,
        })
    end,
}
