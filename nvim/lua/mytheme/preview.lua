local M = {}

function M.show(palette)
  -- 先计算颜色总数
  local color_count = 0
  for _ in pairs(palette) do
    color_count = color_count + 1
  end

  local buf = vim.api.nvim_create_buf(false, true)
  local win = vim.api.nvim_open_win(buf, true, {
    relative = "editor",
    width = 40,
    height = color_count,
    row = 2,
    col = 10,
    style = "minimal",
    border = "rounded",
  })

  local lines = {}
  local highlights = {}

  for name, hex in pairs(palette) do
    table.insert(lines, name .. "   " .. hex)
    highlights[#lines] = hex
  end

  vim.api.nvim_buf_set_lines(buf, 0, -1, false, lines)

  for i, hex in pairs(highlights) do
    vim.api.nvim_set_hl(0, "Preview_" .. i, { bg = hex })
    vim.api.nvim_buf_add_highlight(buf, i, "Preview_" .. i, i-1, 0, -1)
  end
end

return M

