-- Autocmds are automatically loaded on the VeryLazy event
-- Default autocmds that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/autocmds.lua
--
-- Add any additional autocmds here
-- with `vim.api.nvim_create_autocmd`
--
-- Or remove existing autocmds by their group name (which is prefixed with `lazyvim_` for the defaults)
-- e.g. vim.api.nvim_del_augroup_by_name("lazyvim_wrap_spell")

-- Indentação por linguagem
vim.api.nvim_create_autocmd("FileType", {
  pattern = "go",
  callback = function()
    vim.bo.expandtab = false -- Go usa tab de verdade (convenção do gofmt)
    vim.bo.shiftwidth = 4
    vim.bo.tabstop = 4
  end,
})

vim.api.nvim_create_autocmd("FileType", {
  pattern = "java",
  callback = function()
    vim.bo.expandtab = true -- Java usa espaço
    vim.bo.shiftwidth = 4
    vim.bo.tabstop = 4
  end,
})

-- Abre o explorer de arquivos (Neo-tree) automaticamente ao iniciar, estilo VSCode:
-- veja lua/config/lazy.lua (precisa rodar antes de qualquer plugin carregar)
