return {
  "numToStr/Comment.nvim",
  lazy = false,
  keys = {
    -- "gc" / "gb" 系列按键由插件自己创建，这里保留参考文件结构。
  },
  opts = {
    -- 注释符号和内容之间保留一个空格。
    padding = true,

    -- 注释后光标尽量保持在原位置。
    sticky = true,

    -- 可选：忽略某些行，不参与注释 / 反注释。
    ignore = nil,

    toggler = {
      -- 普通模式下切换当前行注释。
      line = "gcc",
      -- 普通模式下切换当前块注释。
      block = "gbc",
    },

    opleader = {
      -- 普通 / 可视模式下的行注释操作符。
      line = "gc",
      -- 普通 / 可视模式下的块注释操作符。
      block = "gb",
    },

    extra = {
      -- 在当前行上方新增一行注释。
      above = "gcO",
      -- 在当前行下方新增一行注释。
      below = "gco",
      -- 在行尾追加注释。
      eol = "gcA",
    },

    mappings = {
      -- 开启基础映射：gcc / gbc / gc{motion} / gb{motion}
      basic = true,
      -- 开启扩展映射：gco / gcO / gcA
      extra = true,
    },

    -- 注释前后的钩子函数，保持默认不设置。
    pre_hook = nil,
    post_hook = nil,
  },
}
