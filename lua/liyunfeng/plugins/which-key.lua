return {
  "folke/which-key.nvim",
  event = "VeryLazy",
  dependencies = {
    { "nvim-tree/nvim-web-devicons", lazy = true },
  },
  opts = {
    -- 预设界面风格。
    -- 官方默认是 "classic"，这里保留你当前使用的 "modern"。
    preset = "modern",

    -- 弹窗显示延迟。
    -- 官方默认是一个函数：插件内置映射时为 0，其余为 200ms。
    -- 这里显式改成固定 300ms，让普通前缀稍微更稳一点再弹出。
    delay = 300,

    -- 过滤映射的函数。
    -- 返回 true 表示保留该映射，false 表示不显示。
    -- 官方默认就是不过滤任何映射。
    filter = function(mapping)
      return true
    end,

    -- Which-key 额外注册的映射规范。
    -- 这里既包含分组，也包含对单键映射的补充说明。
    spec = {
      { "<leader>", group = "Leader" },
      { "<leader>w", group = "Window" },
      { "<leader>T", group = "Tab" },
      { "<leader>b", group = "Buffer" },
      { "<leader>n", group = "Search" },
      { "<leader><leader>", group = "Leader shortcuts" },
      { "<C-w>", group = "Window commands" },
      { "g", group = "Goto / actions" },
      { "z", group = "Fold / view" },
      { "]", group = "Next" },
      { "[", group = "Previous" },
      { "J", desc = "Move down 5 lines", mode = { "n", "v" } },
      { "K", desc = "Move up 5 lines", mode = { "n", "v" } },
      { "H", desc = "Line start", mode = "n" },
      { "L", desc = "Line end", mode = "n" },
      { "dH", desc = "Delete to line start", mode = "n" },
      { "dL", desc = "Delete to line end", mode = "n" },
      { "<BS>", desc = "Clear search highlight", mode = "n" },
      { "jk", desc = "Exit insert mode", mode = "i" },
      { "jj", desc = "Exit insert mode", mode = "i" },
      { "kk", desc = "Exit insert mode", mode = "i" },
      { "p", desc = "Paste without yanking replaced text", mode = "v" },
    },

    -- 检测到配置问题时是否给出通知。
    -- 官方默认是 true，这里保留你当前的 false，减少提示噪音。
    notify = false,

    -- 触发 which-key 的按键前缀。
    -- 官方默认只在 nxso 模式下自动推断。
    -- 这里保留你当前的更宽模式覆盖，让 i/c/t 等模式也能参与。
    triggers = {
      { "<auto>", mode = "nixsotc" },
    },

    -- 是否在某些模式下先隐藏，等进一步按键再展示。
    -- 官方默认：可视块 / 可视行模式先 defer。
    defer = function(ctx)
      return ctx.mode == "V" or ctx.mode == "<C-V>"
    end,

    -- 内置插件支持。
    plugins = {
      -- 在 ' 和 ` 后显示 marks。
      marks = true,
      -- 在 " 或插入模式 <C-r> 后显示寄存器。
      registers = true,
      -- z= 拼写建议。
      spelling = {
        enabled = true,
        suggestions = 20,
      },
      -- Neovim 默认按键帮助。
      -- 这些只负责显示说明，不会创建真实映射。
      presets = {
        operators = true,
        motions = true,
        text_objects = true,
        windows = true,
        nav = true,
        z = true,
        g = true,
      },
    },

    -- 弹窗窗口选项。
    win = {
      -- 不让弹窗覆盖光标位置。
      no_overlap = true,
      -- 额外内边距：[上下, 左右]
      padding = { 1, 2 },
      -- 是否显示标题。
      title = true,
      -- 标题位置。
      title_pos = "center",
      -- 窗口层级。
      zindex = 1000,
      -- buffer 选项。
      bo = {},
      -- window 选项。
      wo = {},
      -- 官方默认 border 不指定。
      -- 这里保留你当前自定义的圆角边框。
      border = "rounded",
    },

    -- 列布局选项。
    layout = {
      -- 列宽最小值。
      width = { min = 20 },
      -- 列间距。
      spacing = 3,
    },

    -- 弹窗内部滚动按键。
    keys = {
      scroll_down = "<c-d>",
      scroll_up = "<c-u>",
    },

    -- 排序器顺序。
    -- 官方默认先 local，再 order/group/alphanum/mod。
    sort = { "local", "order", "group", "alphanum", "mod" },

    -- 小于等于多少个子项时自动展开分组。
    -- 0 表示默认不自动展开。
    expand = 0,

    -- 标签替换规则。
    -- key 用于格式化按键显示；desc 用于清理描述前缀。
    replace = {
      key = {
        function(key)
          return require("which-key.view").format(key)
        end,
      },
      desc = {
        { "<Plug>%(?(.*)%)?", "%1" },
        { "^%+", "" },
        { "<[cC]md>", "" },
        { "<[cC][rR]>", "" },
        { "<[sS]ilent>", "" },
        { "^lua%s+", "" },
        { "^call%s+", "" },
        { "^:%s*", "" },
      },
    },

    -- 图标与图形符号配置。
    icons = {
      -- 命令行面包屑分隔符。
      breadcrumb = "»",
      -- 键和描述之间的分隔符。
      separator = "➜",
      -- 分组前缀。
      group = "+",
      -- 省略号。
      ellipsis = "…",
      -- 是否启用映射图标。
      mappings = true,
      -- 图标规则。
      rules = {},
      -- 是否使用图标插件自带高亮色。
      colors = true,
      -- 常见特殊按键的展示图标。
      keys = {
        Up = " ",
        Down = " ",
        Left = " ",
        Right = " ",
        C = "󰘴 ",
        M = "󰘵 ",
        D = "󰘳 ",
        S = "󰘶 ",
        CR = "󰌑 ",
        Esc = "󱊷 ",
        ScrollWheelDown = "󱕐 ",
        ScrollWheelUp = "󱕑 ",
        NL = "󰌑 ",
        BS = "󰁮",
        Space = "󱁐 ",
        Tab = "󰌒 ",
        F1 = "󱊫",
        F2 = "󱊬",
        F3 = "󱊭",
        F4 = "󱊮",
        F5 = "󱊯",
        F6 = "󱊰",
        F7 = "󱊱",
        F8 = "󱊲",
        F9 = "󱊳",
        F10 = "󱊴",
        F11 = "󱊵",
        F12 = "󱊶",
      },
    },

    -- 是否在命令行显示帮助提示。
    show_help = true,

    -- 是否在命令行显示当前已经按下的按键。
    show_keys = true,

    -- 对某些文件类型 / buffer 类型禁用 which-key。
    disable = {
      ft = {},
      bt = {},
    },

    -- 是否在当前目录写 debug 日志。
    debug = false,
  },
  config = function(_, opts)
    local wk = require("which-key")

    wk.setup(opts)

    -- 查看当前 buffer 的可用按键。
    vim.keymap.set("n", "<leader>?", function()
      wk.show({ global = false })
    end, { desc = "Buffer local keymaps" })

    -- 查看全局按键总览。
    vim.keymap.set("n", "<leader>/", function()
      wk.show({ global = true })
    end, { desc = "All keymaps" })
  end,
}
