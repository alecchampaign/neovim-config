-- Autocmds are automatically loaded on the VeryLazy event
-- Default autocmds that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/autocmds.lua
-- Add any additional autocmds here
--
vim.api.nvim_create_autocmd("FileType", {
  pattern = "java",
  callback = function()
    vim.api.nvim_create_user_command("DiagnosticSources", function()
      local bufnr = vim.api.nvim_get_current_buf()
      local diagnostics = vim.diagnostic.get(bufnr)
      local sources = {}
      for _, diagnostic in ipairs(diagnostics) do
        sources[diagnostic.source or "unknown"] = true
      end
      print("Diagnostic sources: " .. vim.inspect(vim.tbl_keys(sources)))
    end, {})
  end,
})

