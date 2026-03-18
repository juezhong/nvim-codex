return {
  "akinsho/bufferline.nvim",
  event = "VeryLazy",
  dependencies = {
    "nvim-tree/nvim-web-devicons",
  },
  keys = {
    -- 这里的 desc 会被 which-key 直接读取显示。
    { "<leader>bs", "<cmd>BufferLinePick<cr>", desc = "选择 buffer" },
    { "<leader>bc", "<cmd>BufferLinePickClose<cr>", desc = "关闭 buffer" },
  },
  config = function()
    vim.opt.termguicolors = true

    local bufferline = require("bufferline")

    -- 参考你给的旧配置，保持插件内部自带按键和 setup 结构。
    bufferline.setup({
      options = {
        -- 使用 buffer 模式显示标签，而不是 tabpage 模式。
        mode = "buffers",

        -- 使用 bufferline 默认样式预设。
        style_preset = bufferline.style_preset.default,

        -- 允许主题或自定义高亮覆盖 bufferline 的高亮组。
        themable = true,

        -- 在 buffer 标签里显示“buffer id + 排序序号”。
        numbers = function(opts)
          return string.format("%s·%s", opts.id, opts.lower(opts.ordinal))
        end,

        indicator = {
          icon = "▎",
          style = "underline",
        },

        -- 直接读取 Neovim LSP 诊断信息并显示在 buffer 上。
        diagnostics = "nvim_lsp",
        diagnostics_update_in_insert = false,

        -- 预留给侧边栏文件树之类的偏移区域。
        offsets = {
          {},
        },

        -- 保留文件图标和相关高亮。
        color_icons = true,
        show_buffer_icons = true,

        -- 显示单个 buffer 的关闭按钮和右侧总关闭按钮。
        show_buffer_close_icons = true,
        show_close_icon = true,

        -- 显示 tab 指示器和重名 buffer 前缀。
        show_tab_indicators = true,
        show_duplicate_prefix = true,

        -- 使用斜切分隔符，更接近你参考文件的视觉样式。
        separator_style = "slant",
      },
    })
  end,
}
