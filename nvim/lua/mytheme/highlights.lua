local palette = require("mytheme.palette")

local M = {}

local modules = {
    require("mytheme.highlights.base"),
    require("mytheme.highlights.typescript"),
    require("mytheme.highlights.python"),
}

local function apply_list(list)
    for name, opts in pairs(list) do
        vim.api.nvim_set_hl(0, name, opts)
    end
end

function M.apply()
    local p = palette

    vim.o.termguicolors = true
    vim.o.background = vim.o.background ~= "" and vim.o.background or "dark"

    for _, mod in ipairs(modules) do
        apply_list(mod.apply(p))
    end
end

return M

