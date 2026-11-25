-- Attach to an already-running headless delve. Neither nvim-dap nor dap-go starts dlv.
--
-- Start delve yourself, e.g.:
--   dlv debug --headless --accept-multiclient -l 127.0.0.1:2345 ./cmd/foo
--   dlv exec  --headless --accept-multiclient -l 127.0.0.1:2345 ./bin/foo
--   dlv attach --headless --accept-multiclient -l 127.0.0.1:2345 <pid>
--
-- Then <leader>dc → "Attach to headless dlv".
-- Program output stays in the dlv terminal (outputMode only applies to launch).
-- Use dap.disconnect() to detach and leave the program running; dap.terminate() stops it.
return {
  "leoluz/nvim-dap-go",
  config = function(_, opts)
    require("dap-go").setup(opts)
    local dap = require("dap")

    -- Connect-only adapter: no `executable`, so nothing is spawned.
    dap.adapters.delve_headless = function(callback, config)
      callback({ type = "server", host = config.host or "127.0.0.1", port = config.port })
    end

    -- Launch any main package in the repo, picked from the git root.
    -- Prompts live in enrich_config (not config fields) so the package is asked before the args:
    -- nvim-dap evaluates function-valued config fields in pairs() order, which is unordered.
    dap.adapters.go_pkg = function(callback, config)
      dap.adapters.go(function(adapter)
        callback(vim.tbl_extend("force", adapter, {
          enrich_config = function(cfg, on_config)
            local root = vim.fs.root(0, ".git") or vim.fn.getcwd()
            local out = vim
              .system({ "go", "list", "-f", '{{if eq .Name "main"}}{{.Dir}}{{end}}', "./..." }, { cwd = root })
              :wait()
            vim.ui.select(vim.iter((out.stdout or ""):gmatch("[^\n]+")):totable(), {
              prompt = "Go main package",
              format_item = function(dir)
                return "." .. dir:sub(#root + 1)
              end,
            }, function(dir)
              if not dir then
                return
              end
              local args = require("dap.utils").splitstr(vim.fn.input("args: "))
              on_config(vim.tbl_extend("force", cfg, { program = dir, args = args, cwd = root }))
            end)
          end,
        }))
      end, config)
    end

    table.insert(dap.configurations.go, {
      type = "go_pkg",
      name = "Debug package (from git root)",
      request = "launch",
    })

    -- Added here (not via dap-go's dap_configurations, which only accepts type = "go").
    table.insert(dap.configurations.go, {
      type = "delve_headless",
      name = "Attach to headless dlv",
      request = "attach",
      mode = "remote", -- attach to the process the headless dlv already controls
      port = function()
        return tonumber(vim.fn.input("dlv port: ", "2345")) or require("dap").ABORT
      end,
    })
  end,
}
