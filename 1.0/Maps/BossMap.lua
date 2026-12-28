-- It's recommended to use a serializer plugin to convert your map to LUA.
-- You can also hand-code your map (like how I did)

local MapName = 'BossMap'
local ImportData = ...

local MapFolder = workspace:WaitForChild('MapFolder', 5)
if not MapFolder then return end

Services = loadstring(readfile(shared.lrnFolder..'/Misc/Services.lua'))()
Maid = loadstring(readfile(shared.lrnFolder..'/Modules/Maid.lua'))()
CharacterController = loadstring(readfile(shared.lrnFolder..'/Modules/CharacterController.lua'))()
Auras = loadstring(readfile(shared.lrnFolder..'/Misc/Auras.lua'))()

local lplr = Services.Players.LocalPlayer

if ImportData.ClearWorkspaceAndOtherMaps then
    for _, obj in workspace:GetChildren() do
        if Services.Players:GetPlayerFromCharacter(obj) then continue end
        if obj:GetAttribute('_protected') then continue end
        if obj:IsA('Terrain') or obj:IsA('Camera') then continue end
        obj:Destroy()
    end
    MapFolder:ClearAllChildren()

    --[[
    if Services.Players:GetPlayerFromCharacter(obj) then continue end
    if obj:GetAttribute('_protected') then continue end
    if obj:IsA('Terrain') or obj:IsA('Camera') then continue end
    obj:Destroy()
    ]]
end

local MainModel = Instance.new('Model')
MainModel.Name = MapName
MainModel.Parent = MapFolder

local floor = Instance.new("Part")
floor.Anchored = true
floor.Name = 'Floor'
floor.Position = Vector3.new(0, 0, 0)
floor.Material = Enum.Material.Neon
floor.Size = Vector3.new(100, 0.5, 7)
floor.Transparency = 0.95
floor.Color = Color3.fromRGB(255, 255, 255)
floor.Parent = MainModel

local leftFloater = Instance.new("Part")
leftFloater.Anchored = true
leftFloater.Name = 'LeftFloater'
leftFloater.Position = Vector3.new(-20, 8, 0)
leftFloater.Material = Enum.Material.Neon
leftFloater.Size = Vector3.new(15, 0.5, 7)
leftFloater.Transparency = 0.95
leftFloater.Color = Color3.fromRGB(255, 255, 255)
leftFloater.Parent = MainModel

local rightloater = Instance.new("Part")
rightloater.Anchored = true
rightloater.Name = 'RightFloater'
rightloater.Position = Vector3.new(20, 8, 0)
rightloater.Material = Enum.Material.Neon
rightloater.Size = Vector3.new(15, 0.5, 7)
rightloater.Transparency = 0.95
rightloater.Color = Color3.fromRGB(255, 255, 255)
rightloater.Parent = MainModel

local roof = Instance.new("Part")
roof.Anchored = true
roof.Name = 'Roof'
roof.Position = Vector3.new(0, 200.5, 0)
roof.Material = Enum.Material.Neon
roof.Size = Vector3.new(100, 0.5, 7)
roof.Transparency = 0.95
roof.Color = Color3.fromRGB(255, 255, 255)
roof.Parent = MainModel

local leftWall = Instance.new("Part")
leftWall.Anchored = true
leftWall.Material = Enum.Material.Neon
leftWall.Name = 'LeftWall'
leftWall.Position = Vector3.new(-49.75, 100.25, 0)
leftWall.Size = Vector3.new(0.5, 200, 7)
leftWall.Transparency = 0.95
leftWall.Color = Color3.fromRGB(255, 255, 255)
leftWall.Parent = MainModel

local rightWall = Instance.new("Part")
rightWall.Anchored = true
rightWall.Material = Enum.Material.Neon
rightWall.Name = 'RightWall'
rightWall.Position = Vector3.new(49.75, 100.25, 0)
rightWall.Size = Vector3.new(0.5, 200, 7)
rightWall.Transparency = 0.95
rightWall.Color = Color3.fromRGB(255, 255, 255)
rightWall.Parent = MainModel

local spawn = Instance.new('Part')
spawn.Transparency = 1
spawn.Size = Vector3.new(0.5, 0.5, 0.5)
spawn.Position = Vector3.new(-30, 0.5, 0)
spawn.Anchored = true
spawn.Name = 'Spawn'
spawn.CanCollide = false
spawn.Parent = MainModel

local camPart = Instance.new('Part')
camPart.Anchored = true
camPart.Name = 'CamPart'
camPart.Size = Vector3.new(1, 1, 1)
camPart.CFrame = MainModel:GetPivot()
camPart.CanCollide = false
camPart.Transparency = 1
camPart.Parent = MainModel

local eyeBkg = Instance.new('Part')
eyeBkg.Position = MainModel:GetPivot().Position + Vector3.new(0, 0, -40)
eyeBkg.CanCollide = false
eyeBkg.Name = 'EyeBackground'
eyeBkg.Anchored = true
eyeBkg.Size = Vector3.new(60, 60, 0)
eyeBkg.Transparency = 1
eyeBkg.Parent = MainModel

Maid.clean(Services.TweenService:Create(
    eyeBkg,
    TweenInfo.new(1),
    {
        Position = eyeBkg.Position + Vector3.new(0, -70, 0)
    }
)):Play()

local eyeSurface = Instance.new('SurfaceGui')
eyeSurface.Adornee = disclaimerPart
eyeSurface.AlwaysOnTop = false
eyeSurface.Face = Enum.NormalId.Back
eyeSurface.Parent = eyeBkg

local eyeImage = Instance.new('ImageLabel')
eyeImage.Size = UDim2.fromScale(1, 1)
eyeImage.Image = 'rbxassetid://'..Assets.images.end_eye
eyeImage.BackgroundTransparency = 1
eyeImage.Parent = eyeSurface

local function createText(text, pos, color)
    local disclaimerPart = Instance.new('Part')
    disclaimerPart.Position = pos
    disclaimerPart.CanCollide = false
    disclaimerPart.Name = 'Text_'..text
    disclaimerPart.Anchored = true
    disclaimerPart.Size = Vector3.new(10, 5, 0.1)
    disclaimerPart.Transparency = 1
    disclaimerPart.Parent = MainModel
    
    local surfaceGui = Instance.new('SurfaceGui')
    surfaceGui.Adornee = disclaimerPart
    surfaceGui.AlwaysOnTop = true
    surfaceGui.Face = Enum.NormalId.Back
    surfaceGui.Parent = disclaimerPart
    
    local disclaimer = Instance.new('TextLabel')
    disclaimer.Size = UDim2.fromScale(1, 1)
    disclaimer.BackgroundTransparency = 1
    disclaimer.Text = text
    disclaimer.TextColor3 = color or Color3.fromRGB(255, 255, 255)
    disclaimer.TextSize = 90
    disclaimer.Parent = surfaceGui
end

-- createText('hello there '..lplr.DisplayName:lower()..'!!!', Vector3.new(-30, 10, 0))
-- createText('this is a inspired bossfight, but its yet to be finished =)', Vector3.new(-30, 7.5, 0))
-- createText('hi dud', Vector3.new(0, 7.5, 0), Color3.fromRGB(0, 255, 255))

if ImportData.TeleportToSpawn and ImportData.CharacterIdentifier then
    ImportData.CharacterIdentifier.HumanoidRootPart.CFrame = spawn.CFrame * ImportData.SpawnTPOffset
end

if ImportData.BackgroundMusic then
    local soundId = ImportData.BackgroundMusic[1]
    local properties = ImportData.BackgroundMusic[2]

    local bgm = Maid.clean(Instance.new('Sound'))
    bgm.PlaybackSpeed = 1
    bgm.Volume = 1
    bgm.Name = 'BGM'
    bgm.Looped = true
    bgm.Parent = MainModel
    bgm.SoundId = soundId

    for prop, val in properties do
        bgm[prop] = val
    end

    bgm:Play()
end

MainModel.PrimaryPart = floor
MainModel:PivotTo(ImportData.Position)

local bkg = Instance.new("Part")
bkg.Anchored = true
bkg.Name = 'Background'
bkg.Position = Vector3.new(0, 0, -150)
bkg.Material = Enum.Material.Neon
bkg.Size = Vector3.new(2048, 2048, 0)
bkg.Transparency = 0
bkg.Color = Color3.fromRGB(0, 0, 0)
bkg.Parent = MainModel

local bkgAura = Instance.new('Part')
bkgAura.Anchored = true
bkgAura.CanCollide = false
bkgAura.Transparency = 1
bkgAura.Size = Vector3.new(2, 2, 2)
bkgAura.Position = bkg.Position + Vector3.new(0, 0, 20)
bkgAura.Name = 'BackgroundAura'
bkgAura.Parent = bkg
Auras.BackgroundAura:Apply(bkgAura)

CharacterController.new(ImportData.CharacterIdentifier)

shared.lrnShared.MapModels[MainModel.Name] = MainModel

return MainModel