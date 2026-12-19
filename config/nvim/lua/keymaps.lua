-- keymaps.lua
-- オプションを変数に格納 --
local opts = { noremap = true, silent = true }
local term_opts = { silent = true }

-- 接頭語を変数に格納 --
-- local keymap = vim.api.nvim_set_keymap
local keymap = vim.keymap.set -- これでもO.K.(デフォルトでnoremap無効)
-- <Leader>キーをスペースキーに割り当て
keymap("", "<Space>", "<Nop>", opts)
vim.g.mapleader = " "
vim.g.maplocalleader = " "
-- テスト用サンプル --
-- keymap("", "j", "j<Plug>(j)", opts)
keymap("", "<leader>jk", "<cmd>echo 'hi Hikaru!'<cr>", opts)
keymap("i", "<leader>jk", "<cmd>echo 'hi Hikaru!'<cr>", opts)
-- サンプルEND
keymap("n", "<ESC><ESC>", ":nohlsearch<cr>", opts)


-- 
keymap("i", "jj", "<Esc>", opts) -- <Esc>キーはjjでもo.k.
-- keymap("", "<c-l>", "<Esc>", opts)
-- keymap("i", "<c-l>", "<Esc>", opts)
keymap("n", "x", '"_x', opts) -- xで削除した時はクリップボードに入れない

-- For Fern --
keymap("n", "<C-n>", ":Fern . -reveal=% -drawer -toggle -width=40<CR>", opts)

-- For Telescope --
local builtin = require('telescope.builtin')
keymap("n", "<leader>ff", builtin.find_files, { desc = "Telescope find files" })
keymap("n", "<leader>fg", builtin.live_grep, { desc = "Telescope live grep" })
keymap("n", "<leader>fb", builtin.buffers, { desc = "Telescope buffers" })
keymap("n", "<leader>fh", builtin.help_tags, { desc = "Telescope help tags" })

-- For Skkeleton --
keymap('i', '<C-j>', '<Plug>(skkeleton-toggle)', {noremap = true})
keymap('c', '<C-j>', '<Plug>(skkeleton-toggle)', {noremap = true})
-- keymap('i', '<C-l>', '<Plug>(skkeleton-disable)', {noremap = true})
-- keymap('c', '<C-l>', '<Plug>(skkeleton-disable)', {noremap = true})

-- For Lsp (Pum,Vsnip) --
vim.api.nvim_create_autocmd('InsertEnter', {
    callback = function(ev)
 		keymap('i', '<C-n>', '<Cmd>call pum#map#insert_relative(+1)<CR>')
 		keymap('i', '<C-p>', '<Cmd>call pum#map#insert_relative(-1)<CR>')
 		keymap('i', '<C-y>', '<Cmd>call pum#map#confirm()<CR>')
 		keymap('i', '<C-e>', '<Cmd>call pum#map#cancel()<CR>')
 		keymap('i', '<PageDown>', '<Cmd>call pum#map#insert_relative_page(+1)<CR>')
 		keymap('i', '<PageUp>', '<Cmd>call pum#map#insert_relative_page(-1)<CR>')
        keymap({'i', 's'}, '<C-l>', function() return vim.fn['vsnip#available'](1) == 1 and '<Plug>(vsnip-expand-or-jump)' or '<C-l>' end, { expr = true, noremap = false })
        keymap({'i', 's'}, '<Tab>', function() return vim.fn['vsnip#jumpable'](1) == 1 and '<Plug>(vsnip-jump-next)' or '<Tab>' end, { expr = true, noremap = false })
        keymap({'i', 's'}, '<S-Tab>', function() return vim.fn['vsnip#jumpable'](-1) == 1 and '<Plug>(vsnip-jump-prev)' or '<S-Tab>' end, { expr = true, noremap = false })
        keymap({'n', 's'}, '<s>', [[<Plug>(vsnip-select-text)]], { expr = true, noremap = false })
        keymap({'n', 's'}, '<S>', [[<Plug>(vsnip-cut-text)]], { expr = true, noremap = false })
    end,
})

-- For Lsp (diagnostic)
keymap('n', '<leader>e', vim.diagnostic.open_float, opts)
keymap('n', '[d', vim.diagnostic.goto_prev, opts)
keymap('n', ']d', vim.diagnostic.goto_next, opts)
---- use on_attach function
local on_attach = function(client, bufnr)
	-- Mappings
	-- See `:help vim.lsp.*` for documentation on any of the below function
	local bufopts = { noremap=true, silent=true, buffer=bufnr }
	keymap('n', 'K', vim.lsp.buf.hover, bufopts)
	keymap('n', 'gd', vim.lsp.buf.definition, bufopts)
	keymap('n', 'gi', vim.lsp.buf.implementation, bufopts)
	keymap('n', 'gr', vim.lsp.buf.refetences, bufopts)
	keymap('n', '<leader>f', vim.lsp.buf.formatting, bufopts)
end
