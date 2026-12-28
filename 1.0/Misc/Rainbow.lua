local Rainbow = {}

function Rainbow.new(saturation, speed)
    local s = math.clamp(saturation or 10, 0, 10) / 10
    local sp = speed or 1
    local hue = (tick() * sp % 5) / 5
    return Color3.fromHSV(hue, s, 1)
end

return Rainbow