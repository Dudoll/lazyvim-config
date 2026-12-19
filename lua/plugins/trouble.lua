-- Size the symbols outline to its rendered contents whenever Trouble updates it.
local group = vim.api.nvim_create_augroup("TroubleSymbolsWidth", { clear = true })

vim.api.nvim_create_autocmd("FileType", {
  group = group,
  pattern = "trouble",
  callback = function(event)
    local pending = false
    local function resize()
      if pending then
        return
      end
      pending = true
      vim.schedule(function()
        pending = false
        if not vim.api.nvim_buf_is_valid(event.buf) then
          return
        end
        for _, win in ipairs(vim.fn.win_findbuf(event.buf)) do
          local trouble = vim.w[win].trouble
          if trouble and trouble.mode == "symbols" then
            local width = 20
            for _, line in ipairs(vim.api.nvim_buf_get_lines(event.buf, 0, -1, false)) do
              width = math.max(width, vim.fn.strdisplaywidth(line) + 1)
            end
            -- Leave room for the source window on narrow screens.
            width = math.min(width, math.max(1, vim.o.columns - 20))
            if vim.api.nvim_win_get_width(win) ~= width then
              pcall(vim.api.nvim_win_set_width, win, width)
            end
          end
        end
      end)
    end
    vim.api.nvim_buf_attach(event.buf, false, { on_lines = resize })
    resize()
  end,
})

return {}
