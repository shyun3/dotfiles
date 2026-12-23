return {
  on_attach = function(client)
    -- Using stylua for formatting
    client.server_capabilities.documentFormattingProvider = false
    client.server_capabilities.documentRangeFormattingProvider = false
  end,

  settings = {
    Lua = {
      completion = { callSnippet = "Replace" },
      semantic = { annotation = false },
    },
  },
}
