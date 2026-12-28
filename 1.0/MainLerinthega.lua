if shared.DeveloperScriptInit then return end
shared.DeveloperScriptInit = true

shared.lrnFolder = 'Lerinthega'

-- Due to poor lack of coding skills, no iq with the thinking skills of an toddler,
-- I had to create this so I can fix certain bugs. I need help... : )
shared.Session = loadstring(readfile(shared.lrnFolder..'/Misc/Hash.lua'))()
task.wait(0.05)

shared.DeveloperScriptInit = false

shared.lrnShared = {}
shared.lrnShared.MapModels = {}
shared.lrnShared.LerinthegaCam = {}
shared.lrnShared.LerinthegaCam.SetCameraMode = function() end
shared.lrnShared.LerinthegaCam.FocusOnSpecific = function() end
shared.lrnShared.LerinthegaCam.Shake = function() end

Maid = loadstring(readfile(shared.lrnFolder..'/Modules/Maid.lua'))()
LerinthegaCam = loadstring(readfile(shared.lrnFolder..'/CameraScripts/LerinthegaCam.lua'))()
Services = loadstring(readfile(shared.lrnFolder..'/Misc/Services.lua'))()

Maid:CleanupAndStart()

local loadingHint = Maid.clean(Instance.new('Hint'))
loadingHint:SetAttribute('_protected', true)
loadingHint.Text = 'LOADING / LOADING / LOADING (please wait!)'
loadingHint.Parent = workspace

local MainGui = Maid.clean(Instance.new('ScreenGui'))
MainGui.IgnoreGuiInset = true
MainGui.Name = 'MainGui'
MainGui.Parent = Services.Players.LocalPlayer.PlayerGui
shared.lrnShared.MainGui = MainGui

local HigherMainGui = Instance.new("ScreenGui")
HigherMainGui.Name = "HigherMainGui"
HigherMainGui.DisplayOrder = 500
HigherMainGui.IgnoreGuiInset = true
HigherMainGui.Parent = MainGui
shared.lrnShared.HigherMainGui = HigherMainGui

LerinthegaClass = loadstring(readfile(shared.lrnFolder..'/Modules/LerinthegaClass.lua'))()
CinematicBars = loadstring(readfile(shared.lrnFolder..'/Guis/CinematicBars.lua'))()

local MapFolder = Maid.clean(Instance.new('Folder'))
MapFolder:SetAttribute("_protected", true)
MapFolder.Name = 'MapFolder'
MapFolder.Parent = workspace

function ImportMap(map, settings)
    local suc, res = pcall(function()
        return readfile(shared.lrnFolder..'/Maps/'..map..'.lua')
    end)

    if suc and (res and res ~= '') then
        local mapFunction, compileError = loadstring(res)
        
        if not mapFunction then
            warn("Syntax error in map script: " .. tostring(compileError))
            return nil
        end
        
        local runSuc, runRes = pcall(mapFunction, settings)
        
        if not runSuc then
            local _time = 1
            local hint = Maid.clean(Instance.new('Hint'))
            hint:SetAttribute("_protected", true)
            hint.Text = 'Failed to load map ('..map..') : '..runRes..' (1/30)'
            hint.Parent = workspace
            Maid.loop(function()
                task.wait(1)
                _time += 1
                hint.Text = 'Failed to load map ('..map..') : '..runRes..' ('.._time..'/30)'
            end)
            Services.Debris:AddItem(hint, 30)
            return nil
        end
        
        return runRes
    end
end

local lplr = Services.Players.LocalPlayer
local character = lplr.Character
local humanoid = character.Humanoid
local hrp = character.HumanoidRootPart

local Camera = workspace.CurrentCamera

local function InitLerinthegaBossfight()
    local Map = ImportMap('BossMap', {
        Position = CFrame.new(0, 0, 0),
        TeleportToSpawn = true,
        SpawnTPOffset = CFrame.new(0, 3, 0) * CFrame.Angles(0, math.rad(-90), 0),
        ClearWorkspaceAndOtherMaps = true,
        CharacterIdentifier = character,
        BackgroundMusic = {'rbxassetid://'..Assets.music.bgm, {
            Volume = 1.7,--1.7,
            PlaybackSpeed = 1
        }}
    })

    local fightText = Instance.new("TextLabel")
    fightText.Name = "fightText"
    fightText.AnchorPoint = Vector2.new(0, 0.5)
    fightText.Size = UDim2.new(1, 0, 0.2, 0)
    fightText.BorderColor3 = Color3.fromRGB(0, 0, 0)
    fightText.BackgroundTransparency = 1
    fightText.Position = UDim2.new(0, 0, 0.5, 0)
    fightText.BorderSizePixel = 0
    fightText.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    fightText.FontSize = Enum.FontSize.Size14
    fightText.TextStrokeTransparency = 0
    fightText.TextSize = 14
    fightText.TextColor3 = Color3.fromRGB(255, 255, 255)
    fightText.Text = "FIGHT!!"
    fightText.TextWrapped = true
    fightText.TextWrap = true
    fightText.Font = Enum.Font.Arcade
    fightText.TextScaled = true
    fightText.Parent = shared.lrnShared.MainGui

    task.spawn(function()
        for i = 1, 4 do
            task.wait(0.2)
            fightText.Visible = not fightText.Visible
        end
        fightText:Destroy()
    end)
    
    local Lerinthega = LerinthegaClass.new()
    Lerinthega.Size = Vector2.new(4.5, 7)
    Lerinthega.HitboxSize = Vector2.new(3, 5.5)
    Lerinthega.Origin = Vector2.new(0, 3.2, 0)
    Lerinthega.OnMap = Map
    Lerinthega.Parent = Map
    Lerinthega:InitLerin()

    local LerinCamera = LerinthegaCam:InitCamera(Camera, Map, lplr, Lerinthega.object)

    Lerinthega.AnimationSignatures.idle({
        animloop = true,
        frametime = 0.1,
        size = Vector3.new(0, 0, 0)
    })

    Lerinthega:Flip('Left')

    LerinCamera:SetCameraMode('Default')

    local function teleport(pos)
        Lerinthega:Teleport(pos)
        Flash:DoFlash({
            transparency = 0.6,
            duration = 0.4
        })
        LerinCamera:Shake({
            fadein = 0,
            duration = 0.03,
            intensity = 2,
            fadeout = 0.1
        })
    end

    local function teleportToSideEnd(direction)
        teleport(direction == 'right' and Vector3.new(40, 0, 0) or Vector3.new(-40, 0, 0))
    end

    local function introAttack()
        CinematicBars:Toggle(true)
        Lerinthega:InitHealth(100)
        teleportToSideEnd('right')

        task.wait(0.6)

        local function SwordAttack()
            teleport(Vector3.new(0, 0, 0))
            Lerinthega:InitMove('swordattack')
        end

        local function CherryAttack()
            Maid.loop(4, function()
                Lerinthega:InitMove('cherrythrowing')
                task.wait(0)
            end, true)
        end

        local function BlastAttack()
            teleportToSideEnd('right')
            Lerinthega:Flip('left')
            Lerinthega:InitMove('lazerblast')
        end

        CherryAttack()

        Lerinthega:WalkTo(Lerinthega.position + Vector3.new(-4, 0, 0)):andThen(function()
            teleportToSideEnd('left')

            Lerinthega:WalkTo(Lerinthega.position + Vector3.new(2, 0, 0)):andThen(function()
                BlastAttack()

                Lerinthega:WalkTo(Lerinthega.position + Vector3.new(-7, 0, 0)):andThen(function()
                    SmashAttack()
                end)
            end)
        end)
    end

    local function initIntro()
        task.wait(0.5)
        introAttack()
    end

    initIntro()
end

InitLerinthegaBossfight()

loadingHint:Destroy()