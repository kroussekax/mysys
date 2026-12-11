local running = false

local function refresh()
    noctalia.runAsync(
        "pgrep -x wvkbd-mobintl",
        function(result)
            running = result.exitCode == 0

            shortcut.setLabel(
                running and "Keyboard On" or "Keyboard Off"
            )

            shortcut.setIcon("keyboard")
            shortcut.setActive(running)
            shortcut.setEnabled(true)
        end
    )
end

function update()
    noctalia.setUpdateInterval(1000)
    refresh()
end

function onClick()
    if running then
        -- Toggle visibility using SIGRTMIN
        noctalia.runAsync(
            "pkill -RTMIN -x wvkbd-mobintl"
        )
    else
        -- Start wvkbd
        noctalia.runAsync(
            "wvkbd-mobintl"
        )
    end

    -- Refresh state after the action
    refresh()
end
