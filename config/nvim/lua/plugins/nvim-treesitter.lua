-- vim.env.CC = "gcc"

vim.api.nvim_create_autocmd("FileType", {
  group = vim.api.nvim_create_augroup("vim-treesitter-start", {}),
  callback = function(ctx)
    vim.treesitter.start()
	vim.wo.foldexpr = "v:lua.vim.treesitter.foldexpr()"
	vim.o.foldlevel = 99
	vim.wo.foldmethod = "expr"
  end,
})
