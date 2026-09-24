return{
	"neovim/nvim-lspconfig",
	capabilities = {
    		textDocument = {
      			completion = {
        			editsNearCursor = true,
      			},
    		},
    		offsetEncoding = { 'utf-8', 'utf-16' },
  	},
		
	config = function()
		vim.lsp.config['clangd'] = {
			cmd = { 'clangd' },
  			filetypes = { 'c', 'cpp', 'objc', 'objcpp', 'cuda' },
  			root_markers = {
    				'.clangd',
				'.clang-tidy',
    				'.clang-format',
		    		'compile_commands.json',
    				'compile_flags.txt',
    				'configure.ac', -- AutoTools
    				'.git',	
		},
		vim.lsp.enable('clangd')
	}
	end,
}
