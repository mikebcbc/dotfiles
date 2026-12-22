-- od-sender creates an "od-*" output when the iPad connects and removes it on
-- disconnect, so that output existing means "running and connected".
local function connected()
    for _, output in ipairs(noctalia.outputs()) do
        if output.name:sub(1, 3) == "od-" then
            return true
        end
    end
    return false
end

noctalia.setUpdateInterval(1000)
barWidget.setGlyph("device-tablet")
barWidget.setTooltip("Toggle iPad side (Left / Right)")
barWidget.setVisible(connected())

function update()
    barWidget.setVisible(connected())
end

function onClick()
    local dir = noctalia.pluginDir()
    if dir then
        noctalia.runAsync(dir .. "/toggle-side.sh")
    else
        noctalia.runAsync("$HOME/dotfiles/noctalia/plugins/opendisplay/toggle-side.sh")
    end
end
