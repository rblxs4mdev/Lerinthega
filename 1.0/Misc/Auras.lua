local Auras = {}

Assets = loadstring(readfile(shared.lrnFolder..'/Misc/Assets.lua'))()

Auras.LerinthegaAura = {}
Auras.CherryAura = {}
Auras.BackgroundAura = {}
Auras.SwordTrail = {}

function Auras.SwordTrail:Apply(obj)
    local swordtrail = Instance.new("Folder")
    swordtrail.Name = "swordtrail"
    
    local NewTrail = Instance.new("Trail")
    NewTrail.Name = "NewTrail"
    NewTrail.Color = ColorSequence.new(Color3.fromRGB(255, 37, 17))
    NewTrail.WidthScale = NumberSequence.new({NumberSequenceKeypoint.new(0, 0), NumberSequenceKeypoint.new(0.202067, 1), NumberSequenceKeypoint.new(1, 1)})
    NewTrail.Transparency = NumberSequence.new(0)
    NewTrail.Lifetime = 0.1
    NewTrail.Texture = "http://www.roblox.com/asset/?id=6091329339"
    NewTrail.Parent = swordtrail
    
    local NewTrail2 = Instance.new("Trail")
    NewTrail2.Name = "NewTrail2"
    NewTrail2.Color = ColorSequence.new(Color3.fromRGB(141, 11, 7))
    NewTrail2.WidthScale = NumberSequence.new({NumberSequenceKeypoint.new(0, 0), NumberSequenceKeypoint.new(0.202067, 1), NumberSequenceKeypoint.new(1, 1)})
    NewTrail2.Transparency = NumberSequence.new(0)
    NewTrail2.Lifetime = 0.15
    NewTrail2.Texture = "http://www.roblox.com/asset/?id=2443461141"
    NewTrail2.Parent = swordtrail
    
    local T1 = Instance.new("Attachment")
    T1.Name = "T1"
    T1.WorldSecondaryAxis = Vector3.new(-2.607445148683496e-09, 1, 2.9429907044686843e-07)
    T1.WorldOrientation = Vector3.new(0.00001686209361650981, 0.0000015869699154791306, 1.4939607240194164e-07)
    T1.CFrame = CFrame.new(-0.3812417984008789, 0.2502000331878662, -0.32802915573120117, 1, -2.607445148683496e-09, 2.7697851123775763e-08, 2.607453364333878e-09, 1, -2.9429907044686843e-07, -2.7697851123775763e-08, 2.9429907044686843e-07, 1)
    T1.WorldPosition = Vector3.new(-0.3812417984008789, 0.2502000331878662, -0.32802915573120117)
    T1.Axis = Vector3.new(1, 2.607453364333878e-09, -2.7697851123775763e-08)
    T1.Rotation = Vector3.new(0.00001686209361650981, 0.0000015869699154791306, 1.4939560344373604e-07)
    T1.WorldCFrame = CFrame.new(-0.3812417984008789, 0.2502000331878662, -0.32802915573120117, 1, -2.607445148683496e-09, 2.7697851123775763e-08, 2.607453364333878e-09, 1, -2.9429907044686843e-07, -2.7697851123775763e-08, 2.9429907044686843e-07, 1)
    T1.SecondaryAxis = Vector3.new(-2.607445148683496e-09, 1, 2.9429907044686843e-07)
    T1.Position = Vector3.new(-0.3812417984008789, 0.2502000331878662, -0.32802915573120117)
    T1.Orientation = Vector3.new(0.00001686209361650981, 0.0000015869699154791306, 1.4939607240194164e-07)
    T1.WorldAxis = Vector3.new(1, 2.607453364333878e-09, -2.7697851123775763e-08)
    T1.Parent = swordtrail
    
    local T2 = Instance.new("Attachment")
    T2.Name = "T2"
    T2.WorldSecondaryAxis = Vector3.new(-1.5299898015186386e-09, 1, 6.929207074790611e-07)
    T2.WorldOrientation = Vector3.new(0.0000397014337067958, 0.000003796342525674845, 8.766459558273709e-08)
    T2.CFrame = CFrame.new(-0.05321502685546875, 4.909152030944824, -0.07773137092590332, 1, -1.5299898015186386e-09, 6.625867854381795e-08, 1.530035764751858e-09, 1, -6.929207074790611e-07, -6.625867854381795e-08, 6.929207074790611e-07, 1)
    T2.WorldPosition = Vector3.new(-0.05321502685546875, 4.909152030944824, -0.07773137092590332)
    T2.Axis = Vector3.new(1, 1.530035764751858e-09, -6.625867854381795e-08)
    T2.Rotation = Vector3.new(0.0000397014337067958, 0.000003796342525674845, 8.766195236376007e-08)
    T2.WorldCFrame = CFrame.new(-0.05321502685546875, 4.909152030944824, -0.07773137092590332, 1, -1.5299898015186386e-09, 6.625867854381795e-08, 1.530035764751858e-09, 1, -6.929207074790611e-07, -6.625867854381795e-08, 6.929207074790611e-07, 1)
    T2.SecondaryAxis = Vector3.new(-1.5299898015186386e-09, 1, 6.929207074790611e-07)
    T2.Position = Vector3.new(-0.05321502685546875, 4.909152030944824, -0.07773137092590332)
    T2.Orientation = Vector3.new(0.0000397014337067958, 0.000003796342525674845, 8.766459558273709e-08)
    T2.WorldAxis = Vector3.new(1, 1.530035764751858e-09, -6.625867854381795e-08)
    T2.Parent = swordtrail
    
    local TT1 = Instance.new("Attachment")
    TT1.Name = "TT1"
    TT1.WorldSecondaryAxis = Vector3.new(1.934925997204573e-09, 1, 0.0000010394086302767391)
    TT1.WorldOrientation = Vector3.new(0.00005955372398602776, 0.00000569145640838542, -1.1085717233072501e-07)
    TT1.CFrame = CFrame.new(-0.053214073181152344, 0.7189242839813232, -0.11038023233413696, 1, 1.934925997204573e-09, 9.933465605627134e-08, -1.9348227464632828e-09, 1, -0.0000010394086302767391, -9.933465605627134e-08, 0.0000010394086302767391, 1)
    TT1.WorldPosition = Vector3.new(-0.053214073181152344, 0.7189242839813232, -0.11038023233413696)
    TT1.Axis = Vector3.new(1, -1.9348227464632828e-09, -9.933465605627134e-08)
    TT1.Rotation = Vector3.new(0.00005955372398602776, 0.00000569145640838542, -1.1086309115171389e-07)
    TT1.WorldCFrame = CFrame.new(-0.053214073181152344, 0.7189242839813232, -0.11038023233413696, 1, 1.934925997204573e-09, 9.933465605627134e-08, -1.9348227464632828e-09, 1, -0.0000010394086302767391, -9.933465605627134e-08, 0.0000010394086302767391, 1)
    TT1.SecondaryAxis = Vector3.new(1.934925997204573e-09, 1, 0.0000010394086302767391)
    TT1.Position = Vector3.new(-0.053214073181152344, 0.7189242839813232, -0.11038023233413696)
    TT1.Orientation = Vector3.new(0.00005955372398602776, 0.00000569145640838542, -1.1085717233072501e-07)
    TT1.WorldAxis = Vector3.new(1, -1.9348227464632828e-09, -9.933465605627134e-08)
    TT1.Parent = swordtrail
    
    local TT2 = Instance.new("Attachment")
    TT2.Name = "TT2"
    TT2.WorldSecondaryAxis = Vector3.new(6.44940933991478e-10, 1, 3.4645717050807434e-07)
    TT2.WorldOrientation = Vector3.new(0.00001985053313546814, 0.0000018970841892951285, -3.6951735893353543e-08)
    TT2.CFrame = CFrame.new(0.012320518493652344, 4.676265716552734, 0.03407257795333862, 1, 6.44940933991478e-10, 3.311036778086418e-08, -6.449294431831731e-10, 1, -3.4645717050807434e-07, -3.311036778086418e-08, 3.4645717050807434e-07, 1)
    TT2.WorldPosition = Vector3.new(0.012320518493652344, 4.676265716552734, 0.03407257795333862)
    TT2.Axis = Vector3.new(1, -6.449294431831731e-10, -3.311036778086418e-08)
    TT2.Rotation = Vector3.new(0.00001985053313546814, 0.0000018970841892951285, -3.695239314538412e-08)
    TT2.WorldCFrame = CFrame.new(0.012320518493652344, 4.676265716552734, 0.03407257795333862, 1, 6.44940933991478e-10, 3.311036778086418e-08, -6.449294431831731e-10, 1, -3.4645717050807434e-07, -3.311036778086418e-08, 3.4645717050807434e-07, 1)
    TT2.SecondaryAxis = Vector3.new(6.44940933991478e-10, 1, 3.4645717050807434e-07)
    TT2.Position = Vector3.new(0.012320518493652344, 4.676265716552734, 0.03407257795333862)
    TT2.Orientation = Vector3.new(0.00001985053313546814, 0.0000018970841892951285, -3.6951735893353543e-08)
    TT2.WorldAxis = Vector3.new(1, -6.449294431831731e-10, -3.311036778086418e-08)
    TT2.Parent = swordtrail
    
    NewTrail.Attachment0 = T1
    NewTrail.Attachment1 = T2
    
    NewTrail2.Attachment0 = TT1
    NewTrail2.Attachment1 = TT2
    
    for _, v in swordtrail do
        v.Parent = obj
    end

    swordtrail:Destroy()
end

function Auras.BackgroundAura:Apply(obj)
    local ParticleEmitter = Instance.new("ParticleEmitter")
    ParticleEmitter.LightInfluence = 1
    ParticleEmitter.Lifetime = NumberRange.new(1, 1)
    ParticleEmitter.Size = NumberSequence.new(
        50,
        0
    )
    ParticleEmitter.Transparency = NumberSequence.new(
        0.95, 1
    )
    ParticleEmitter.Speed = NumberRange.new(2, 5)
    ParticleEmitter.RotSpeed = NumberRange.new(-90, 90)
    ParticleEmitter.Rate = 100
    ParticleEmitter.LockedToPart = true
    ParticleEmitter.Color = ColorSequence.new(
        Color3.fromRGB(255, 255, 255)
    )
    ParticleEmitter.Texture = "rbxassetid://"..Assets.images.auras.lrn.block_aura
    ParticleEmitter.Rotation = NumberRange.new(-180, 180)
    ParticleEmitter.Orientation = Enum.ParticleOrientation.FacingCameraWorldUp
    ParticleEmitter.Squash = NumberSequence.new(
        30,
        20
    )
    ParticleEmitter.Parent = obj
    return ParticleEmitter
end

function Auras.CherryAura:Apply(obj, color)
    color = color or Color3.fromRGB(255, 255, 255)

    local Aura = Instance.new("ParticleEmitter")
    Aura.Name = "Aura"
    Aura.Lifetime = NumberRange.new(1, 1)
    Aura.LightEmission = 100
    Aura.Color = ColorSequence.new(color)
    Aura.Speed = NumberRange.new(0, 0)
    Aura.Brightness = 2
    Aura.LockedToPart = true
    Aura.Size = NumberSequence.new(1.3124996, 2)
    Aura.RotSpeed = NumberRange.new(360, 360)
    Aura.Rate = 200
    Aura.Texture = "rbxassetid://"..Assets.images.auras.cherry.aura1
    Aura.Rotation = NumberRange.new(79, 79)
    
    Aura.Parent = obj

    return Aura
end

function Auras.LerinthegaAura:Apply(obj, color)
    color = color or Color3.fromRGB(255, 255, 255)

    local ParticleEmitter = Instance.new("ParticleEmitter")
    ParticleEmitter.LightInfluence = 1
    ParticleEmitter.Size = NumberSequence.new(1, 2)
    ParticleEmitter.Speed = NumberRange.new(0, 0)
    ParticleEmitter.RotSpeed = NumberRange.new(-90, 90)
    ParticleEmitter.Rate = 54
    ParticleEmitter.LockedToPart = true
    ParticleEmitter.Color = ColorSequence.new(color)
    ParticleEmitter.Texture = "rbxassetid://"..Assets.images.auras.lrn.block_aura
    ParticleEmitter.Rotation = NumberRange.new(54, 54)
    ParticleEmitter.Orientation = Enum.ParticleOrientation.FacingCameraWorldUp
    
    ParticleEmitter.Parent = obj

    if true then
        --return
    end

    ParticleEmitter:Destroy()

    local Attachment = Instance.new("Attachment")
    Attachment.Name = "AuraAttachment"
    Attachment.Parent = obj

    local Aura = Instance.new("ParticleEmitter")
    Aura.Name = "Aura"
    Aura.Lifetime = NumberRange.new(0.8, 0.8)
    Aura.FlipbookLayout = Enum.ParticleFlipbookLayout.Grid8x8
    Aura.SpreadAngle = Vector2.new(360, -360)
    Aura.LockedToPart = true
    Aura.Transparency = NumberSequence.new(0, 1)
    Aura.LightEmission = 60
    Aura.Color = ColorSequence.new(color)
    Aura.VelocitySpread = 900
    Aura.Speed = NumberRange.new(3, 3)
    Aura.Brightness = 2
    Aura.Size = NumberSequence.new(6, 0)
    Aura.Acceleration = Vector3.new(0, 10, 0)
    Aura.Rate = 30
    Aura.Texture = "rbxassetid://"..Assets.images.auras.lrn.aura1
    Aura.FlipbookMode = Enum.ParticleFlipbookMode.OneShot
    Aura.Rotation = NumberRange.new(-90, -90)
    Aura.Orientation = Enum.ParticleOrientation.VelocityParallel
    Aura.Parent = Attachment

    local Aura1 = Instance.new("ParticleEmitter")
    Aura1.Name = "Aura"
    Aura1.Lifetime = NumberRange.new(0.8, 0.8)
    Aura1.FlipbookLayout = Enum.ParticleFlipbookLayout.Grid8x8
    Aura1.SpreadAngle = Vector2.new(360, -360)
    Aura1.LockedToPart = true
    Aura1.Transparency = NumberSequence.new(0.3625, 1)
    Aura1.Color = ColorSequence.new(Color3.fromRGB(0, 0, 0))
    Aura1.Drag = 2
    Aura1.VelocitySpread = 900
    Aura1.Speed = NumberRange.new(7, 7)
    Aura1.Brightness = 2
    Aura1.ZOffset = -1
    Aura1.Size = NumberSequence.new(2.1875, 0)
    Aura1.Acceleration = Vector3.new(0, 0, 5)
    Aura1.Rate = 100
    Aura1.Texture = "rbxassetid://"..Assets.images.auras.lrn.aura2
    Aura1.FlipbookMode = Enum.ParticleFlipbookMode.OneShot
    Aura1.Rotation = NumberRange.new(-90, -90)
    Aura1.Orientation = Enum.ParticleOrientation.VelocityParallel
    Aura1.Parent = Attachment

    if false then
        local energy2 = Instance.new("ParticleEmitter")
        energy2.Name = "energy2"
        energy2.Lifetime = NumberRange.new(3, 3)
        energy2.SpreadAngle = Vector2.new(35, -35)
        energy2.LockedToPart = true
        energy2.Transparency = NumberSequence.new({
            NumberSequenceKeypoint.new(0, 1),
            NumberSequenceKeypoint.new(0.0945626, 0),
            NumberSequenceKeypoint.new(1, 1)
        })
        energy2.Color = ColorSequence.new(Color3.fromRGB(0, 0, 0))
        energy2.VelocitySpread = 900
        energy2.Speed = NumberRange.new(0.001, 0.001)
        energy2.Brightness = 2
        energy2.Size = NumberSequence.new(9, 0)
        energy2.RotSpeed = NumberRange.new(300, 300)
        energy2.Rate = 15
        energy2.Texture = "rbxassetid://"..Assets.images.auras.lrn.energy1
        energy2.Rotation = NumberRange.new(-360, 360)
        energy2.Orientation = Enum.ParticleOrientation.VelocityPerpendicular
        energy2.Parent = Attachment
    
        local energy = Instance.new("ParticleEmitter")
        energy.Name = "energy"
        energy.Lifetime = NumberRange.new(3, 3)
        energy.SpreadAngle = Vector2.new(35, -35)
        energy.LockedToPart = true
        energy.Transparency = NumberSequence.new({
            NumberSequenceKeypoint.new(0, 1),
            NumberSequenceKeypoint.new(0.0945626, 0),
            NumberSequenceKeypoint.new(1, 1)
        })
        energy.LightEmission = 1
        energy.Color = ColorSequence.new(color)
        energy.VelocitySpread = 999
        energy.Speed = NumberRange.new(0.001, 0.001)
        energy.Brightness = 2
        energy.Size = NumberSequence.new(10., 0)
        energy.RotSpeed = NumberRange.new(300, 300)
        energy.Rate = 7
        energy.Texture = "rbxassetid://"..Assets.images.auras.lrn.energy2
        energy.Rotation = NumberRange.new(-360, 360)
        energy.Orientation = Enum.ParticleOrientation.VelocityPerpendicular
        energy.Parent = Attachment
    end

    local Sparkle = Instance.new("ParticleEmitter")
    Sparkle.Name = "Sparkle"
    Sparkle.Lifetime = NumberRange.new(3, 3)
    Sparkle.SpreadAngle = Vector2.new(360, -360)
    Sparkle.Transparency = NumberSequence.new(0, 1)
    Sparkle.LightEmission = 1
    Sparkle.Drag = 1
    Sparkle.VelocitySpread = 999
    Sparkle.Speed = NumberRange.new(6, 6)
    Sparkle.Brightness = 2
    Sparkle.Size = NumberSequence.new(0.2)
    Sparkle.Acceleration = Vector3.new(0, 1, 0)
    Sparkle.RotSpeed = NumberRange.new(500, 500)
    Sparkle.Rate = 55
    Sparkle.Texture = "rbxassetid://"..Assets.images.auras.lrn.sparkle
    Sparkle.Rotation = NumberRange.new(-360, 360)
    Sparkle.Parent = Attachment

    return Attachment
end

return Auras