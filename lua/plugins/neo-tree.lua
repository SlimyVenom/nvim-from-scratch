return {
    "nvim-neo-tree/neo-tree.nvim",
    lazy = false,
    branch = "v3.x",
    dependencies = {
        "nvim-lua/plenary.nvim",
        "nvim-tree/nvim-web-devicons",
        "MunifTanjim/nui.nvim",
    },
    keys = {
        { "<leader>w", ":Neotree toggle float<CR>", desc = "Float File Explorer" },
        { "<leader>e", ":Neotree toggle position=left<CR>", desc = "Left File Explorer" },
    },

    config = function()
        vim.api.nvim_create_autocmd("FileType", {
            pattern = "neo-tree",
            callback = function()
                vim.opt_local.sidescrolloff = 0
            end,
        })
        require("neo-tree").setup({
            close_if_last_window = true,
            popup_border_style = "rounded",
            enable_git_status = true,
            enable_diagnostics = true,
            open_files_do_not_replace_types = { "terminal", "trouble", "qf" },
            sort_case_insensitive = true,

            default_component_configs = {
                indent = {
                    indent_size = 2,
                    padding = 1,
                },

                icon = {
                    folder_closed = "",
                    folder_open = "",
                    folder_empty = "󰜌",
                },

                modified = {
                    symbol = "[+]",
                    highlight = "NeoTreeModified",
                },

                name = {
                    trailing_slash = false,
                    use_git_status_colors = true,
                    highlight = "NeoTreeFileName",
                },

                git_status = {
                    symbols = {
                        added = "",
                        modified = "",
                        deleted = "✖",
                        renamed = "󰁕",

                        untracked = "",
                        ignored   = "◌",
                        unstaged  = "●",
                        staged    = "✓",
                        conflict = "",
                    },
                },
            },

            window = {
                position = "left",
                width = 30,
                mapping_options = { noremap = true, nowait = true },
                mappings = {

                    ["<2-LeftMouse>"] = "open",
                    ["<cr>"] = "open",
                    ["<esc>"] = "cancel",
                    ["P"] = { "toggle_preview", config = { use_float = true } },
                    ["t"] = "open_tabnew",
                    ["C"] = "close_node",
                    ["z"] = "close_all_nodes",
                    ["Z"] = "expand_all_nodes",
                    ["a"] = { "add", config = { show_path = "relative" } },
                    ["A"] = "add_directory",
                    ["d"] = "delete",
                    ["r"] = "rename",
                    ["y"] = "copy_to_clipboard",
                    ["x"] = "cut_to_clipboard",
                    ["p"] = "paste_from_clipboard",
                    ["c"] = "copy",
                    ["m"] = "move",
                    ["q"] = "close_window",
                    ["R"] = "refresh",
                    ["?"] = "show_help",
                    ["<"] = "prev_source",
                    [">"] = "next_source",
                    ["i"] = "show_file_details",
                },
            },

            filesystem = {
                components = {
                    name = function(config, node, state)
                        local components = require("neo-tree.sources.filesystem.components")
                        local result = components.name(config, node, state)

                        if node:get_depth() == 1 and node.type ~= "message" then
                            result.text = vim.fn.fnamemodify(node.path, ":t")
                        end

                        return result
                    end,
                },

                filtered_items = {
                    visible = false,
                    hide_dotfiles = true,
                    hide_gitignored = false,
                    hide_hidden = false,
                    hide_by_name = {
                        ".DS_Store",
                        "thumbs.db",
                        "node_modules",
                        "__pycache__",
                        ".virtual_documents",
                        ".git",
                        ".python-version",
                        ".venv",
                    },
                    hide_by_pattern = {},
                    always_show = {},
                    never_show = {},
                    never_show_by_pattern = {},
                },
                follow_current_file = { enabled = false, leave_dirs_open = false },
                group_empty_dirs = false,
                hijack_netrw_behavior = "open_default",
                use_libuv_file_watcher = true,
                window = {
                    mappings = {
                        ["<bs>"] = "navigate_up",
                        ["."] = "set_root",
                        ["H"] = "toggle_hidden",
                        ["/"] = "fuzzy_finder",
                        ["D"] = "fuzzy_finder_directory",
                        ["#"] = "fuzzy_sorter",
                    },
                    fuzzy_finder_mappings = {
                        ["<down>"] = "move_cursor_down",
                        ["<up>"] = "move_cursor_up",
                    },
                },
            },
            buffers = {
                follow_current_file = { enabled = true, leave_dirs_open = true },
                group_empty_dirs = false,
                show_unloaded = true,
                window = {
                    mappings = {
                        ["bd"] = "buffer_delete",
                        ["<bs>"] = "navigate_up",
                        ["."] = "set_root",
                        ["o"] = { "show_help", nowait = false, config = { title = "Order by", prefix_key = "o" } },
                    },
                },
            },
        })
    end,
}
