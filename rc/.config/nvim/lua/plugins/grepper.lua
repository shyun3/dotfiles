return {
  {
    LazyDep("blink.cmp"),
    optional = true,

    opts = {
      cmdline = {
        completion = {
          menu = {
            auto_show = function()
              -- Don't show in grepper prompt
              return vim.tbl_contains({ ":", "/", "?" }, vim.fn.getcmdtype())
            end,
          },
        },
      },
    },
  },

  {
    "shyun3/vim-grepper",
    branch = "personal",

    config = function()
      -- Initialize g:grepper with default values
      vim.cmd.runtime("plugin/grepper.vim")

      do
        local grepper = vim.g.grepper

        grepper.tools = { "rg", "git" }
        grepper.rg.grepprg =
          "rg -H --no-heading --vimgrep -S -L -. -g '!.{git,jj}/'"
        grepper.dir = "filecwd"

        -- Prevent auto-resize of quickfix window
        grepper.open = 0

        grepper.operator.prompt = 1

        vim.g.grepper = grepper
      end

      vim.api.nvim_create_autocmd("User", {
        group = vim.api.nvim_create_augroup("my_grepper", {}),
        pattern = "Grepper",
        nested = true,
        desc = "Show sorted results",

        callback = function()
          local curr_qf = vim.fn.getqflist({ items = 0, title = 0 })

          -- Although ripgrep has a sort option, it reduces performance
          require("my_util").sort_qf_list(curr_qf.items)

          ---@diagnostic disable-next-line: param-type-mismatch
          vim.fn.setqflist({}, "r", curr_qf)

          vim.cmd("botright copen")
        end,
      })
    end,

    keys = {
      {
        "<Leader><Leader>",

        function()
          require("my_util").go_to_editable_window()
          vim.cmd("Grepper")
        end,

        desc = "Grepper",
      },
      {
        "<Leader>*",
        "<Cmd>Grepper -cword<CR>",
        desc = "Grepper: Search for current word",
      },
      {
        "gs",
        "<Plug>(GrepperOperator)",
        mode = { "n", "x" },
        desc = "Grepper: Search",
      },
    },
  },
}
