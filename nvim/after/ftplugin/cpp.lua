-- if vim.b.did_ftplugin == 1 then
--   return
-- end
-- vim.b.did_ftplugin = 1

vim.bo.commentstring = "// %s"

-- Disable inserting comment leader after hitting o or O or <Enter>
vim.opt.formatoptions-=o
vim.opt.formatoptions-=r

local CPPEnhanceGroup = vim.api.nvim_create_augroup("CPPEnhanceGroup", { clear = true })
vim.api.nvim_create_autocmd(
    { "BufWritePre" },
    {
        pattern = {"*.cpp","*.cc", "*.cxx"},
        callback = function()
            local line1 = vim.api.nvim_buf_get_lines(0, 0, 1, true)[1] or ""
            local has_header = line1:match("^%s*//%s*%-%*%- C%+%+ %-%*%-") ~= nil
            local has_comment = line1:match("^%s*//") ~= nil
            local has_block_comment = line1:match("^%s*/%*") ~= nil
            if not (has_header or has_comment or has_block_comment) then
                vim.cmd([[0put =\"// -*- C++ -*-\<nl>\"|$]])
            end
        end,
        group = CPPEnhanceGroup,
        once = true,
    }
)
vim.api.nvim_create_autocmd(
    { "BufWritePre" },
    {
        pattern = {"*.hpp","*.hh", "*.h"},
        callback = function()
            local line1 = vim.api.nvim_buf_get_lines(0, 0, 1, true)[1] or ""
            local has_header = line1:match("^%s*//%s*%-%*%- C%+%+ Header %-%*%-") ~= nil
            local has_comment = line1:match("^%s*//") ~= nil
            local has_block_comment = line1:match("^%s*/%*") ~= nil
            if not (has_header or has_comment or has_block_comment) then
                vim.cmd([[0put =\"// -*- C++ Header -*-\<nl>\"|$]])
            end
        end,
        group = CPPEnhanceGroup,
        once = true,
    }
)
