-- init.lua

require("config.options")
require("config.keymaps")
require("config.lazy")

-- ============================================================
-- STARTUP LAYOUT
-- ============================================================

local function setup_startup_layout()
    vim.cmd("Neotree show position=left")

    local attempts = 0
    local max_attempts = 100

    local function finish_startup()
        attempts = attempts + 1

        local neo_tree_win = nil
        local editor_win = nil

        for _, win in ipairs(vim.api.nvim_list_wins()) do
            local buf = vim.api.nvim_win_get_buf(win)
            local filetype = vim.bo[buf].filetype

            if filetype == "neo-tree" then
                neo_tree_win = win
            elseif vim.api.nvim_win_get_width(win) > 0 then
                editor_win = win
            end
        end

        -- Wait until both windows are available.
        if not neo_tree_win or not editor_win then
            if attempts < max_attempts then
                vim.defer_fn(finish_startup, 10)
            end

            return
        end

        -- Open Alpha in the editor window if necessary.
        vim.api.nvim_set_current_win(editor_win)

        local editor_buf = vim.api.nvim_win_get_buf(editor_win)

        if vim.bo[editor_buf].filetype ~= "alpha" then
            vim.cmd("Alpha")
        end

        -- Set focus after Alpha has finished opening.
        vim.schedule(function()
            if vim.api.nvim_win_is_valid(neo_tree_win) then
                vim.api.nvim_set_current_win(neo_tree_win)
            end
        end)
    end

    vim.defer_fn(finish_startup, 10)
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

