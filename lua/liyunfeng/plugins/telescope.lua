return {
  "nvim-telescope/telescope.nvim",
  branch = "0.1.x",
  cmd = "Telescope",
  dependencies = {
    "nvim-lua/plenary.nvim",
    {
      "nvim-telescope/telescope-fzf-native.nvim",
      build = "make",
    },
  },
  init = function()
    local ok, wk = pcall(require, "which-key")
    if not ok then
      return
    end

    wk.add({
      { "<leader>t", group = "Telescope" },
      { "<leader>tf", group = "Files / Search" },
      { "<leader>tg", group = "Git" },
      { "<leader>tl", group = "LSP" },
      { "<leader>td", group = "Diagnostics" },
      { "<leader>tq", group = "Lists / Jumps" },
      { "<leader>tv", group = "Vim / Runtime" },
      { "<leader>ti", group = "Telescope Internal" },
    })
  end,
  keys = {
    -- 文件与搜索
    { "<leader>tff", "<cmd>Telescope find_files<cr>", desc = "查找文件：按文件名搜索项目文件" },
    { "<leader>tfr", "<cmd>Telescope oldfiles<cr>", desc = "最近文件：打开最近访问过的文件" },
    { "<leader>tfg", "<cmd>Telescope live_grep<cr>", desc = "全文搜索：用 ripgrep 搜索项目内容" },
    { "<leader>tfs", "<cmd>Telescope grep_string<cr>", desc = "搜索光标词：查找当前光标下的单词" },
    { "<leader>tfb", "<cmd>Telescope current_buffer_fuzzy_find<cr>", desc = "当前缓冲搜索：只在当前文件里模糊查找" },
    { "<leader>tft", "<cmd>Telescope treesitter<cr>", desc = "语法树符号：基于 Treesitter 查看当前文件结构" },

    -- Git
    { "<leader>tgg", "<cmd>Telescope git_files<cr>", desc = "Git 文件：只查看 Git 跟踪的文件" },
    { "<leader>tgc", "<cmd>Telescope git_commits<cr>", desc = "Git 提交：查看仓库提交历史" },
    { "<leader>tgb", "<cmd>Telescope git_bcommits<cr>", desc = "缓冲提交：查看当前文件的提交历史" },
    { "<leader>tgr", "<cmd>Telescope git_bcommits_range<cr>", desc = "范围提交：查看选中范围对应的提交历史" },
    { "<leader>tgB", "<cmd>Telescope git_branches<cr>", desc = "Git 分支：查看并切换分支" },
    { "<leader>tgs", "<cmd>Telescope git_status<cr>", desc = "Git 状态：查看工作区变更文件" },
    { "<leader>tgt", "<cmd>Telescope git_stash<cr>", desc = "Git 暂存栈：查看和恢复 stash" },

    -- LSP
    { "<leader>tlr", "<cmd>Telescope lsp_references<cr>", desc = "LSP 引用：查看符号被哪里引用" },
    { "<leader>tld", "<cmd>Telescope lsp_definitions<cr>", desc = "LSP 定义：跳转或查看符号定义" },
    { "<leader>tlt", "<cmd>Telescope lsp_type_definitions<cr>", desc = "LSP 类型定义：查看类型定义位置" },
    { "<leader>tli", "<cmd>Telescope lsp_implementations<cr>", desc = "LSP 实现：查看接口或方法实现" },
    { "<leader>tlI", "<cmd>Telescope lsp_incoming_calls<cr>", desc = "LSP 传入调用：谁调用了当前符号" },
    { "<leader>tlo", "<cmd>Telescope lsp_outgoing_calls<cr>", desc = "LSP 传出调用：当前符号调用了谁" },
    { "<leader>tls", "<cmd>Telescope lsp_document_symbols<cr>", desc = "文档符号：查看当前文件的符号列表" },
    { "<leader>tlw", "<cmd>Telescope lsp_workspace_symbols<cr>", desc = "工作区符号：搜索整个工作区的符号" },
    { "<leader>tlW", "<cmd>Telescope lsp_dynamic_workspace_symbols<cr>", desc = "动态工作区符号：边输入边查询工作区符号" },

    -- 诊断与列表
    { "<leader>tdd", "<cmd>Telescope diagnostics<cr>", desc = "诊断列表：查看错误、警告和提示" },
    { "<leader>tqq", "<cmd>Telescope quickfix<cr>", desc = "Quickfix 列表：查看 quickfix 条目" },
    { "<leader>tqh", "<cmd>Telescope quickfixhistory<cr>", desc = "Quickfix 历史：查看过去的 quickfix 列表" },
    { "<leader>tql", "<cmd>Telescope loclist<cr>", desc = "位置列表：查看当前窗口 loclist 条目" },
    { "<leader>tqj", "<cmd>Telescope jumplist<cr>", desc = "跳转列表：查看光标跳转历史" },
    { "<leader>tqt", "<cmd>Telescope tagstack<cr>", desc = "标签栈：查看 tag 跳转栈" },

    -- Vim / Neovim 运行时信息
    { "<leader>tvb", "<cmd>Telescope buffers<cr>", desc = "缓冲区：切换已打开的缓冲区" },
    { "<leader>tvc", "<cmd>Telescope commands<cr>", desc = "命令：查看可执行 Ex 命令" },
    { "<leader>tvC", "<cmd>Telescope colorscheme<cr>", desc = "配色方案：切换 colorscheme" },
    { "<leader>tva", "<cmd>Telescope autocommands<cr>", desc = "自动命令：查看 autocmd 定义" },
    { "<leader>tvf", "<cmd>Telescope filetypes<cr>", desc = "文件类型：查看并选择 filetype" },
    { "<leader>tvh", "<cmd>Telescope help_tags<cr>", desc = "帮助标签：搜索 Neovim 帮助文档" },
    { "<leader>tvl", "<cmd>Telescope highlights<cr>", desc = "高亮组：查看 highlight groups" },
    { "<leader>tvm", "<cmd>Telescope marks<cr>", desc = "标记：查看 marks" },
    { "<leader>tvM", "<cmd>Telescope man_pages<cr>", desc = "Man 手册：搜索系统 man 页面" },
    { "<leader>tvo", "<cmd>Telescope vim_options<cr>", desc = "Vim 选项：查看和搜索选项值" },
    { "<leader>tvr", "<cmd>Telescope registers<cr>", desc = "寄存器：查看各类寄存器内容" },
    { "<leader>tvk", "<cmd>Telescope keymaps<cr>", desc = "按键映射：查看当前所有 keymaps" },
    { "<leader>tvs", "<cmd>Telescope spell_suggest<cr>", desc = "拼写建议：为当前单词提供候选修正" },
    { "<leader>tvt", "<cmd>Telescope tags<cr>", desc = "项目标签：查看 tags 文件中的符号" },
    { "<leader>tvT", "<cmd>Telescope current_buffer_tags<cr>", desc = "当前文件标签：查看当前文件的 tags" },

    -- Telescope 自身
    { "<leader>tib", "<cmd>Telescope builtin<cr>", desc = "内置功能总览：查看所有 builtin picker" },
    { "<leader>tir", "<cmd>Telescope resume<cr>", desc = "恢复上次：重新打开上一个 Telescope 窗口" },
    { "<leader>tip", "<cmd>Telescope pickers<cr>", desc = "已缓存 Picker：查看可恢复的 picker" },
    { "<leader>tiP", "<cmd>Telescope planets<cr>", desc = "演示界面：查看 Telescope 自带 planets 示例" },
    { "<leader>tis", "<cmd>Telescope symbols<cr>", desc = "符号面板：插入特殊符号与字符" },
    { "<leader>tiR", "<cmd>Telescope reloader<cr>", desc = "模块重载：重新加载 Lua 模块" },
  },
  config = function()
    require("telescope").setup({
      defaults = {
        -- 这里只保留实际自定义项，结构与 README 的 setup 示例一致。
        mappings = {
          i = {
            -- 在 Telescope 的插入模式里按 Ctrl-g 直接关闭当前 picker。
            ["<C-g>"] = "close",
            -- 默认的按键绑定
            --[[
                Mappings	Action
            <C-n>/<Down>	Next item
            <C-p>/<Up>	    Previous item
            j/k	            Next/previous (in normal mode)
            H/M/L	        Select High/Middle/Low (in normal mode)
            gg/G	        Select the first/last item (in normal mode)
            <CR>	        Confirm selection
            <C-x>	        Go to file selection as a split
            <C-v>	        Go to file selection as a vsplit
            <C-t>	        Go to a file in a new tab
            <C-u>	        Scroll up in preview window
            <C-d>	        Scroll down in preview window
            <C-f>	        Scroll left in preview window
            <C-k>	        Scroll right in preview window
            <M-f>	        Scroll left in results window
            <M-k>	        Scroll right in results window
            <C-/>	        Show mappings for picker actions (insert mode)
            ?	            Show mappings for picker actions (normal mode)
            <C-c>	        Close telescope (insert mode)
            <Esc>	        Close telescope (in normal mode)
            <Tab>	        Toggle selection and move to next selection
            <S-Tab>	        Toggle selection and move to prev selection
            <C-q>	        Send all items not filtered to quickfixlist (qflist)
            <M-q>	        Send all selected items to qflist
            <C-r><C-w>	    Insert cword in original window into prompt (insert mode)
            ]]
          },
        },
      },
      pickers = {
        -- 内置 picker 的单独配置写在这里。
      },
      extensions = {
        -- fzf-native 用原生实现加速候选排序和匹配。
        fzf = {},
      },
    })

    -- 显式加载 fzf 扩展；失败时静默跳过，避免影响 Telescope 主体功能。
    pcall(require("telescope").load_extension, "fzf")
  end,
}
