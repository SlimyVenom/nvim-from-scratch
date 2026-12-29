-- ============================================================
-- LAZY.NVIM: PLUGIN MANAGER CONFIGURATION
-- ============================================================

-- ============================================================
-- 1. BOOTSTRAP LAZY.NVIM
-- Check whether Lazy is installed; clone it if necessary.
-- ============================================================

-- Determine where Lazy should be installed.
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"

-- Check whether the installation directory already exists.
-- vim.uv is the current API; vim.loop is the compatibility fallback.
if not (vim.uv or vim.loop).fs_stat(lazypath) then
    local lazyrepo = "https://github.com/folke/lazy.nvim.git"

    -- Clone the stable version of Lazy.nvim.
    local out = vim.fn.system({
        "git",
        "clone",
        "--filter=blob:none",
        "--branch=stable",
        lazyrepo,
        lazypath,
    })

    -- Stop Neovim if the installation fails.
    if vim.v.shell_error ~= 0 then
        vim.api.nvim_echo({
            { "Failed to clone lazy.nvim:\n", "ErrorMsg" },
            { out, "WarningMsg" },
            { "\nPress any key to exit..." },
        }, true, {})

        vim.fn.getchar()
        os.exit(1)
    end
end

-- Add Lazy to Neovim's runtime path so it can be loaded with require().
vim.opt.rtp:prepend(lazypath)

-- ============================================================
-- 2. INITIALISE LAZY.NVIM
-- Configure the plugin manager and load plugin specifications.
-- ============================================================

require("lazy").setup({

    -- Discover plugin specifications inside lua/plugins/.
    spec = {
        { import = "plugins" },
    },

    -- Use a built-in colorscheme as a fallback during installation.
    install = {
        colorscheme = { "habamax" },
    },

    -- Periodically check for available plugin updates.
    checker = {
        enabled = true,
    },
})
