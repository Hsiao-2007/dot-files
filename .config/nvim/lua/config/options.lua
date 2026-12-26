vim.opt.shiftwidth = 3
vim.opt.number = true
vim.opt.autoindent = true
vim.opt.tabstop = 3
vim.opt.undodir = os.getenv("HOME") .. "/.vim/undodir"
vim.opt.undofile = true
vim.opt.termguicolors = true
vim.opt.updatetime = 50
vim.opt.spell = true
vim.opt.spelllang = { "en_us" }
vim.opt.mousemoveevent = true
vim.opt.relativenumber = true

-- Eventual migration when I get color support figured out
-- Fuck these changes, why did it become more annoying!
vim.opt.autocomplete = true
vim.opt.completeopt = { "menuone", "popup", "noinsert" }
vim.opt.complete:append('o')


--LSP Configuration
require("vim.lsp")
vim.lsp.enable({
	'lua_ls',
	'ccls',
	'basedpyright',
	'jdtls',
	'gopls',
	'rust_analyzer',
	'csharp_ls',
	'expert'
})

-- vim.lsp.codelens.enable(true)
-- vim.lsp.inlay_hint.enable(true)
-- vim.lsp.inline_completion.enable(true)

vim.diagnostic.config({
	virtual_text = false
})
