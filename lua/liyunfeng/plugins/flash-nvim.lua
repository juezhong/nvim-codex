return {
  "folke/flash.nvim",
  event = "VeryLazy",
  keys = {
    {
      "s",
      mode = { "n", "x", "o" },
      function()
        require("flash").jump()
      end,
      desc = "Flash",
    },
    {
      "S",
      mode = { "n", "x", "o" },
      function()
        require("flash").treesitter()
      end,
      desc = "Flash Treesitter",
    },
    {
      "r",
      mode = "o",
      function()
        require("flash").remote()
      end,
      desc = "Remote Flash",
    },
    {
      "R",
      mode = { "o", "x" },
      function()
        require("flash").treesitter_search()
      end,
      desc = "Treesitter Search",
    },
    {
      "<c-s>",
      mode = { "c" },
      function()
        require("flash").toggle()
      end,
      desc = "Toggle Flash Search",
    },
  },
  config = function()
    local function apply_flash_highlights()
      vim.api.nvim_set_hl(0, "FlashMatch", { link = "ChineseColorPinHong" })
      vim.api.nvim_set_hl(0, "FlashCurrent", { link = "ChineseColorLangHuaGreenBackground" })
      vim.api.nvim_set_hl(0, "FlashLabel", { link = "ChineseColorPinLanBackground" })
    end

    apply_flash_highlights()

    vim.api.nvim_create_autocmd("ColorScheme", {
      group = vim.api.nvim_create_augroup("liyunfeng_flash_highlights", { clear = true }),
      callback = function()
        require("liyunfeng.UserColors.ChineseColors").apply()
        apply_flash_highlights()
      end,
    })

    local flash = require("flash")

    flash.setup({
      labels = "asdfghjklqwertyuiopzxcvbnm",
      search = {
        multi_window = true,
        exclude = {
          "notify",
          "cmp_menu",
          "noice",
          "flash_prompt",
          function(win)
            return not vim.api.nvim_win_get_config(win).focusable
          end,
        },
      },
      jump = {
        jumplist = true,
        pos = "start",
        history = false,
        register = false,
        nohlsearch = false,
        autojump = false,
        inclusive = nil,
        offset = nil,
      },
      label = {
        uppercase = false,
        exclude = "",
        current = true,
        after = true,
        before = false,
        style = "overlay",
        reuse = "lowercase",
        distance = true,
        min_pattern_length = 0,
        rainbow = {},
        format = function(opts)
          return { { opts.match.label, opts.hl_group } }
        end,
      },
      highlight = {
        backdrop = true,
        matches = true,
        priority = 5000,
        groups = {},
      },
      modes = {
        search = {
          enabled = false,
          highlight = { backdrop = false },
          jump = { history = true, register = true, nohlsearch = true },
          search = {},
        },
        char = {
          enabled = false,
        },
        treesitter = {},
        treesitter_search = {},
        remote = {
          remote_op = { restore = true, motion = true },
        },
      },
      prompt = {
        enabled = true,
        prefix = { { "⚡", "FlashPromptIcon" } },
        win_config = {},
      },
      remote_op = {},
    })
  end,
}
