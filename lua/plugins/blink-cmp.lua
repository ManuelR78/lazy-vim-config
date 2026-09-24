return{
	'saghen/blink.cmp',
	dependencies = { 'rafamadriz/friendly-snippets' },
	version = '1.*',
	---@module 'blink.cmp'
	---@type blink.cmp.Config
	opts = {
		keymap = { preset = 'default' },
		appearance = 
		{
			nerd_font_variant = 'mono'
		},
		completion = { documentation = { auto_show = false } },
		sources = {
			default = { 'lsp', 'path', 'snippets', 'buffer' },
		},
		
		fuzzy = { 
			implementation = 'prefer_rust_with_warning',
			max_typos = function(keyword) return math.floor(#keyword / 4) end,
			frecency = {
				enabled = true,
				path = vim.fn.stdpath('state') .. '/blink/cmp/frecency.dat',
				},
			use_proximity = true,
			sorts = {
				'score',
				'sort_text',
				},
			prebuilt_binaries = 
				{
				download = true,
				ignore_version_mismatch = false,
				force_version = nil,
				force_system_triple = nil,
				extra_curl_args = {},
    				proxy = {
        				from_env = true,
					url = nil,	
					},
				},
			},
		},
  		opts_extend = { "sources.default" },
}

