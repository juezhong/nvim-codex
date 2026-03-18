-- vim keymap
--[[
-- General Keymaps
-- 通用的按键设置
--]]

-- set leader key
vim.g.mapleader = ","
-- 敲三次 leader 键进入 cmdline 输入命令
vim.keymap.set("n", "<leader><leader><leader>", ":", { desc = "Command line" })
vim.keymap.set("n", "<leader>wa", ":wa<cr>", { desc = "Write all" })
vim.keymap.set("n", "<leader>q", ":q<cr>", { desc = "Quit" })

--[[ Normal mode ]]
vim.keymap.set("n", "J", "5j", { desc = "Move down 5 lines" })
vim.keymap.set("n", "K", "5k", { desc = "Move up 5 lines" })
vim.keymap.set("n", "H", "0", { desc = "Line start" })
vim.keymap.set("n", "L", "$", { desc = "Line end" })
vim.keymap.set("n", "dH", "d0", { desc = "Delete to line start" })
vim.keymap.set("n", "dL", "d$", { desc = "Delete to line end" })
vim.keymap.set("v", "J", "5j", { desc = "Move down 5 lines" })
vim.keymap.set("v", "K", "5k", { desc = "Move up 5 lines" })

-- normal 模式下 <leader>+n+h 取消搜索高亮，也就是执行后面的命令
vim.keymap.set("n", "<leader>nh", ":nohl<cr>", { desc = "Clear search highlight" })
-- normal 模式下 空格+n+h 取消搜索高亮，也就是执行后面的命令
vim.keymap.set("n", "<backspace>", "<cmd>nohl<cr>", { desc = "Clear search highlight" })
vim.keymap.set("n", "<leader>+", "<C-a>", { desc = "Increment number" }) -- 对数字进行递增递减
vim.keymap.set("n", "<leader>-", "<C-x>", { desc = "Decrement number" })

vim.keymap.set("n", "<leader>wv", "<C-w>v", { desc = "Split window vertically" }) -- 垂直 split window vertically 分割窗口
vim.keymap.set("n", "<leader>ws", "<C-w>s", { desc = "Split window horizontally" }) -- 水平 split window horizontally 分割窗口
vim.keymap.set("n", "<leader>we", "<C-w>=", { desc = "Equalize window sizes" }) -- 调整使分割窗口宽度相等
vim.keymap.set("n", "<leader>wx", ":close<CR>", { desc = "Close current window" }) -- 关闭当前分割的窗口
vim.keymap.set("n", "<leader>wh", "<C-w>h", { desc = "Focus left window" }) -- 窗口选择
vim.keymap.set("n", "<leader>wj", "<C-w>j", { desc = "Focus lower window" })
vim.keymap.set("n", "<leader>wk", "<C-w>k", { desc = "Focus upper window" })
vim.keymap.set("n", "<leader>wl", "<C-w>l", { desc = "Focus right window" })

vim.keymap.set("n", "<leader>To", ":tabnew<CR>", { desc = "Open new tab" })  -- 打开一个新的标签 tab
vim.keymap.set("n", "<leader>Tc", ":tabclose<CR>", { desc = "Close current tab" })    -- 关闭当前标签
vim.keymap.set("n", "<leader>Tn", ":tabn<CR>", { desc = "Next tab" })        -- 转到下一个标签
vim.keymap.set("n", "<leader>Tp", ":tabp<CR>", { desc = "Previous tab" })        -- 转到上一个标签

vim.keymap.set("n", "<leader>bo", ":badd ", { desc = "Open buffer" }) -- 打开一个新的Buffer
-- vim.keymap.set("n", "<leader>bc", ":bdelete") -- 关闭当前Buffer
-- vim.keymap.set("n", "<leader>bn", ":bnext<CR>") -- 转到下一个Buffer
-- vim.keymap.set("n", "<leader>bp", ":bNext<CR>") -- 转到上一个Buffer
-- vim.keymap.set("n", "<leader>bj", ":LualineBuffersJump ") -- 跳转到指定Buffer（弃用，使用 telescope）

--[[ Insert mode ]]
vim.keymap.set("i", "jk", "<esc>", { desc = "Exit insert mode" })
vim.keymap.set("i", "jj", "<esc>", { desc = "Exit insert mode" })
vim.keymap.set("i", "kk", "<esc>", { desc = "Exit insert mode" })

--[[ Visual mode ]]
-- 为了粘贴之后而不覆盖剪切板的内容
-- vim.keymap.set("v", "p", '"_dP')
vim.keymap.set("v", "p", "P", { desc = "Paste without yanking replaced text" })
