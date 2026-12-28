local CinematicBars = {}

Services = loadstring(readfile(shared.lrnFolder..'/Misc/Services.lua'))()
Maid = loadstring(readfile(shared.lrnFolder..'/Modules/Maid.lua'))()

local topBar = Instance.new("Frame")
topBar.Name = "TopBar"
topBar.Size = UDim2.new(1, 0, 0.1, 0)
topBar.Position = UDim2.new(0, 0, -0.1, 0)
topBar.BackgroundColor3 = Color3.new(0, 0, 0)
topBar.BorderSizePixel = 0
topBar.Parent = shared.lrnShared.HigherMainGui

local bottomBar = Instance.new("Frame")
bottomBar.Name = "BottomBar"
bottomBar.Size = UDim2.new(1, 0, 0.1, 0)
bottomBar.Position = UDim2.new(0, 0, 1, 0)
bottomBar.BackgroundColor3 = Color3.new(0, 0, 0)
bottomBar.BorderSizePixel = 0
bottomBar.Parent = shared.lrnShared.HigherMainGui

function CinematicBars:Toggle(state)
    if state then
        topBar.BackgroundColor3 = Color3.fromRGB(150, 150, 150)
        bottomBar.BackgroundColor3 = Color3.fromRGB(150, 150, 150)

        Maid.clean(Services.TweenService:Create(
            topBar,
            TweenInfo.new(1, Enum.EasingStyle.Quint, Enum.EasingDirection.Out),
            {Position = UDim2.new(0, 0, 0, 0), BackgroundColor3 = Color3.fromRGB(0, 0, 0)}
        )):Play()
        Maid.clean(Services.TweenService:Create(
            bottomBar,
            TweenInfo.new(1, Enum.EasingStyle.Quint, Enum.EasingDirection.Out),
            {Position = UDim2.new(0, 0, 0.9, 0), BackgroundColor3 = Color3.fromRGB(0, 0, 0)}
        )):Play()
    else
        Maid.clean(Services.TweenService:Create(
            topBar,
            TweenInfo.new(2, Enum.EasingStyle.Quint, Enum.EasingDirection.Out),
            {Position = UDim2.new(0, 0, -0.1, 0), BackgroundColor3 = Color3.fromRGB(0, 0, 0)}
        )):Play()
        Maid.clean(Services.TweenService:Create(
            bottomBar,
            TweenInfo.new(2, Enum.EasingStyle.Quint, Enum.EasingDirection.Out),
            {Position = UDim2.new(0, 0, 1, 0), BackgroundColor3 = Color3.fromRGB(0, 0, 0)}
        )):Play()
    end
end

return CinematicBars