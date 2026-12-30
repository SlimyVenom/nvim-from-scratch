-- ============================================================
-- OPTIONS.LUA: NEOVIM EDITOR CONFIGURATION
-- ============================================================

-- ============================================================
-- 1. LINE NUMBERS AND CURSOR
-- Configure line numbers and cursor appearance.
-- ============================================================

vim.wo.number = true
vim.wo.relativenumber = true
vim.o.numberwidth = 4
-- vim.wo.statuscolumn = "%s%=%{v:relnum?v:relnum:v:lnum}  "
vim.o.cursorline = true -- highlight the current line
vim.opt.signcolumn = "yes"

-- ============================================================
-- 2. SCROLLING AND LINE DISPLAY
-- Configure how lines are displayed and how the cursor moves.
-- ============================================================

vim.o.wrap = false -- display lines as one long line
vim.o.linebreak = true -- companion to wrap don't split words
vim.o.scrolloff = 4 -- minimal number of screen lines to keep above and below the cursor
vim.o.sidescrolloff = 8 -- minimal number of screen columns either side of cursor if wrap is `false`
vim.o.whichwrap = "bs<>[]hl" -- which "horizontal" keys are allowed to travel to prev/next line

-- ============================================================
-- 3. INDENTATION
-- Configure automatic indentation and tab behavior.
-- ============================================================

vim.o.breakindent = true -- Enable break indent
vim.o.shiftwidth = 4 -- the number of spaces inserted for each indentation
vim.o.tabstop = 4 -- insert n spaces for a tab
vim.o.softtabstop = 4 -- Number of spaces that a tab counts for while performing editing operations
vim.o.expandtab = true -- convert tabs to spaces
vim.o.smartindent = true -- make indenting smarter again
vim.o.autoindent = true -- copy indent from current line when starting new one

-- ============================================================
-- 4. SEARCHING
-- Configure search behavior.
-- ============================================================

vim.o.ignorecase = true -- Case-insensitive searching UNLESS \C or capital in search
vim.o.smartcase = true -- smart case

-- ============================================================
-- 5. WINDOW MANAGEMENT
-- Configure split behavior.
-- ============================================================

vim.o.splitbelow = true -- force all horizontal splits to go below current window
vim.o.splitright = true -- force all vertical splits to go to the right of current window

-- ============================================================
-- 6. FILE HANDLING AND PERSISTENCE
-- Configure file encoding, undo history, and temporary files.
-- ============================================================

vim.o.undofile = true -- Save undo history
vim.o.backup = false -- creates a backup file
vim.o.writebackup = false -- if a file is being edited by another program (or was written to file while editing with another program), it is not allowed to be edited
vim.o.swapfile = false -- creates a swapfile
vim.o.fileencoding = "utf-8" -- the encoding written to a file

-- ============================================================
-- 7. COMPLETION AND COMMAND-LINE DISPLAY
-- Configure completion menus and command-line behavior.
-- ============================================================

vim.o.completeopt = "menuone,noselect" -- Set completeopt to have a better completion experience
vim.o.pumheight = 10 -- pop up menu height
vim.opt.shortmess:append("c") -- don't give |ins-completion-menu| messages
vim.o.cmdheight = 1 -- more space in the neovim command line for displaying messages
vim.o.showmode = false -- we don't need to see things like -- INSERT -- anymore

-- ============================================================
-- 8. TABS AND BACKSPACE
-- Configure tabline visibility and backspace behavior.
-- ============================================================

vim.o.showtabline = 1 -- show if there are at least two tabs
vim.o.backspace = "indent,eol,start" -- allow backspace on

-- ============================================================
-- 9. FORMATTING AND SYNTAX
-- Configure comment formatting and keyword recognition.
-- ============================================================

vim.o.conceallevel = 0 -- so that `` is visible in markdown files
vim.opt.iskeyword:append("-") -- hyphenated words recognized by searches
vim.opt.formatoptions:remove("cro") -- don't insert the current comment leader automatically for auto-wrapping comments using 'textwidth', hitting <Enter> in insert mode, or hitting 'o' or 'O' in normal mode.

-- ============================================================
-- 10. UI AND COLORS
-- Configure terminal colors and mouse behavior.
-- ============================================================

vim.o.mouse = "a" -- Enable mouse mode
vim.o.clipboard = "unnamedplus" -- Sync clipboard between OS and Neovim.
vim.opt.termguicolors = true -- set termguicolors to enable highlight groups

-- ============================================================
-- 11. TIMING AND PERFORMANCE
-- Configure update and key-sequence timing.
-- ============================================================

vim.o.updatetime = 250 -- Decrease update time
vim.o.timeoutlen = 300 -- time to wait for a mapped sequence to complete (in milliseconds)

-- ============================================================
-- 12. MISC
-- Other options
-- ============================================================

vim.opt.runtimepath:remove("/usr/share/vim/vimfiles") -- separate vim plugins from neovim in case vim still in use
vim.diagnostic.config({ -- diagnostic
    virtual_text = {
        prefix = "●",
        spacing = 2,
    },
    signs = true,
    underline = true,
    update_in_insert = false,
    severity_sort = true,
})
