-- TypeScript server selection: `tsc` (TS 7 native) by default, `vtsls` for projects
-- that don't support TS 7 yet. Only one of the two is ever enabled, so they never
-- double-attach. Every session starts on `tsc`.
--
--   <leader>ct          toggle tsc <-> vtsls
--   :TsServer [name]    show the active server, or switch to `tsc` / `vtsls`

local servers = { "tsc", "vtsls" }
local active = "tsc"

local function switch(name)
  active = name
  for _, server in ipairs(servers) do
    if server ~= name then
      vim.lsp.enable(server, false) -- also stops its running clients
    end
  end
  vim.lsp.enable(name) -- re-fires FileType on open buffers so they attach
  vim.notify("TypeScript server: " .. name, vim.log.levels.INFO)
end

return {
  {
    "neovim/nvim-lspconfig",
    opts = function(_, opts)
      for _, server in ipairs(servers) do
        -- `enabled = false` also keeps mason-lspconfig from auto-enabling it.
        opts.servers[server] = vim.tbl_extend("force", opts.servers[server] or {}, {
          enabled = server == active,
        })
      end

      vim.api.nvim_create_user_command("TsServer", function(cmd)
        if cmd.args == "" then
          return vim.notify("TypeScript server: " .. active, vim.log.levels.INFO)
        end
        if not vim.tbl_contains(servers, cmd.args) then
          return vim.notify("Unknown TypeScript server: " .. cmd.args, vim.log.levels.ERROR)
        end
        switch(cmd.args)
      end, {
        nargs = "?",
        complete = function()
          return servers
        end,
        desc = "Show or switch the TypeScript language server",
      })

      Snacks.toggle
        .new({
          name = "vtsls (instead of tsc)",
          get = function()
            return active == "vtsls"
          end,
          set = function(state)
            switch(state and "vtsls" or "tsc")
          end,
        })
        :map("<leader>ct")
    end,
  },
}
