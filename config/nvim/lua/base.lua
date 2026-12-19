-- base.lua
-- 各言語の実行パス及び、ロード停止
-- vim.g.python3_host_prog = 'C:/Users/dgs00208/scoop/apps/python/current/python.exe'
-- vim.g.ruby_host_prog = 'C:/Users/dgs00208/scoop/apps/ruby34/current/bin/ruby.exe'
vim.g.loaded_perl_provider = 0

-- vim.g.denops#deno = '/bin/deno'
vim.cmd("filetype indent plugin on")
vim.cmd("syntax on")
-- vim.cmd("colorscheme iceberg") -- カラースキーム(dpp管理に変更)

-- TypeScript(Markdownのコードブロックのsyntaxhighlight)
vim.g.markdown_fenced_languages = {
	"ts=typescript"
}
