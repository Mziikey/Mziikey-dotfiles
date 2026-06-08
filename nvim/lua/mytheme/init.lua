local M = {}

function M.load()
    local palette = require("mytheme.palette")
    local highlights = require("mytheme.highlights")
    local preview = require("mytheme.preview")

    highlights.apply(palette)
--    preview.show(palette)


end

return M

