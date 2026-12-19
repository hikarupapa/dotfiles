return {
	settings = {
		Lua = {
			runtime = {
				version = "LuaJIT",
			},
			diagonostics = {
				enable = true,
				globals = { "vim", },
			},
		},
		workspace = {
			ignoreDir = {
				"C:\\Users\\dgs00208",
			},
		},
	},
}

-- print('Hello lua_ls!!')