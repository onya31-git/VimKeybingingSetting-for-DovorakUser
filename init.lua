-- core setting
local map = vim.keymap.set
local opts = { noremap = true, silent = true }

vim.opt.langmenu = 'en_US.UTF-8'
pcall(vim.cmd, 'language message en_US.UTF-8')
vim.opt.clipboard = 'unnamedplus'

--不要なデフォルトキーの無効
map({ "n", "x", "o"}, "u", "<Nop>", opts) -- undo(vscodeのを利用する)
map({ 'n', 'x', 'o'}, '<C-r>', '<Nop>', { noremap = true, silent = true })
map({ "n", "x", "o"}, "e", "<Nop>", opts) -- カーソル位置を中央として画面がスクロールする

-- カーソル移動系
map({ "n", "x", "o"}, "d", "h", opts)
map({ "n", "x", "o"}, "h", "j", opts)
map({ "n", "x", "o"}, "t", "k", opts)
map({ "n", "x", "o"}, "n", "l", opts)

map({ "n", "x", "o"}, "F", "^", opts) -- 行頭
map({ "n", "x", "o"}, "R", "$", opts) -- 行末
map({ "n", "x", "o"}, "G", "G", opts) -- 列頭へ
map({ "n", "x", "o"}, "C", "gg", opts) -- 列末へ

map({ "n", "x", "o"}, "D", "B", opts) -- 前の単語
map({ "n", "x", "o"}, "f", "b", opts) -- 前の単語(小区切り)
map({ "n", "x", "o"}, "N", "W", opts) -- 次の単語
map({ "n", "x", "o"}, "r", "w", opts) -- 次の単語(小区切り)
map({ "n", "x", "o"}, "H", "}", opts) -- 1段落下
map({ "n", "x", "o"}, "T", "{", opts) -- 1段落上
map({ "n", "x", "o"}, "M", "M", opts) -- 画面の中央の行
map({ "n", "x", "o"}, "g", "*", opts) -- カーソル下の単語を検索(下方向に)
map({ "n", "x", "o"}, "c", "#", opts) -- カーソル下の単語を検索(上方向に)

-- 編集系
map({ "n", "x", "o"}, "o", "x", opts) -- 削除
map({ "n", "x", "o"}, "O", "dd", opts) -- 削除(行)
map({ "n", "x", "o"}, "p", "y", opts) -- ヤンク
map({ "n", "x", "o"}, "pp", "yy", opts) -- ヤンク(行)
map({ "n", "x", "o"}, "y", "p", opts) -- ペースト

-- モード変更系
map({ "n", "x"     }, "u", "i", opts) 
map({ "n", "x"     }, "U", "o", opts) -- i modeへ(次の行から)
map({ "n", "x"     }, "i", "a", opts) -- i modeへ(カーソル位置から)
map({ "n", "x"     }, "I", "A", opts) -- i modeへ最後の列から
map({ "n"          }, "k", "v", opts) -- vmodeへ

-- 画面移動系(反応無し)
-- map({ "n"          }, "q", "zz", opts) -- 現在のカーソル位置が中央となるように画面がスクロール

-- neovim only
if not vim.g.vscode then
    -- only Neovim
    vim.cmd('syntax enable')
    vim.opt.number = true
end
