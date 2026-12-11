
--!nonstrict

local locked = false
local busy = false

local function render()
    shortcut.setLabel(locked and "Rotation Locked" or "Auto Rotate")
    shortcut.setIcon("lock")
    shortcut.setActive(locked)
    shortcut.setEnabled(not busy)
end

local function readState()
    busy = true
    render()

    noctalia.runAsync(
        { "iio-niri", "msg", "print-state" },
        function(result)
            busy = false

            if result.exitCode ~= 0 then
                noctalia.log("Failed to read iio-niri state: " .. result.stderr)
                render()
                return
            end

            local ok, data = pcall(noctalia.json.decode, result.stdout)

            if ok and data and data.response then
                locked = data.response.lock_rotation == true
            end

            render()
        end
    )
end

function onClick()
    if busy then return end

    busy = true
    render()

    noctalia.runAsync(
        { "iio-niri", "msg", "toggle-lock-rotation" },
        function(result)
            if result.exitCode ~= 0 then
                noctalia.log("Failed to toggle rotation: " .. result.stderr)
            end

            readState()
        end
    )
end

readState()
