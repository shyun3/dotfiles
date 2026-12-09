--- Plugin dependents/dependencies that are referenced in more than one
--- location
---
---@type table<string, string> plugin: lazy.nvim URL
local deps = {
  -- Vim plugins
  ["vim-endwise"] = "tpope/vim-endwise",
  ["vim-textobj-user"] = "kana/vim-textobj-user",
  ["vim-unimpaired"] = "tpope/vim-unimpaired",

  -- Lua modules
  ["blink.cmp"] = "saghen/blink.cmp",
  bqf = "kevinhwang91/nvim-bqf",
  catppuccin = "catppuccin/nvim",
  Comment = "numToStr/Comment.nvim",
  conform = "stevearc/conform.nvim",
  dap = "mfussenegger/nvim-dap",
  dropbar = "Bekaboo/dropbar.nvim",
  flatten = "willothy/flatten.nvim",
  ["goto-preview"] = "rmagatti/goto-preview",
  lualine = "nvim-lualine/lualine.nvim",
  ["mason-tool-installer"] = "WhoIsSethDaniel/mason-tool-installer.nvim",
  ["mini.files"] = "echasnovski/mini.files",
  noice = "folke/noice.nvim",
  ["mason-lspconfig"] = "mason-org/mason-lspconfig.nvim",
  ["nvim-autopairs"] = "windwp/nvim-autopairs",
  ["nvim-surround"] = "kylechui/nvim-surround",
  ["nvim-treesitter"] = "nvim-treesitter/nvim-treesitter",
  ["nvim-treesitter-jjconfig"] = "acarapetis/nvim-treesitter-jjconfig",
  oil = "stevearc/oil.nvim",
  snacks = "folke/snacks.nvim",
  tabby = "nanozuki/tabby.nvim",
  toggleterm = "akinsho/toggleterm.nvim",
  vimade = "tadaa/vimade",
  ["which-key"] = "folke/which-key.nvim",
  workspaces = "natecraddock/workspaces.nvim",
}

--- Gets the lazy.nvim URL corresponding to the given plugin name
---
--- Throws an error if plugin was not found
---
---@param plugin string
---
---@return string? URL
function LazyDep(plugin) return deps[plugin] or error("Invalid plugin") end
