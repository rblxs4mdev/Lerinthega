local Flash = {}

Maid = loadstring(readfile(shared.lrnFolder..'/Modules/Maid.lua'))()
Services = loadstring(readfile(shared.lrnFolder..'/Misc/Services.lua'))()

local Parent = shared.lrnShared.HigherMainGui--...

function Flash:DoFlash(tbl)
    local frame = Maid.clean(Instance.new('Frame'))
    frame.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    frame.BorderSizePixel = 0
    frame.ZIndex = 99999
    frame.Size = UDim2.new(1, 0, 1, 0)
    frame.BackgroundTransparency = tbl.transparency or 0
    frame.Parent = Parent

    Maid.clean(Services.TweenService:Create(
        frame,
        TweenInfo.new(tbl.duration or 1),
        {BackgroundTransparency = 1}
    ):Play())
end

return Flash