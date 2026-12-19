-- For Fern
-- let g:fern#default_hidden=1
-- let g:fern#renderer = "nerdfont"

vim.g['fern#default_hidden']=1
vim.g['fern#renderer'] = "nerdfont"

-- set color on icon
vim.cmd([[
  augroup my-glyph-palette
    autocmd! *
    autocmd FileType fern call glyph_palette#apply()
    autocmd FileType nerdtree,startify call glyph_palette#apply()
  augroup END
]])
-- vim.api.nvim_create_augroup('my-glyph-plette', { clear = true })
-- vim.api.nvim_create_autocmd({ 'FileType' }, {
-- 	pattern = {'fern'},
-- 	group = 'my-glyph-plette',
-- 	command = 'call glyph_palette#apply()',
-- })
-- vim.api.nvim_dreate_autocmd({ 'FileType' }, {
-- 	pattern = 'nerdtree','startify',
-- 	group = 'my-glyph-plette',
-- 	command = 'call glyph_palette#apply()',
-- })
