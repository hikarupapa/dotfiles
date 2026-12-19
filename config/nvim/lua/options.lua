local options = {
	encoding = "utf-8", -- バッファ内で扱う文字コード(文字列)
	fileencoding = "utf-8", -- 書き込む文字コード(文字列) : この場合encodingと同じなので省略可
	fileencodings = { "ucs-boms", "utf-8", "euc-jp", "cp932" }, -- 読み込む文字コード(文字列のリスト) : この場合UTF-8を試し、だめならShift_JIS
	number = true, -- 行番号
	guifont = "FirgeNerd Console:h11", -- フォント
	expandtab = true, -- タブ文字の代わりにスペースを使う(切り替え)
	smartindent = true, -- プログラミング言語に合わせて適切にインデントを自動挿入(切り替え)
	wrapscan = true, -- 行末まで検索した後行頭に戻って検索
	showmatch = true, -- 検索結果をハイライト表示(:nohで消す)
	hlsearch = true, -- 検索結果をハイライト表示(:nohで消す)
	tabstop = 2,
	shiftwidth = 2, -- 各コマンドやsmartindentで挿入する空白の量(数値)
	softtabstop = 2, -- Tabキーで挿入するスペースの数(数値)
	autochdir = true, -- カレントディレクトリを自動で移動
	cmdheight = 2, -- コマンドライン領域の行数
	clipboard = "unnamedplus",  -- Vimの無名レジスタとシステムのクリップボードを連携(文字列のリスト) :
	wildmode = { "longest","full" }, -- eコマンド等でTabキーを押すとパスを保管する(文字列のリスト) :
	mouse = "a", -- マウス設定
	--paste = true, -- ペーストモード (トラブル回避の為、:a! ,:i!で対応。<ESC>で抜ける)
	termguicolors = true, --24bit color
	--background = "dark", -- カラースキーマ用
	pumblend = 20,	-- pum背景透過
	winblend = 40,	-- floating window 透過
	helplang = "ja", -- ヘルプ言語
	list = true,
	cursorline = true, -- カーソル行強調
	cursorcolumn = true, -- カーソル列強調
	backup = false,
	writebackup = false,
	--ambiwidth = 'double', -- 「※」等の記号が半角文字と重ならないようにする
}

vim.opt.listchars:append("eol:↴")
vim.opt.shortmess:append("c")
vim.cmd [[
    hi CursorColumn cterm=bold ctermbg=red guibg=#464646
]]

for k, v in pairs(options) do
	vim.opt[k] = v
end
