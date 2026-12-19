-- dpp用
local dpp_src = "C:/Users/dgs00208/.cache/dpp/repos/github.com/Shougo/dpp.vim"
local denops_src = "C:/Users/dgs00208/.cache/dpp/repos/github.com/vim-denops/denops.vim"
-- プラグイン内のLuaモジュールを読み込むため、先にruntimepathに追加する必要があります。
vim.opt.runtimepath:prepend(dpp_src) 

local dpp = require("dpp")

local dpp_base = "C:/Users/dgs00208/.cache/dpp/"
local dpp_config = "C:/Users/dgs00208/AppData/Local/nvim/dpp1.ts"

local ext_toml = "C:/Users/dgs00208/.cache/dpp/repos/github.com/Shougo/dpp-ext-toml"
local ext_lazy = "C:/Users/dgs00208/.cache/dpp/repos/github.com/Shougo/dpp-ext-lazy"
local ext_installer = "C:/Users/dgs00208/.cache/dpp/repos/github.com/Shougo/dpp-ext-installer"
local ext_git = "C:/Users/dgs00208/.cache/dpp/repos/github.com/Shougo/dpp-protocol-git"

vim.opt.runtimepath:prepend(ext_toml)
vim.opt.runtimepath:prepend(ext_git)
vim.opt.runtimepath:prepend(ext_lazy)
vim.opt.runtimepath:prepend(ext_installer)

-- denops shared serverの設定
-- vim.g.denops_server_addr = "127.0.0.1:34141"

-- denopsのデバッグフラグ
-- denopsプラグインの開発をしない場合は0(デフォルト)にしてください
-- vim.g["denops#debug"] = 1

if dpp.load_state(dpp_base) then
  vim.opt.runtimepath:prepend(denops_src)

  vim.api.nvim_create_autocmd("User", {
	  pattern = "DenopsReady",
  	callback = function ()
		vim.notify("vim load_state is failed")
  		dpp.make_state(dpp_base, dpp_config)
  	end
  })
end

-- これはなくても大丈夫です。
vim.api.nvim_create_autocmd("User", {
	pattern = "Dpp:makeStatePost",
	callback = function ()
		vim.notify("dpp make_state() is done")
	end
})

-- install
vim.api.nvim_create_user_command("DppInstall", "call dpp#async_ext_action('installer', 'install')", {})

-- update
vim.api.nvim_create_user_command("DppUpdate", function(opts)
	local args = opts.fargs
	vim.fn["dpp#async_ext_action"]("installer", "update", { names = args })
end, { nargs = "*" })

