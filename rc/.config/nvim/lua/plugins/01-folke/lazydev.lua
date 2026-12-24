return {
  {
    LazyDep("blink.cmp"),
    optional = true,

    opts = {
      completion = {
        menu = {
          draw = {
            components = {
              source_name = {
                _my_text = { LazyDev = "[LD]" },
              },
            },
          },
        },
      },

      sources = {
        per_filetype = {
          lua = { inherit_defaults = true, "lazydev" },
        },

        providers = {
          lazydev = {
            name = "LazyDev",
            module = "lazydev.integrations.blink",
            score_offset = 100,
          },
        },
      },
    },
  },

  {
    "folke/lazydev.nvim",
    ft = "lua",

    opts = {
      library = {
        -- Load nvim-lspconfig's generated types for `lspconfig.settings.*` annotations.
        {
          path = "nvim-lspconfig/lua/lspconfig/types/lsp",
          words = { "lspconfig%.settings%." },
        },
      },
    },
  },
}
