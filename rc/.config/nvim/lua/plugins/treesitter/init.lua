return {
  {
    LazyDep("nvim-treesitter"),
    lazy = false, -- Does not support lazy loading
    build = ":TSUpdate",

    opts = {
      _my_parsers = {
        -- Value indicates if treesitter indentexpr is enabled
        bash = true,
        c = true,

        -- Entering a brace on a new line for a class member function always
        -- sends it to the first column
        cpp = false,

        diff = true,
        editorconfig = true,
        git_config = true,
        gitignore = true,
        json = true,
        lua = true,
        markdown = true,
        markdown_inline = true,
        meson = true,
        powershell = true,
        python = true,
        query = true,
        regex = true,
        rust = true,
        toml = true,
        vim = true,
        vimdoc = true,
        xml = true,
        yaml = true,
      },
    },

    config = function(_, opts)
      local ts = require("nvim-treesitter")
      ts.setup(opts)

      local parsers = opts._my_parsers or {}
      ts.install(vim.tbl_keys(parsers))

      vim.api.nvim_create_autocmd("FileType", {
        group = vim.api.nvim_create_augroup("my_treesitter", {}),
        desc = "Treesitter features",

        callback = function(args)
          local bufnr = args.buf
          local ok, _ = pcall(vim.treesitter.start, bufnr)
          if not ok then return end

          local lang = vim.treesitter.language.get_lang(args.match)
          if parsers[lang] then
            vim.bo[bufnr].indentexpr =
              "v:lua.require'nvim-treesitter'.indentexpr()"
          end
        end,
      })
    end,
  },

  -- Parsers
  { import = "plugins.treesitter.doxygen" },
  { import = "plugins.treesitter.jjdescription" },
  { import = "plugins.treesitter.luadoc" },
  { import = "plugins.treesitter.zsh" },

  -- Plugins
  { import = "plugins.treesitter.endwise" },
  { import = "plugins.treesitter.jjconfig" },
  { import = "plugins.treesitter.textobjects" },
}
