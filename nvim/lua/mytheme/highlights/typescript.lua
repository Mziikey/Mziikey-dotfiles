local M = {}

function M.apply(p)
    return {
        -- 基础 TS 语法
        ["@lsp.type.type.typescriptreact"] = { fg = p.pink },
        ["@type"]                 = { fg = p.blue },
        ["@type.builtin"]         = { fg = p.pink },
        ["@type.definition"]      = { fg = p.pink },
        ["@keyword.type"]         = { fg = p.pink },
        ["@type.qualifier"]       = { fg = p.pink },

        ["@variable.member"]      = { fg = p.blue },
        ["@property"]             = { fg = p.blue },
        ["@field"]                = { fg = p.blue },

        ["@function.method.call.tsx"]= { fg = p.yellow },
        ["@function"]             = { fg = p.blue },
        ["@constructor"]          = { fg = p.fg },

        ["@keyword"]              = { fg = p.fg },

        -- JSX / TSX（并入同文件）
        ["@tag"]                  = { fg = p.pink, bold = true },
        ["@tag.builtin"]          = { fg = p.pink, italic = true },
        ["@tag.attribute"]        = { fg = p.blue },
        ["@tag.delimiter"]        = { fg = p.blue, bold = true },

        -- JSX / TSX 中以大写开头的组件标签
        ["@tag.javascript"]  = { link = "ReactComponent" },
        ["@tag.jsx"]         = { link = "ReactComponent" },
        ["@tag.tsx"]         = { link = "ReactComponent" },
        ["@tag.typescript"]  = { link = "ReactComponent" },

        -- JSX 的类型：StartTag / EndTag / SelfClosingTag

        -- LSP 对组件构造函数的语义 token
        ["@lsp.type.class.typescript"]    = { link = "ReactComponent" },
        ["@lsp.type.class.javascript"]    = { link = "ReactComponent" },
        ["@lsp.typemod.function.defaultLibrary"] = { fg = p.yellow, italic = true },
        ["@lsp.typemod.function.readonly.typescriptreact"] = { fg = p.lavender, bold = true },



        ReactComponent = { fg = p.yellow, italic = true },

    }

end

return M

