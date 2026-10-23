-- Autocmds are automatically loaded on the VeryLazy event.
-- Default autocmds: ~/.local/share/nvim/lazy/LazyVim/lua/lazyvim/config/autocmds.lua

-- LazyVim enables spell checking for text-like filetypes. Keep the wrapping,
-- drop the spelling (rest of that augroup is only these two options).
pcall(vim.api.nvim_del_augroup_by_name, "lazyvim_wrap_spell")

vim.api.nvim_create_autocmd("FileType", {
  group = vim.api.nvim_create_augroup("user_text_no_spell", { clear = true }),
  pattern = { "text", "plaintex", "typst", "gitcommit", "markdown" },
  callback = function()
    vim.opt_local.wrap = true
    vim.opt_local.spell = false
  end,
})
