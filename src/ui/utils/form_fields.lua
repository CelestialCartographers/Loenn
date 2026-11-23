local configs = require("configs")

local formFieldsUtils = {}

function formFieldsUtils.getMinMaxWidth(options, defaultMinWidth, defaultMaxWidth)
    defaultMinWidth = defaultMinWidth or 160
    defaultMaxWidth = defaultMaxWidth or 160

    local uiScale = configs.ui.theme.uiScale or 1
    local minWidth = (options.minWidth or options.width or defaultMinWidth) * uiScale
    local maxWidth = (options.maxWidth or options.width or defaultMaxWidth) * uiScale

    return minWidth, maxWidth
end

return formFieldsUtils