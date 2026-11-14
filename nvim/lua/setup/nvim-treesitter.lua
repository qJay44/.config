-- No need to call that (when using default config)
-- require('nvim-treesitter').setup {}

vim.api.nvim_create_autocmd('LspAttach', {
  callback = function(args)
    local lang = vim.treesitter.language.get_lang(vim.bo[args.buf].filetype)
    if lang then
      vim.treesitter.start(args.buf, lang)
    end
  end,
})

