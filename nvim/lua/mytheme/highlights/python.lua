local M = {}

function M.apply(p)
    return {
        ["@keyword.python"]      = { fg = p.blue, bold = true },
        ["@keyword.conditional.python"] = { fg = p.pink, bold = true},
        ["@keyword.coroutine.python"] = {fg = p.lavender, bold = true},
        ["@keyword.type.python"] = { fg = p.blue},

        ["@variable.python"]     = { fg = p.blue },
        ["@type.python"]         = { fg = p.blue },
        ["@string.documentation.python"] = { fg = p.purple},

        ["@lsp.typemod.class.declaration.python"] = { fg = p.pink, bold = true},
        ["@lsp.typemod.variable.readonly.python"] = { fg = p.blue},
        ["@lsp.typemod.method.classMember.python"] = { fg = p.yellow },
        ["@lsp.typemod.property.static.python"] = {fg = p.lavender },
        ["@lsp.type.class.python"] = { fg = p.blue},
        ["@lsp.type.function.python"] = {fg = p.pink, bold = true},
        ["@lsp.type.selfParameter.python"] = {fg = p.lavender, bold = true },
    }
end

return M

