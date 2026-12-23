return {
  {
    "neovim/nvim-lspconfig",
    init = function()
      vim.lsp.enable("cue")
      vim.lsp.enable("buf_ls")
    end,
    opts = {
      diagnostics = {
        virtual_text = false,
      },
      inlay_hints = { enabled = false },
      codelens = {
        enabled = false,
      },
      servers = {
        ["*"] = {
          keys = {
            { "<c-k>", false, mode = "i" },
          },
        },
        zls = {
          settings = {
            zls = {
              enable_build_on_save = true,
            },
          },
        },
        gopls = {
          settings = {
            gopls = {
              analyses = {
                embedlit = false,
              },
            },
          },
        },
        cue = {},
        buf_ls = {},
        -- Auto-enabled by mason-lspconfig for every yaml buffer; it doesn't
        -- know our custom tags (!lock, !local, ...) and floods diagnostics.
        azure_pipelines_ls = { enabled = false },
        yamlls = {
          settings = {
            yaml = {
              customTags = {
                "!lock scalar",
                "!lock sequence",
                "!lock mapping",
                "!local scalar",
                "!local sequence",
                "!local mapping",
                "!org-local scalar",
                "!org-local sequence",
                "!org-local mapping",
                "!org-local+lock scalar",
                "!org-local+lock sequence",
                "!org-local+lock mapping",
              },
            },
          },
        },
        -- TypeScript: `tsc` / `vtsls` are enabled in lua/plugins/typescript.lua,
        -- which picks exactly one per project (toggle with <leader>ct or :TsServer).
      },
    },
  },
}
