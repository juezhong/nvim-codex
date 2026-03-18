return {
  "folke/todo-comments.nvim",
  dependencies = { "nvim-lua/plenary.nvim" },
  event = "VeryLazy",
  opts = {
    -- 在 signcolumn 中显示图标。
    signs = true,
    -- sign 的优先级，越大越容易覆盖同列其他标记。
    sign_priority = 8,
    -- 可识别的 TODO 关键字及其图标、颜色、同义词。
    keywords = {
      FIX = {
        icon = " ",
        color = "error",
        alt = { "FIXME", "BUG", "FIXIT", "ISSUE" },
      },
      TODO = { icon = " ", color = "info", alt = { "todo" } },
      HACK = { icon = " ", color = "warning" },
      WARN = { icon = " ", color = "warning", alt = { "warn", "warning", "WARNING", "XXX" } },
      PERF = { icon = " ", alt = { "OPTIM", "PERFORMANCE", "OPTIMIZE" } },
      NOTE = { icon = " ", color = "hint", alt = { "note", "INFO", "info" } },
      TEST = { icon = "⏲ ", color = "test", alt = { "TESTING", "PASSED", "FAILED" } },
    },
    -- 前景/背景文字样式。
    gui_style = {
      fg = "NONE",
      bg = "BOLD",
    },
    -- 自定义关键字是否与插件默认关键字合并。
    merge_keywords = true,
    -- 当前行 TODO 注释的高亮方式。
    highlight = {
      -- 是否启用多行 TODO 注释高亮。
      multiline = false,
      -- 从命中关键字所在行开始，如何匹配后续多行。
      multiline_pattern = "^.",
      -- 编辑时额外重新检查的上下文行数。
      multiline_context = 10,
      -- 关键字前缀部分的高亮方式。
      before = "",
      -- 关键字本体的高亮方式。
      keyword = "wide",
      -- 关键字后内容的高亮方式。
      after = "fg",
      -- 用于高亮的 vim 正则。
      pattern = [[.*<(KEYWORDS)\s*:]],
      -- 只在注释里识别关键字。
      comments_only = true,
      -- 超过此长度的行不做高亮。
      max_line_len = 400,
      -- 排除的文件类型。
      exclude = {},
    },
    -- 颜色定义：优先取高亮组，否则回退到十六进制颜色。
    colors = {
      error = { "DiagnosticError", "ErrorMsg", "#DC2626" },
      warning = { "DiagnosticWarn", "WarningMsg", "#FBBF24" },
      info = { "DiagnosticInfo", "#2563EB" },
      hint = { "DiagnosticHint", "#10B981" },
      default = { "Identifier", "#7C3AED" },
      test = { "Identifier", "#FF00FF" },
    },
    -- Telescope/命令搜索用的 ripgrep 配置。
    search = {
      command = "rg",
      args = {
        "--color=never",
        "--no-heading",
        "--with-filename",
        "--line-number",
        "--column",
      },
      -- 用于搜索 TODO 关键字的 ripgrep 正则。
      pattern = [[\b(KEYWORDS):]],
    },
  },
}
