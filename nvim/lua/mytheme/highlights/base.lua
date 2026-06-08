local M = {}

function M.apply(p)
    return {
        --------------------------------------------------------------------
        -- 基础 UI
        --------------------------------------------------------------------
        Normal       = { fg = p.fg, bg = p.bg },
        NormalNC     = { fg = p.fg, bg = p.bg },
        CursorLine   = { bg = p.cursorline or p.darker_bg },
        CursorColumn = { bg = p.darker_bg },
        Visual       = { fg = p.pink, bg = p.visual, bold = true },
        LineNr       = { fg = p.lavgray, bg = p.bg },
        CursorLineNr = { fg = p.blue, bg = p.bg, bold = true },
        SignColumn   = { bg = p.bg },

        -- 补全菜单
        Pmenu        = { fg = p.lavender, bg = p.gray},
        PmenuSel     = { fg = p.pink, bg = p.lavgray, bold = true },

        -- 状态栏
        StatusLine   = { fg = p.bg, bg = p.accent, bold = true },
        StatusLineNC = { fg = p.gray, bg = p.surface },
        
        ["@constant.builtin"]         = { fg = p.blue, bold = true, italic = true },
        ["@constant"]                 = { fg = p.blue },
        ["@lsp.type.variable.builtin"] = { fg = p.blue, bold = true },

        --------------------------------------------------------------------
        -- 通用语法
        --------------------------------------------------------------------
        Comment     = { fg = p.comment, italic = true },
        Constant    = { fg = p.blue },
        String      = { fg = p.lavender },
        Number      = { fg = p.lavender },
        Boolean     = { fg = p.yellow },
        Identifier  = { fg = p.fg },
        Function    = { fg = p.blue },
        Statement   = { fg = p.fg, bold = true },
        Conditional = { fg = p.pink, bold = true },
        Keyword     = { fg = p.fg, bold = true },
        Operator    = { fg = p.fg },
        Type        = { fg = p.pink },
        Include     = { fg = p.purple },

        --------------------------------------------------------------------
        -- TS → vim link（保持你的原来逻辑）
        --------------------------------------------------------------------
        TSFunction = { link = "Function" },
        TSMethod   = { link = "Function" },
        TSVariable = { link = "Identifier" },
        TSKeyword  = { link = "Keyword" },
        TSString   = { link = "String" },
        TSComment  = { link = "Comment" },

        --------------------------------------------------------------------
        -- LSP & Diagnostics
        --------------------------------------------------------------------
        DiagnosticError   = { fg = p.lavender },
        DiagnosticWarn    = { fg = p.yellow },
        DiagnosticInfo    = { fg = p.blue },
        DiagnosticHint    = { fg = p.cyan },

        DiagnosticVirtualTextError = { fg = p.red, bg = p.bg },
        DiagnosticVirtualTextWarn  = { fg = p.yellow, bg = p.bg },
        DiagnosticVirtualTextInfo  = { fg = p.blue, bg = p.bg },
        DiagnosticVirtualTextHint  = { fg = p.cyan, bg = p.bg },
        EndOfBuffer = { fg = p.gray, bg = p.bg },
    }
end

return M

