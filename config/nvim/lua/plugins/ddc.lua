vim.lsp.config('*', {
	capabilities = require("ddc_source_lsp").make_client_capabilities(),
})
vim.fn['ddc#custom#patch_global']({
	ui = 'pum',
	autoCompleteEvents = {
		'InsertEnter',
		'TextChangedI',
		'TextChangedP',
	},
	sources = {
		'lsp',
		'around',
		'vsnip',
		'skkeleton',
	},
	sourceOptions = {
		['_'] = {
			matchers = {'matcher_head'},
			sorters = {'sorter_rank'},
			converters = {'converter_remove_overlap'},
		},
		['around'] = {mark = '[A]',},
		['lsp'] = {
			isVolatile = true,
			mark = '[LSP]',
			forceCompletionPattern = [[\.\w*|:\w*|->\w*]],
		},
		['vsnip'] = {mark = '[vsnip]',},
		['skkeleton'] = {
			mark = '[Skkeleton]',
			matchers = {},
			sorters = {},
			converters = {},
			isVolatile = true,
			minAutoCompleteLength = 1,
		},
	},
	sourceParams = {
		['around'] = {maxsize = 500,},
		['lsp'] = {
			snippetEngine = vim.fn['denops#callback#register'](function(body) vim.fn['vsnip#anonymous'](body) end),
			enableResolveItem = true,
			enableAdditionalTextEdit = true,
		},
	},
})
vim.fn['ddc#enable']()