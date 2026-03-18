return {
  "goolord/alpha-nvim",
  event = "VimEnter",
  dependencies = {
    { "nvim-tree/nvim-web-devicons", lazy = true },
  },
  config = function()
    local alpha = require("alpha")
    local startify = require("alpha.themes.startify")

    -- 文件图标开关与来源。
    -- startify 官方默认启用图标与高亮，provider 默认是 "mini"。
    -- 这里显式切换到 "devicons"，因为当前已经安装了 nvim-web-devicons。
    startify.file_icons.enabled = true
    startify.file_icons.highlight = true
    startify.file_icons.provider = "devicons"

    -- 顶部 ASCII 标题。
    -- 这就是 startify 主题自带的默认 header。
    startify.section.header = {
      type = "text",
      val = {
        [[                                  __]],
        [[     ___     ___    ___   __  __ /\_\    ___ ___]],
        [[    / _ `\  / __`\ / __`\/\ \/\ \\/\ \  / __` __`\]],
        [[   /\ \/\ \/\  __//\ \_\ \ \ \_/ |\ \ \/\ \/\ \/\ \]],
        [[   \ \_\ \_\ \____\ \____/\ \___/  \ \_\ \_\ \_\ \_\]],
        [[    \/_/\/_/\/____/\/___/  \/__/    \/_/\/_/\/_/\/_/]],
      },
      opts = {
        -- header 的高亮组。
        hl = "Type",
        -- 是否在窄窗口里收缩边距。
        shrink_margin = false,
      },
    }

    -- 顶部按钮区。
    -- 官方默认只放一个“新建文件”按钮。
    startify.section.top_buttons = {
      type = "group",
      val = {
        startify.button("e", "New file", "<cmd>ene <CR>"),
      },
    }

    -- 最近使用文件（全局）区域。
    startify.section.mru = {
      type = "group",
      val = {
        { type = "padding", val = 1 },
        { type = "text", val = "MRU", opts = { hl = "SpecialComment" } },
        { type = "padding", val = 1 },
        {
          type = "group",
          val = function()
            return { startify.mru(10) }
          end,
        },
      },
    }

    -- 当前工作目录下的最近使用文件区域。
    startify.section.mru_cwd = {
      type = "group",
      val = {
        { type = "padding", val = 1 },
        {
          type = "text",
          val = function()
            return "MRU " .. vim.fn.getcwd()
          end,
          opts = {
            hl = "SpecialComment",
            shrink_margin = false,
          },
        },
        { type = "padding", val = 1 },
        {
          type = "group",
          val = function()
            return { startify.mru(0, vim.fn.getcwd()) }
          end,
          opts = { shrink_margin = false },
        },
      },
    }

    -- 底部按钮区。
    -- 官方默认只放一个退出按钮。
    startify.section.bottom_buttons = {
      type = "group",
      val = {
        startify.button("q", "Quit", "<cmd>q <CR>"),
      },
    }

    -- 页脚区。
    -- 官方默认是空 group，预留给你后续自定义。
    startify.section.footer = {
      type = "group",
      val = {},
    }

    -- startify 整体布局顺序。
    -- 保持官方默认：header -> top_buttons -> mru_cwd -> mru -> bottom_buttons -> footer。
    startify.config.layout = {
      { type = "padding", val = 1 },
      startify.section.header,
      { type = "padding", val = 2 },
      startify.section.top_buttons,
      startify.section.mru_cwd,
      startify.section.mru,
      { type = "padding", val = 1 },
      startify.section.bottom_buttons,
      startify.section.footer,
    }

    -- alpha 全局选项。
    startify.config.opts = {
      -- 页面左右留白。
      margin = 3,
      -- 窗口尺寸变化时是否自动重绘。
      redraw_on_resize = false,
      -- 启动时注册 DirChanged 自动命令。
      -- 作用：切换目录后重绘 startify，并刷新它内部按钮映射。
      setup = function()
        vim.api.nvim_create_autocmd("DirChanged", {
          pattern = "*",
          group = "alpha_temp",
          callback = function()
            require("alpha").redraw()
            vim.cmd("AlphaRemap")
          end,
        })
      end,
    }

    alpha.setup(startify.config)
  end,
}
