local conform = require('conform')

conform.setup({
  -- If this is set, Conform will run the formatter on save.
  -- It will pass the function to conform.format().
  -- This can also be a table
  format_on_save = function(bufnr)
    -- Disable with a global or buffer-local variable
    if vim.g.disable_autoformat or vim.b[bufnr].disable_autoformat then
      return
    end
    -- I recommend these options. See :help conform.format for details.
    return { timeout_ms = 500, lsp_format = "fallback" }
  end,
  -- Set the log level. Use `:ConformInfo` to see the location of the log file.
  log_level = vim.log.levels.ERROR,
  -- Conform will notify you when a formatter errors
  notify_on_error = true,
  -- Conform will notify you when no formatters are available for the buffer
  notify_no_formatters = true,
})

vim.api.nvim_create_user_command("FormatDisable", function(args)
  if args.bang then
    -- FormatDisable! will disable formatting just for this buffer
    vim.b.disable_autoformat = true
  else
    vim.g.disable_autoformat = true
  end
end, {
  desc = "Disable autoformat-on-save",
  bang = true,
})
vim.api.nvim_create_user_command("FormatEnable", function()
  vim.b.disable_autoformat = false
  vim.g.disable_autoformat = false
end, {
  desc = "Re-enable autoformat-on-save",
})

local nnmap = require('config/options/utils').nnmap
local xnmap = require('config/options/utils').xnmap

nnmap('<leader>ff', function() conform.format({ async = true }) end, {desc="Conform format"})
xnmap('<leader>ff', function() conform.format({ async = true }) end, {desc="Conform format"})
