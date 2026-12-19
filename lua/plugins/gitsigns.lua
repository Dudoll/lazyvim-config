local function set_blame_highlight()
  local comment = vim.api.nvim_get_hl(0, { name = "Comment", link = false })
  -- No background keeps the annotation unobtrusive on any colorscheme.
  vim.api.nvim_set_hl(0, "GitSignsCurrentLineBlame", { fg = comment.fg, ctermfg = comment.ctermfg })
end

vim.api.nvim_create_autocmd("ColorScheme", {
  group = vim.api.nvim_create_augroup("SubtleGitBlame", { clear = true }),
  callback = set_blame_highlight,
})
set_blame_highlight()

return {
  {
    "lewis6991/gitsigns.nvim",
    opts = {
      current_line_blame = true,
      current_line_blame_opts = { delay = 500, virt_text_pos = "eol" },
      current_line_blame_formatter = " ⬤⬤ <author>, <author_time:%R> • <summary>",
      current_line_blame_formatter_nc = " ⬤⬤ <author>",
    },
  },
}
