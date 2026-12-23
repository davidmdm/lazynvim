-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
-- Add any additional keymaps here
--
--

vim.keymap.set("n", "<leader>fw", "<cmd> Telescope live_grep <CR>", { desc = "live grep" })
vim.keymap.set(
  "n",
  "<leader>cw",
  "<cmd>lua Snacks.picker.diagnostics({severity = 'error'}) <CR>",
  { desc = "workspace error diagnostics" }
)

vim.keymap.set("n", "<leader>cW", "<cmd>lua Snacks.picker.diagnostics() <CR>", { desc = "workspace all diagnostics" })
vim.keymap.set("n", "<leader>gB", "<cmd>lua Snacks.picker.git_branches() <CR>", { desc = "git branches" })

vim.keymap.set("i", "<C-h>", "<Left>", { desc = "Move left" })
vim.keymap.set("i", "<C-j>", "<Down>", { desc = "Move down" })
vim.keymap.set("i", "<C-k>", "<Up>", { desc = "Move up" })
vim.keymap.set("i", "<C-l>", "<Right>", { desc = "Move right" })

vim.keymap.set("n", "<Left>", "<NOP>", { desc = "no-op" })
vim.keymap.set("n", "<Down>", "<NOP>", { desc = "no-op" })
vim.keymap.set("n", "<Up>", "<NOP>", { desc = "no-op" })
vim.keymap.set("n", "<Right>", "<NOP>", { desc = "no-op" })

vim.keymap.set("t", "<C-x>", [[<C-\><C-n>]])

vim.keymap.set("n", "<leader>m", require("treesj").toggle)
vim.keymap.set("n", "<leader>M", function()
  require("treesj").toggle({ split = { recursive = true } })
end)

vim.keymap.set(
  "n",
  "<leader>gt",
  "<cmd> Gitsigns toggle_current_line_blame <CR>",
  { desc = "toggle current line blame" }
)

local function yank_path(modifier)
  return function()
    local path = vim.fn.expand("%" .. modifier)
    if path == "" then
      vim.notify("buffer has no file path", vim.log.levels.WARN)
      return
    end
    vim.fn.setreg("+", path)
    vim.notify(path, vim.log.levels.INFO, { title = "copied" })
  end
end

vim.keymap.set("n", "<leader>fy", yank_path(":."), { desc = "yank relative file path" })
vim.keymap.set("n", "<leader>fY", yank_path(":p"), { desc = "yank absolute file path" })

-- -- Extend LazyVim's <Esc> (clear hlsearch + stop snippet) to also clear multicursors
-- vim.keymap.set({ "i", "n", "s" }, "<Esc>", function()
--   vim.cmd("noh")
--   LazyVim.cmp.actions.snippet_stop()
--   if vim.fn.mode() == "n" then
--     local ns = vim.api.nvim_create_namespace("nvim.multicursor")
--     vim.api.nvim_buf_clear_namespace(0, ns, 0, -1)
--   end
--   return "<Esc>"
-- end, { expr = true, desc = "Escape and clear hlsearch/multicursors" })
