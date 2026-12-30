-- Colours for the screens this plugin draws itself, following SimpleUI's monochrome look: text is black,
-- and gray is kept for rules, inactive controls and placeholders. The active action takes SimpleUI's
-- accent colour when the user has set one. When SimpleUI is loaded its tokens are read through
-- package.loaded, so the two stay in step; otherwise the same values are used here.
-- Colours are looked up on every call, never cached at load time, and tested with `not`, never
-- `== nil`: a colour is a cdata, and comparing one with nil calls its __eq metamethod, which fails.
local Blitbuffer = require("ffi/blitbuffer")

local Style = {}

local BUILDERS = {
    text_primary = function() return Blitbuffer.COLOR_BLACK end,
    text_dim = function() return Blitbuffer.gray(0.45) end,
    surface = function() return Blitbuffer.COLOR_WHITE end,
    gray = function() return Blitbuffer.gray(0.72) end,
    gray_strong = function() return Blitbuffer.gray(0.85) end,
}

local function simpleUI()
    local sui = package.loaded["features/sui_style"]
    if type(sui) == "table" and type(sui.COLOR) == "table" then return sui end
    return nil
end

function Style.color(name)
    local sui = simpleUI()
    local c = sui and sui.COLOR[name]
    if not c and BUILDERS[name] then c = BUILDERS[name]() end
    return c
end

-- Fill of the active action, and the colour of text on it: SimpleUI's accent when one is set.
function Style.accent()
    local sui = simpleUI()
    if sui and sui.accent then return sui.accent(Blitbuffer.COLOR_BLACK) end
    return Blitbuffer.COLOR_BLACK
end

function Style.accentFg()
    local sui = simpleUI()
    if sui and sui.accentFg then return sui.accentFg(Blitbuffer.COLOR_WHITE) end
    return Blitbuffer.COLOR_WHITE
end

return Style
