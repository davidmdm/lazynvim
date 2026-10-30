return {
  {
    "rachartier/tiny-inline-diagnostic.nvim",
    event = "VeryLazy", -- Or `LspAttach`
    priority = 1000, -- needs to be loaded in first
    config = function()
      require("tiny-inline-diagnostic").setup({
        preset = "ghost",
        options = {
          show_source = {
            enabled = true,
          },
          multilines = {
            enabled = true,
            always_show = true,
            tabstop = 1,
          },
          virt_texts = {
            -- Priority for virtual text display
            priority = 8096,
          },
        },
      })

      -- <leader>uv: swap tiny-inline-diagnostic for native virtual_lines (lsp_lines-style,
      -- built into nvim 0.11+), shown only on the cursor line.
      Snacks.toggle
        .new({
          name = "Diagnostic Virtual Lines",
          get = function()
            return not not vim.diagnostic.config().virtual_lines
          end,
          set = function(state)
            if state then
              require("tiny-inline-diagnostic").disable()
              vim.diagnostic.config({ virtual_lines = { current_line = true } })
            else
              vim.diagnostic.config({ virtual_lines = false })
              require("tiny-inline-diagnostic").enable()
            end
          end,
        })
        :map("<leader>uv")
    end,
  },
}
