-- init.lua

require("config.options")
require("config.keymaps")
require("config.lazy")

-- ============================================================
-- STARTUP LAYOUT
-- ============================================================

local function setup_startup_layout()
    vim.cmd("Neotree show position=left")

    -- Let Neo-tree finish creating its window.
    vim.defer_fn(function()
        local neo_tree_win = nil
        local editor_win = nil

        for _, win in ipairs(vim.api.nvim_list_wins()) do
            local buf = vim.api.nvim_win_get_buf(win)

            if vim.bo[buf].filetype == "neo-tree" then
                neo_tree_win = win
            else
                editor_win = win
            end
        end

        if not editor_win then
            return
        end

        vim.api.nvim_set_current_win(editor_win)

        -- Reuse Alpha if it is already open.
        local editor_buf = vim.api.nvim_win_get_buf(editor_win)

        if vim.bo[editor_buf].filetype ~= "alpha" then
            vim.cmd("Alpha")
        end

        -- Return focus to Neo-tree.
        if neo_tree_win and vim.api.nvim_win_is_valid(neo_tree_win) then
            vim.api.nvim_set_current_win(neo_tree_win)
        end
    end, 10)
end

-- ============================================================
-- STARTUP AUTOCOMMAND
-- ============================================================

vim.api.nvim_create_autocmd("VimEnter", {
    callback = function()
        local no_file = vim.fn.argc() == 0

        local directory = vim.fn.argc() == 1
            and vim.fn.isdirectory(vim.fn.argv(0)) == 1

        if no_file or directory then
            setup_startup_layout()
        end
    end,
})

