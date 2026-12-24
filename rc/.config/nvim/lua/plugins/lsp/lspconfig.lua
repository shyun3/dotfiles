--- Notifies user of all renames that occurred
---
--- Derived from inc-rename.nvim
---
---@param changes WorkspaceChanges
local function notify_renames(changes)
  local instances = 0
  local files = 0

  for _, edits in pairs(changes) do
    instances = instances + #edits
    files = files + 1
  end

  local message = string.format(
    "Renamed %s instance%s in %s file%s",
    instances,
    instances == 1 and "" or "s",
    files,
    files == 1 and "" or "s"
  )
  vim.notify(message)
end

--- Populates a new quickfix list with the given changes
---
---@param result table WorkspaceEdit
local function pop_quickfix(result)
  local changes = require("my_util.lsp").parse_workspace_edit(result)
  notify_renames(changes)

  local qf_list = {}
  for uri, edits in pairs(changes) do
    local buf_id = vim.uri.to_buf(uri)
    for _, edit in ipairs(edits) do
      local range = edit.range
      local row = range.start.line
      qf_list[#qf_list + 1] = {
        bufnr = buf_id,
        lnum = row + 1,
        col = range.start.character + 1,
        text = vim.api.nvim_buf_get_lines(buf_id, row, row + 1, false)[1],
      }
    end
  end

  if #qf_list == 0 then return end

  require("my_util").sort_qf_list(qf_list)
  vim.fn.setqflist({}, " ", {
    title = "LSP Renames",
    items = qf_list,
    nr = "$",
  })
end

-- Dummy function that replicates default 'tagfunc'
function _G.default_tagfunc()
  -- If tagfunc returns nil, standard tag lookup is performed
  -- See `tag-function`
end

return {
  {
    LazyDep("which-key"),
    optional = true,

    opts = {
      spec = {
        { "gr", desc = "LSP" },
        { "<Leader>r", desc = "LSP" },
      },
    },
  },

  {
    "neovim/nvim-lspconfig",
    event = "User LspEnablePre",

    init = function()
      -- Set 'tagfunc' to prevent LSP tagfunc from being assigned
      -- See `lsp-defaults`
      vim.o.tagfunc = "v:lua.default_tagfunc"

      -- Some LSP servers, like clangd, send all log messages to stderr. Neovim
      -- saves these as ERROR messages, even though they may be harmless.
      --
      -- Disable LSP logging to prevent the log file from becoming excessive.
      -- (Logging may be re-enabled as needed.)
      --
      -- See also `lsp-log`
      vim.lsp.log.set_level("off")

      -- These commands have been removed as of nvim v0.12
      vim.api.nvim_create_user_command("LspInfo", ":checkhealth vim.lsp", {
        desc = "Show status of active LSP clients and servers",
      })
      vim.api.nvim_create_user_command(
        "LspLog",
        function() vim.cmd("tabnew " .. vim.lsp.log.get_filename()) end,
        { desc = "Open the LSP client log" }
      )
    end,

    config = function()
      -- Manually enabling select LSPs
      vim.lsp.enable({ "mise", "oyui_ls" })
    end,

    keys = {
      {
        "<Leader>ri",
        vim.lsp.buf.incoming_calls,
        desc = "Incoming calls",
      },
      {
        "<Leader>ro",
        vim.lsp.buf.outgoing_calls,
        desc = "Outgoing calls",
      },

      {
        "<Leader>ch",

        function()
          vim.lsp.inlay_hint.enable(not vim.lsp.inlay_hint.is_enabled())
        end,

        desc = "LSP: Toggle inlay hints",
      },

      {
        "grn",
        function() require("my_util.lsp").rename(pop_quickfix) end,
        desc = "Rename",
      },
    },
  },
}
