return {
  "nvim-mini/mini.pairs",
  opts = {
    modes = { insert = true, command = false, terminal = false },
  },
  config = function(_, opts)
    LazyVim.mini.pairs(opts)

    -- Disable pairing while recording or executing a macro, so that replays type exactly what was recorded.
    for _, name in ipairs({ "open", "close", "closeopen", "bs", "cr" }) do
      local fn = MiniPairs[name]
      MiniPairs[name] = function(...)
        if vim.fn.reg_recording() == "" and vim.fn.reg_executing() == "" then
          return fn(...)
        end
        local prev = vim.g.minipairs_disable
        vim.g.minipairs_disable = true
        local ok, res = pcall(fn, ...)
        vim.g.minipairs_disable = prev
        if not ok then
          error(res)
        end
        return res
      end
    end
  end,
}
