-- Keep editing "native" while recording or executing a macro, so that replays type exactly what was recorded.
-- See also lua/plugins/pairs.lua for the mini.pairs equivalent.

local function in_macro()
  return vim.fn.reg_recording() ~= "" or vim.fn.reg_executing() ~= ""
end

return {
  {
    -- Treesitter indentexpr computes indent for new lines (`o`, `O`, <CR>) and reindents the current line
    -- as you type indentkeys (`}`, `)`, `end`, ...). During a macro, return -1 to fall back to plain autoindent.
    -- Explicit `=` reindents still work since they run in operator-pending mode.
    "nvim-treesitter/nvim-treesitter",
    opts = function()
      local indentexpr = LazyVim.treesitter.indentexpr
      LazyVim.treesitter.indentexpr = function()
        if in_macro() and vim.fn.mode(1):sub(1, 2) ~= "no" then
          return -1
        end
        return indentexpr()
      end
    end,
  },
  {
    -- Completion menus, auto-brackets and signature help make replays depend on async completion state.
    "saghen/blink.cmp",
    opts = {
      enabled = function()
        return not in_macro()
      end,
    },
  },
}
