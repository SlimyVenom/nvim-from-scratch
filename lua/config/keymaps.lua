-- ============================================================
-- KEYMAPS.LUA: NEOVIM KEY MAPPINGS
-- ============================================================

-- ============================================================
-- 1. LEADER KEYS
-- ============================================================

vim.g.mapleader = " "
vim.g.maplocalleader = " "

-- ============================================================
-- 2. DEFAULT KEYMAP CONFIGURATION
-- ============================================================

-- Reusable mapping options
local opts = { noremap = true, silent = true }

-- Disable Space's default behavior in Normal and Visual modes
vim.keymap.set({ "n", "v" }, "<Space>", "<Nop>", { silent = true })

-- ============================================================
-- 3. NAVIGATION
-- ============================================================

-- Navigate wrapped lines
vim.keymap.set("n", "k", "v:count == 0 ? 'gk' : 'k'", { expr = true, silent = true })
vim.keymap.set("n", "j", "v:count == 0 ? 'gj' : 'j'", { expr = true, silent = true })

-- Center cursor when scrolling
vim.keymap.set("n", "<C-d>", "<C-d>zz", opts)
vim.keymap.set("n", "<C-u>", "<C-u>zz", opts)

-- Center search results
vim.keymap.set("n", "n", "nzzzv")
vim.keymap.set("n", "N", "Nzzzv")

-- ============================================================
-- 4. SEARCH AND HIGHLIGHTING
-- ============================================================

-- Clear search highlights
vim.keymap.set("n", "<Esc>", ":noh<CR>", opts)

-- ============================================================
-- 5. FILE OPERATIONS
-- ============================================================

-- Save without triggering autocommands
vim.keymap.set("n", "<leader>sn", "<cmd>noautocmd w <CR>", opts)
vim.keymap.set("n", "<leader>d", 'gg"_dG', opts) -- Delete entire file without copying
vim.keymap.set("n", "<leader>y", ":%y+<CR>", opts) -- Yank entire file to system clipboard

-- ============================================================
-- 6. TEXT EDITING
-- ============================================================

-- Delete character without affecting registers
vim.keymap.set("n", "x", '"_x', opts)

-- Maintain selection after indentation
vim.keymap.set("v", "<", "<gv", opts)
vim.keymap.set("v", ">", ">gv", opts)

-- Move selected text
vim.keymap.set("v", "<A-j>", ":m .+1<CR>==", opts)
vim.keymap.set("v", "<A-k>", ":m .-2<CR>==", opts)

-- Paste without replacing the previous yank
vim.keymap.set("v", "p", '"_dP', opts)

-- Replace matching words
vim.keymap.set("n", "<leader>c", "*``cgn", opts)

-- ============================================================
-- 7. DISPLAY
-- ============================================================

-- Toggle line wrapping
vim.keymap.set("n", "<leader>lw", "<cmd>set wrap!<CR>", opts)

-- ============================================================
-- 8. DIAGNOSTICS
-- ============================================================

-- Toggle diagnostics
local diagnostics_active = true

vim.keymap.set("n", "<leader>ud", function()
	diagnostics_active = not diagnostics_active

	if diagnostics_active then
		vim.diagnostic.enable(true)
	else
		vim.diagnostic.enable(false)
	end
end, { desc = "Toggle diagnostics" })

-- Navigate diagnostics
vim.keymap.set("n", "<leader>n", function()
	vim.diagnostic.jump({ count = 1, float = true })
end, { desc = "Go to next diagnostic message" })

vim.keymap.set("n", "<leader>N", function()
	vim.diagnostic.jump({ count = -1, float = true })
end, { desc = "Go to previous diagnostic message" })

-- Accept code action
vim.keymap.set("n", "<leader>ca", vim.lsp.buf.code_action, {
    desc = "Code Action",
})

-- ============================================================
-- 9. COMMENTING
-- ============================================================

-- Toggle comments (built-in gc/gcc operator)
vim.keymap.set("n", "<C-/>", "gcc", { remap = true, silent = true })
vim.keymap.set("v", "<C-/>", "gc", { remap = true, silent = true })

-- ============================================================
-- 10. BUFFER
-- ============================================================

-- Resize windows
vim.keymap.set("n", "<C-Left>", "<cmd>vertical resize -2<CR>", opts)
vim.keymap.set("n", "<C-Right>", "<cmd>vertical resize +2<CR>", opts)
vim.keymap.set("n", "<C-Up>", "<cmd>resize +2<CR>", opts)
vim.keymap.set("n", "<C-Down>", "<cmd>resize -2<CR>", opts)

-- Window navigation
vim.keymap.set("n", "<C-h>", "<C-w>h", opts)
vim.keymap.set("n", "<C-l>", "<C-w>l", opts)
vim.keymap.set("n", "<C-j>", "<C-w>j", opts)
vim.keymap.set("n", "<C-k>", "<C-w>k", opts)
