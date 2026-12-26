-- Executed through hyprctl eval. Keep toggle state inside the compositor's
-- Lua context, so a config reload resets it together with device settings.
return function(mode)
    local devices = {}
    for _, device in ipairs(hl.get_devices()) do
        if device.type == "pointer" and device.name:lower():find("touchpad", 1, true) then
            devices[#devices + 1] = device.name
        end
    end
    if #devices == 0 then
        print("dotfiles-touchpad:missing")
        return
    end
    local enabled
    if mode == "on" then
        enabled = true
    elseif mode == "off" then
        enabled = false
    else
        enabled = dotfiles_touchpad_enabled == false
    end
    for _, name in ipairs(devices) do
        hl.device({ name = name, enabled = enabled })
    end
    dotfiles_touchpad_enabled = enabled
    print("dotfiles-touchpad:" .. (enabled and "on" or "off"))
end
