local Session = shared.Session

local LerinthegaClass = {}
LerinthegaClass.__index = LerinthegaClass

Services = loadstring(readfile(shared.lrnFolder..'/Misc/Services.lua'))()
Maid = loadstring(readfile(shared.lrnFolder..'/Modules/Maid.lua'))()
Assets = loadstring(readfile(shared.lrnFolder..'/Misc/Assets.lua'))()
Auras = loadstring(readfile(shared.lrnFolder..'/Misc/Auras.lua'))()
AudioPlayer = loadstring(readfile(shared.lrnFolder..'/Misc/AudioPlayer.lua'))()
Rainbow = loadstring(readfile(shared.lrnFolder..'/Misc/Rainbow.lua'))()
Flash = loadstring(readfile(shared.lrnFolder..'/Guis/Flash.lua'))(shared.lrnShared.MainGui)

function LerinthegaClass.new()
    return setmetatable({
        _initialized = false,
        Parent = nil,
        OnMap = nil,
        Size = Vector2.new(0, 0),
        Origin = Vector2.new(0, 0),
        AnimationSignatures = {},
        hostile = true,
        flipped = false,
        direction = 'Left',
        position = Vector3.zero,
        vulnerable = {
            hasforcefield = true
        },
        object = nil,
        health = 100
    }, LerinthegaClass)
end

function LerinthegaClass:InitLerin()
    if self._initialized then return end
    self._initialized = true

    local lplr = Services.Players.LocalPlayer
    local character = lplr.Character
    local humanoid = character.Humanoid
    local root = character.HumanoidRootPart

    self._sizeorigin = Vector3.new(self.Size.X, self.Size.Y, 0.1)

    local lerinModel = Maid.clean(Instance.new('Model'))
    lerinModel.Name = 'Lerinthega'
    lerinModel.Parent = self.Parent

    local lerinMain = Instance.new('Part')
    lerinMain.Name = 'MainPart'
    lerinMain.Transparency = 1
    lerinMain.CanCollide = false
    lerinMain.Anchored = true
    lerinMain.Position = Vector3.new(self.Origin.X, self.Origin.Y, 0)
    lerinMain.Size = self._sizeorigin
    lerinMain.Parent = lerinModel
    
    Auras.LerinthegaAura:Apply(lerinMain)

    lerinModel.PrimaryPart = lerinMain
    
    local lerinHitbox = Instance.new('Part')
    lerinHitbox.Transparency = 1
    lerinHitbox.Name = 'Hitbox'
    lerinHitbox.CanCollide = false
    lerinHitbox.Position = lerinMain.Position
    lerinHitbox.Size = lerinMain.Size + Vector3.new(
        self.HitboxSize.X,
        self.HitboxSize.Y,
        0
    )
    lerinHitbox.Color = Color3.fromRGB(255, 0, 0)
    lerinHitbox.Parent = lerinMain

    Maid.clean(Services.RunService.RenderStepped:Connect(function()
        lerinHitbox.CFrame = lerinMain.CFrame
    end))
    
    local lerinSurfaceGui = Instance.new("SurfaceGui")
    lerinSurfaceGui.Name = "SpriteGui"
    lerinSurfaceGui.Adornee = lerinMain
    lerinSurfaceGui.Face = Enum.NormalId.Back
    lerinSurfaceGui.AlwaysOnTop = true
    lerinSurfaceGui.LightInfluence = 0
    lerinSurfaceGui.SizingMode = Enum.SurfaceGuiSizingMode.PixelsPerStud
    lerinSurfaceGui.PixelsPerStud = 50
    lerinSurfaceGui.Parent = lerinMain
    
    local lerinImage = Instance.new("ImageLabel")
    lerinImage.Name = "Sprite"
    lerinImage.AnchorPoint = Vector2.new(0.5, 0.5)
    lerinImage.Position = UDim2.fromScale(0.5, 0.5)
    lerinImage.Size = UDim2.fromScale(1, 1)
    lerinImage.BackgroundTransparency = 1
    lerinImage.ImageColor3 = Color3.fromRGB(0, 0, 0)
    lerinImage.ImageTransparency = 0
    lerinImage.ScaleType = Enum.ScaleType.Stretch
    lerinImage.ResampleMode = Enum.ResamplerMode.Pixelated
    lerinImage.Parent = lerinSurfaceGui

    local baseLerinSize = lerinImage.Size
    
    local function setLrnAsset(asset)
        lerinImage.Image = 'rbxassetid://' .. asset
    end

    Maid.clean(Services.RunService.RenderStepped:Connect(function()
        for _, part in workspace:GetPartBoundsInBox(lerinHitbox.CFrame, lerinHitbox.Size) do
            if self.hostile and Services.Players:GetPlayerFromCharacter(part.Parent) then
                local humanoid = part.Parent:FindFirstChild("Humanoid")

                if humanoid then
                    humanoid.Health = 0
                end
            end
        end
    end))

    local CurrentAnimation = 'idle'
    local oldAnimation
    local frameTime = 0.1
    local lastFrame = 0
    local animLoop = true
    local animFrame = 0
    
    Maid.clean(Services.RunService.Heartbeat:Connect(function()
        if oldAnimation ~= CurrentAnimation then
            animFrame = 0
            oldAnimation = CurrentAnimation
    
            local frames = Assets.sprites.lrn[CurrentAnimation]

            if not frames then return end

            setLrnAsset(frames[1])
    
            animFrame = 1
            lastFrame = tick()
            return
        end
    
        if tick() - lastFrame < frameTime then return end
    
        lastFrame = tick()
    
        local frames = Assets.sprites.lrn[CurrentAnimation]

        if not frames then return end
    
        if animFrame < #frames then
            animFrame += 1
        elseif animLoop then
            animFrame = 1
        else
            return
        end
    
        setLrnAsset(frames[animFrame])
    end))

    for asset in Assets.sprites.lrn do
        self.AnimationSignatures[asset] = function(tbl)
            tbl = tbl or {}

            frameTime = tbl.frametime or 0.1
            lastFrame = 0

            animLoop = if tbl.animloop == nil then true else tbl.animloop

            if tbl.size then
                lerinMain.Size = tbl.size + self._sizeorigin
            end

            CurrentAnimation = asset
        end
    end

    function self:Flip(direction)
        direction = string.lower(direction)
    
        local state = direction == "left"
    
        if self.flipped == state then return end
    
        self.flipped = state
    
        local size = lerinImage.AbsoluteSize
    
        if state then
            self.direction = 'left'
            lerinImage.ImageRectOffset = Vector2.new(size.X, 0)
            lerinImage.ImageRectSize = Vector2.new(-size.X, size.Y)
        else
            self.direction = 'right'
            lerinImage.ImageRectOffset = Vector2.new(0, 0)
            lerinImage.ImageRectSize = Vector2.new(0, 0)
        end
    end

    function self:Teleport(position)
        AudioPlayer:Play('rbxassetid://'..Assets.sounds.lrn.teleport)
        lerinImage.ImageTransparency = 1
        local flash = lerinImage:Clone()
        flash.Name = 'TeleportFlash'
        flash.ImageTransparency = 0
        flash.Size = baseLerinSize + UDim2.new(0, 0, 0, 600)
        flash.Parent = lerinImage.Parent
        task.wait(0.025)
        flash.Size = baseLerinSize + UDim2.new(0, 400, 0, -250)
        task.wait(0.015)
        lerinMain.Position = position + Vector3.new(0, self.Origin.Y, 0)
        task.wait(0.015)
        flash.Size = baseLerinSize + UDim2.new(0, 0, 0, 600)
        task.wait(0.05)
        flash.Size = baseLerinSize + UDim2.new(0, 400, 0, -250)
        task.wait(0.02)
        flash:Destroy()
        lerinImage.ImageTransparency = 0
    end

    function self:Step(step)
        if not step then return end
        step = step / 100
        lerinMain.Position += Vector3.new(step, 0, 0)
    end

    function self:PlayerIsAtOnFloor()
        return Services.Players.LocalPlayer.Character.HumanoidRootPart.Position.X < self.OnMap.Floor.Position.X and 'left' or 'right'
    end

    function self:ReverseDirection(direction)
        return direction == 'left' and 'right' or 'left'
    end

    Maid.clean(Services.RunService.RenderStepped:Connect(function()
        self.position = lerinMain.Position
    end))

    local footstepMod = 0

    function self:WalkTo(position, step)
        local finished = false
        local wrapper = {
            andThen = function(self, func)
                repeat task.wait() until finished
                if func then
                    func()
                end
            end
        }
        task.spawn(function()
            step = step or 6
            step *= 3
            local direction = self.position.X < position.X and 'right' or 'left'

            self:Flip('left')

            if direction == 'left' then
                step = -step
            end

            self.AnimationSignatures[direction == 'left' and 'walk_1' or 'walk_back_1']({
                animloop = true,
                frametime = 0.1,
                size = Vector3.new(0, 0, 0)
            })
            
             Maid.loop(function() return (math.floor(self.position.X) - math.floor(position.X)) ~= 0 end, function()
                footstepMod += 1
                if footstepMod == 1 or footstepMod % 60 == 0 and Session == shared.Session then
                    AudioPlayer:Play('rbxassetid://'..Assets.sounds.lrn.step)
                end
                self:Step(step)
                task.wait()
            end, true)

            task.wait(0.01)

            self.AnimationSignatures.idle({
                animloop = true,
                frametime = 0.1,
                size = Vector3.new(0, 0, 0)
            })

            self:Flip(direction)

            finished = true
        end)
        return wrapper
    end
    
    function self:InitHealth(maxHealth)
        local health = Instance.new('NumberValue')
        health.Value = maxHealth
        health.Name = 'Health'
        health.Parent = lerinModel

        local healthBkg = Instance.new("Frame")
        healthBkg.Name = "healthBkg"
        healthBkg.AnchorPoint = Vector2.new(0.5, 0.5)
        healthBkg.Size = UDim2.new(0.7, 0, 0.7, 0)
        healthBkg.BorderColor3 = Color3.fromRGB(0, 0, 0)
        healthBkg.Position = UDim2.new(0.5, 0, -0.1, 0)
        healthBkg.BorderSizePixel = 0
        healthBkg.ZIndex = 400
        healthBkg.BackgroundColor3 = Color3.fromRGB(0, 0, 0)

        Maid.clean(Services.TweenService:Create(
            healthBkg,
            TweenInfo.new(1),
            {Position = UDim2.new(0.5, 0, 0.15, 0)}
        )):Play()
        
        local healthBkgStroke1 = Instance.new("UIStroke")
        healthBkgStroke1.Name = "healthBkgStroke1"
        healthBkgStroke1.Color = Color3.fromRGB(255, 255, 255)
        healthBkgStroke1.LineJoinMode = Enum.LineJoinMode.Miter
        healthBkgStroke1.Thickness = 2
        healthBkgStroke1.ZIndex = 500
        healthBkgStroke1.Parent = healthBkg
        
        local healthBkgiUIAspect = Instance.new("UIAspectRatioConstraint")
        healthBkgiUIAspect.Name = "healthBkgiUIAspect"
        healthBkgiUIAspect.AspectRatio = 34
        healthBkgiUIAspect.Parent = healthBkg
        
        local healthBar = Instance.new("Frame")
        healthBar.Name = "healthBar"
        healthBar.Size = UDim2.new(1, 0, 1, 0)
        healthBar.BorderColor3 = Color3.fromRGB(0, 0, 0)
        healthBar.BorderSizePixel = 0
        healthBar.ZIndex = 500
        healthBar.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
        healthBar.Parent = healthBkg
        
        local healthBkgStroke2 = Instance.new("UIStroke")
        healthBkgStroke2.Name = "healthBkgStroke2"
        healthBkgStroke2.ZIndex = 3
        healthBkgStroke2.LineJoinMode = Enum.LineJoinMode.Miter
        healthBkgStroke2.Thickness = 4
        healthBkgStroke2.Parent = healthBkg

        local nameTag = Instance.new("TextLabel")
        nameTag.Size = UDim2.new(0.1, 0, 0.1, 0)
        nameTag.BorderColor3 = Color3.fromRGB(0, 0, 0)
        nameTag.BackgroundTransparency = 1
        nameTag.Position = UDim2.new(0, 0, -0.9, 0)
        nameTag.BorderSizePixel = 0
        nameTag.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
        nameTag.FontSize = Enum.FontSize.Size24
        nameTag.TextStrokeTransparency = 0
        nameTag.TextSize = 20
        nameTag.TextColor3 = Color3.fromRGB(255, 255, 255)
        nameTag.Text = "LERINTHEGA"
        nameTag.Font = Enum.Font.Arcade
        nameTag.TextXAlignment = Enum.TextXAlignment.Left
        nameTag.Parent = healthBkg
        
        healthBkg.Parent = shared.lrnShared.HigherMainGui

        local oldHealthVal = health.Value
        local baseHealthbarSize = healthBar.Size

        Maid.clean(health:GetPropertyChangedSignal('Value'):Connect(function()
            if health.Value < oldHealthVal then
                AudioPlayer:Play('rbxassetid://'..Assets.sounds.lrn.hurt)

                local currentHealthVal = health.Value
                oldHealthVal = health.Value
                healthBar.BackgroundColor3 = Color3.fromRGB(255, 100, 100)
                shared.lrnShared.LerinthegaCam:Shake({
                    fadein = 0,
                    fadeout = 0.3,
                    duration = 0,
                    intensity = 1
                })
                if currentHealthVal == health.Value then
                    Maid.clean(Services.TweenService:Create(
                        healthBar,
                        TweenInfo.new(1, Enum.EasingStyle.Quint, Enum.EasingDirection.Out),
                        {Size = baseHealthbarSize - UDim2.new(health.Value / maxHealth, 0, 0, 0)}
                    )):Play()
                    Maid.clean(Services.TweenService:Create(
                        healthBar,
                        TweenInfo.new(1),
                        {BackgroundColor3 = Color3.fromRGB(255, 255, 255)}
                    )):Play()
                end
            end
        end))

        function self:TakeDamage(amount)
            if (
                self.vulnerable.hasforcefield
            ) then
                healthBar.BackgroundColor3 = Color3.fromRGB(150, 150, 150)
                Maid.clean(Services.TweenService:Create(
                    healthBar,
                    TweenInfo.new(1),
                    {BackgroundColor3 = Color3.fromRGB(255, 255, 255)}
                )):Play()
                AudioPlayer:Play('rbxassetid://'..Assets.sounds.lrn.failed_hurt)
                return
            end
            health.Value -= amount
        end
    end

    self.Moves = {
        ['swordattack'] = function()
            local savedPos = lerinMain.Position
            self.AnimationSignatures.big_spell_cast_1({
                animloop = false,
                frametime = 0.1,
                size = Vector3.new(1.1, 0, 0)
            })
            Maid.loop(60, function()
                lerinMain.Position = lerinMain.Position:Lerp(
                    savedPos + Vector3.new(0, 30, 0),
                    0.05
                )
                task.wait()
            end)

            task.wait(0.5)

            shared.lrnShared.LerinthegaCam:SetCameraMode('FocusedOnOpponent')

            local function newSword()
                local sword = Instance.new("MeshPart")
                sword.Name = "sword"
                sword.Color = Color3.fromRGB(255, 89, 89)
                sword.Material = Enum.Material.Neon
                sword.Transparency = 1
                sword.Size = Vector3.new(4, 0, 0)
                sword.CastShadow = false
                sword.DoubleSided = true
                sword.CanCollide = false
                sword.Anchored = true
                sword.MeshId = 'rbxasset://fonts/sword.mesh'
                sword.CFrame = CFrame.new(lerinMain.Position) * CFrame.new(0, -10, 0)
                sword.Parent = lerinMain
                
                Maid.clean(Services.TweenService:Create(
                    sword,
                    TweenInfo.new(1, Enum.EasingStyle.Elastic, Enum.EasingDirection.Out),
                    {
                        Size = Vector3.new(2, 2, 2),
                        Transparency = 0.4
                    }
                )):Play()

                Maid.loop(true, function()
                    sword.CFrame = CFrame.new(
                        sword.Position,
                        root.Position
                    ) * CFrame.Angles(
                        math.rad(-180),
                        math.rad(0),
                        math.rad(90)
                    )
                    sword.Color = Rainbow.new(6, 2)
                    task.wait()
                end)
                return sword
            end

            newSword()
        end,
        ['lazerblast'] = function()
            local blastStartSizeX = 1
            local blastStartSizeY = 1
            local blastSizeX = 150
            local blastSizeY = 6

            self.AnimationSignatures.spell_misc_1({
                animloop = false,
                frametime = 0.08,
                size = Vector3.new(0, 0, 0)
            })

            shared.lrnShared.LerinthegaCam:Shake({
                fadein = 0.4,
                fadeout = 0,
                duration = 0.2,
                intensity = 5
            })

            local blastIndicator = Instance.new("Part")
            blastIndicator.BottomSurface = Enum.SurfaceType.Smooth
            blastIndicator.Transparency = 1
            blastIndicator.CanCollide = false
            blastIndicator.Anchored = true
            blastIndicator.TopSurface = Enum.SurfaceType.Smooth
            blastIndicator.Color = Color3.fromRGB(255, 50, 50)
            blastIndicator.Material = Enum.Material.Neon
            blastIndicator.Size = Vector3.new(blastSizeX, 0, 0)
            blastIndicator.Parent = lerinMain

            local blastIndicatorMesh = Instance.new("SpecialMesh")
            blastIndicatorMesh.VertexColor = Vector3.new(0, 0, 0)
            blastIndicatorMesh.MeshType = Enum.MeshType.Sphere
            blastIndicatorMesh.Parent = blastIndicator

            Maid.clean(Services.TweenService:Create(
                blastIndicator,
                TweenInfo.new(0.3),
                {
                    Size = Vector3.new(blastSizeX, blastSizeY, 0),
                    Transparency = 0.8
                }
            )):Play()

            task.delay(0.5, function()
                Maid.clean(Services.TweenService:Create(
                    blastIndicator,
                    TweenInfo.new(0.12),
                    {
                        Size = Vector3.new(blastSizeX, 0, 0),
                        Transparency = 1
                    }
                )):Play()
            end)

            Maid.clean(Services.RunService.RenderStepped:Connect(function()
                pcall(function()
                    blastIndicator.CFrame = CFrame.new(Vector3.new(
                        lerinMain.Position.X - (blastIndicator.Size.X / 2),
                        lerinMain.Position.Y,
                        lerinMain.Position.Z
                    ))
                end)
            end))

            task.wait(0.6)

            blastIndicator:Destroy()

            shared.lrnShared.LerinthegaCam:Shake({
                fadein = 0,
                fadeout = 1,
                duration = 0,
                intensity = 4
            })

            Flash:DoFlash({
                duration = 1,
                transparency = 0.5
            })

            self.AnimationSignatures.spell_focus_1({
                animloop = false,
                frametime = 0.08,
                size = Vector3.new(0.3, 0, 0)
            })
            
            task.delay(0.6, function()
                self.AnimationSignatures.idle({
                    animloop = true,
                    frametime = 0.08,
                    size = Vector3.new(0, 0, 0)
                })
            end)

            AudioPlayer:Play('rbxassetid://'..Assets.sounds.lrn.lazer_start, {
                Volume = 3
            })

            AudioPlayer:Play('rbxassetid://'..Assets.sounds.lrn.lazer_blast, {
                Volume = 1
            })

            local blast = Instance.new("Part")
            blast.BottomSurface = Enum.SurfaceType.Smooth
            blast.Transparency = 0.2
            blast.CanCollide = false
            blast.Anchored = true
            blast.TopSurface = Enum.SurfaceType.Smooth
            blast.Color = Color3.fromRGB(140, 84, 209)
            blast.Material = Enum.Material.Neon
            blast.Size = Vector3.new(blastSizeX, blastSizeY, 0)
            blast.Parent = lerinMain

            Maid.clean(Services.RunService.RenderStepped:Connect(function()
                blast.Color = Rainbow.new(8)
            end))

            local blastMesh = Instance.new("SpecialMesh")
            blastMesh.VertexColor = Vector3.new(0, 0, 0)
            blastMesh.MeshType = Enum.MeshType.Sphere
            blastMesh.Parent = blast

            Maid.clean(Services.RunService.RenderStepped:Connect(function()
                pcall(function()
                    blast.CFrame = CFrame.new(Vector3.new(
                        lerinMain.Position.X - (blast.Size.X / 2),
                        lerinMain.Position.Y,
                        lerinMain.Position.Z
                    ))
                end)
            end))

            blast.Size = Vector3.new(blastStartSizeX, blastStartSizeY, 0)

            local blastAfterEffects = blast:Clone()
            blastAfterEffects.Transparency = 0.7
            blastAfterEffects.Size = Vector3.new(blastSizeX, blastSizeY + 20, 0)
            blastAfterEffects.Parent = blast.Parent

            local blastAfterEffects2 = blast:Clone()
            blastAfterEffects2.Transparency = 0.8
            blastAfterEffects2.Size = Vector3.new(blastSizeX, blastSizeY + 40, 0)
            blastAfterEffects2.Parent = blast.Parent

            Maid.clean(Services.RunService.RenderStepped:Connect(function()
                blastAfterEffects.Color = Rainbow.new(8)
            end))

            Maid.clean(Services.RunService.RenderStepped:Connect(function()
                blastAfterEffects2.Color = Rainbow.new(8)
            end))

            Maid.clean(Services.RunService.RenderStepped:Connect(function()
                pcall(function()
                    blastAfterEffects2.CFrame = CFrame.new(Vector3.new(
                        lerinMain.Position.X - (blastAfterEffects2.Size.X / 2),
                        lerinMain.Position.Y,
                        lerinMain.Position.Z
                    ))
                end)
            end))

            Maid.clean(Services.RunService.RenderStepped:Connect(function()
                pcall(function()
                    blastAfterEffects.CFrame = CFrame.new(Vector3.new(
                        lerinMain.Position.X - (blastAfterEffects.Size.X / 2),
                        lerinMain.Position.Y,
                        lerinMain.Position.Z
                    ))
                end)
            end))

            local function createHollow(tbl)
                local hollowCircle = Instance.new("MeshPart")
                hollowCircle.Name = "hollowCircle"
                hollowCircle.CanCollide = false
                hollowCircle.MeshId = 'rbxassetid://138598134183995'
                hollowCircle.Anchored = true
                hollowCircle.Transparency = 0.3
                hollowCircle.Material = Enum.Material.Neon
                hollowCircle.CFrame = CFrame.new(tbl.Position) * CFrame.Angles(
                    math.rad(0),
                    math.rad(0),
                    math.rad(90)
                )
                hollowCircle.Size = Vector3.new(tbl.Size.X, 800, tbl.Size.Y)
                hollowCircle.Parent = lerinMain
                return hollowCircle
            end

            local hollow1 = createHollow({
                Size = Vector2.new(12, 12),
                Position = blast.Position + Vector3.new(-30, 4, 0)
            })
            local hollow2 = createHollow({
                Size = Vector2.new(9, 9),
                Position = blast.Position + Vector3.new(-5, 4, 0)
            })
            local hollow3 = createHollow({
                Size = Vector2.new(7, 7),
                Position = blast.Position + Vector3.new(12, 4, 0)
            })

            Maid.clean(Services.TweenService:Create(
                hollow1,
                TweenInfo.new(0.4, Enum.EasingStyle.Quint, Enum.EasingDirection.In),
                {Size = Vector3.new(0, 800, 0)}
            )):Play()

            Maid.clean(Services.TweenService:Create(
                hollow2,
                TweenInfo.new(0.6, Enum.EasingStyle.Quint, Enum.EasingDirection.In),
                {Size = Vector3.new(0, 800, 0)}
            )):Play()

            Maid.clean(Services.TweenService:Create(
                hollow3,
                TweenInfo.new(0.8, Enum.EasingStyle.Quint, Enum.EasingDirection.In),
                {Size = Vector3.new(0, 800, 0)}
            )):Play()

            Maid.clean(Services.TweenService:Create(
                blastAfterEffects2,
                TweenInfo.new(1.5, Enum.EasingStyle.Quint, Enum.EasingDirection.In),
                {Size = Vector3.new(blastSizeX, 0, 0)}
            )):Play()

            Maid.clean(Services.TweenService:Create(
                blastAfterEffects2,
                TweenInfo.new(1.5),
                {Transparency = 1}
            )):Play()

            Maid.clean(Services.TweenService:Create(
                blastAfterEffects,
                TweenInfo.new(0.7, Enum.EasingStyle.Quint, Enum.EasingDirection.In),
                {Size = Vector3.new(blastSizeX, 0, 0)}
            )):Play()

            Maid.clean(Services.TweenService:Create(
                blastAfterEffects,
                TweenInfo.new(0.9),
                {Transparency = 1}
            )):Play()

            Maid.clean(Services.TweenService:Create(
                blast,
                TweenInfo.new(0.05),
                {Size = Vector3.new(blastSizeX, blastSizeY, 0)}
            )):Play()

            task.wait(0.05)

            Maid.clean(Services.TweenService:Create(
                blast,
                TweenInfo.new(0.5, Enum.EasingStyle.Quint, Enum.EasingDirection.In),
                {Size = Vector3.new(blastSizeX, 0, 0)}
            )):Play()

            pcall(function() Services.Debris:AddItem(blast, 2) end)
            pcall(function() Services.Debris:AddItem(blastAfterEffects, 2) end)
            pcall(function() Services.Debris:AddItem(blastAfterEffects2, 2) end)
            pcall(function() Services.Debris:AddItem(hollow1, 2) end)
            pcall(function() Services.Debris:AddItem(hollow2, 2) end)
            pcall(function() Services.Debris:AddItem(hollow3, 2) end)

            task.wait(1)
        end,
        ['cherrythrowing'] = function()
            local function throwCherry()
                self.AnimationSignatures.spell_cast_1({
                    animloop = false,
                    frametime = 0.02,
                    size = Vector3.new(4.5, 0, 0)
                })

                local cherryBeforeEffect = lerinMain:Clone()
                cherryBeforeEffect.Position = Vector3.new(lerinMain.Position.X - 2.5, lerinMain.Position.Y + 1, 0)
                cherryBeforeEffect.Size = Vector3.new(0, 0, 0.5)
                cherryBeforeEffect.Name = 'CherryBeforeEffect'
                cherryBeforeEffect.SpriteGui.Sprite.ImageColor3 = Color3.fromRGB(0, 0, 0)
                cherryBeforeEffect.Hitbox:Destroy() 
                cherryBeforeEffect.Parent = lerinMain
                cherryBeforeEffect.SpriteGui.ClipsDescendants = false
                cherryBeforeEffect.SpriteGui.Sprite.Image = 'rbxassetid://'..Assets.images.circle
                
                Maid.loop(cherryBeforeEffect:GetDescendants(), function(_, particle)
                    for _, obj in cherryBeforeEffect:GetDescendants() do
                        if obj:IsA('ParticleEmitter') or obj:IsA('BasePart') then
                            obj:Destroy()
                        end
                    end 
                end)

                Maid.clean(Services.TweenService:Create(
                    cherryBeforeEffect,
                    TweenInfo.new(0.1),
                    {Size = Vector3.new(7, 7, 0.5)}
                )):Play()

                task.wait(0.1)

                Maid.clean(Services.TweenService:Create(
                    cherryBeforeEffect,
                    TweenInfo.new(0.6, Enum.EasingStyle.Quint, Enum.EasingDirection.In),
                    {Size = Vector3.new(0, 0, 0.5)}
                )):Play()

                shared.lrnShared.LerinthegaCam:Shake({
                    fadein = 0.6,
                    fadeout = 0,
                    duration = 0,
                    intensity = 1
                })
                
                task.wait(0.6)

                local cherryAfterEffectFlash = cherryBeforeEffect:Clone()
                cherryAfterEffectFlash.SpriteGui.Sprite.ImageColor3 = Color3.fromRGB(255, 255, 255)
                cherryAfterEffectFlash.SpriteGui.Sprite.ImageTransparency = 0.3
                cherryAfterEffectFlash.Name = 'CherryAfterEffectFlash'
                cherryAfterEffectFlash.Parent = lerinMain
                cherryBeforeEffect:Destroy()

                Services.Debris:AddItem(cherryAfterEffectFlash, 1)

                Maid.clean(Services.TweenService:Create(
                    cherryAfterEffectFlash,
                    TweenInfo.new(1),
                    {Size = Vector3.new(60, 60, 0.5)}
                )):Play()

                Maid.clean(Services.TweenService:Create(
                    cherryAfterEffectFlash.SpriteGui.Sprite,
                    TweenInfo.new(1),
                    {ImageTransparency = 1}
                )):Play()

                Flash:DoFlash({
                    transparency = 0.7,
                    duration = 0.5
                })

                shared.lrnShared.LerinthegaCam:Shake({
                    fadein = 0,
                    fadeout = 1,
                    duration = 0,
                    intensity = 1
                })

                AudioPlayer:Play('rbxassetid://'..Assets.sounds.lrn.cherry_throw)

                local cherry = Instance.new('Part')
                cherry.Name = 'Cherry'
                cherry.Transparency = 1
                cherry.CanCollide = false
                cherry.Anchored = true
                cherry.Position = Vector3.new(lerinMain.Position.X, lerinMain.Position.Y + 1, 0)
                cherry.Size = Vector3.new(10, 10.5, 0.5)
                cherry.Parent = lerinModel

                Services.Debris:AddItem(cherry, 8)

                local basePos = cherry.Position

                cherry.Position += Vector3.new(self.direction == 'left' and -8 or 8, 0, 0)

                Auras.CherryAura:Apply(cherry, Color3.fromRGB(255, 0, 0))
                
                local surfaceGui = Instance.new("SurfaceGui")
                surfaceGui.Name = "SpriteGui"
                surfaceGui.ClipsDescendants = true
                surfaceGui.Adornee = cherry
                surfaceGui.Face = Enum.NormalId.Back
                surfaceGui.AlwaysOnTop = true
                surfaceGui.LightInfluence = 500
                surfaceGui.SizingMode = Enum.SurfaceGuiSizingMode.PixelsPerStud
                surfaceGui.PixelsPerStud = 50
                surfaceGui.Parent = cherry
                
                local image = Instance.new("ImageLabel")
                image.Name = "Sprite"
                image.AnchorPoint = Vector2.new(0.5, 0.5)
                image.Position = UDim2.fromScale(0.5, 0.5)
                image.Size = UDim2.fromScale(1, 1)
                image.BackgroundTransparency = 1
                image.Image = 'rbxassetid://' .. Assets.images.cherry
                image.ImageTransparency = 0
                image.ImageColor3 = Color3.fromRGB(255, 50, 50)
                image.ScaleType = Enum.ScaleType.Stretch
                image.ResampleMode = Enum.ResamplerMode.Pixelated
                image.Parent = surfaceGui
                
                local frameWidth = 21
                local frameHeight = 24
                
                image.ImageRectSize = Vector2.new(frameWidth, frameHeight)
                
                task.spawn(function()
                    local frame = 0
                
                    Maid.loop(image.Parent, function()
                        image.ImageRectOffset = Vector2.new(frame * frameWidth, 0)
                        frame = (frame + 1) % 2
                        task.wait(0.35)
                    end)
                end)

                local bounceTick = 1.5
                local rotateMult = 3
                local x = 0
                local baseSpeed = Random.new():NextNumber(0.08, 0.15) + 0.15
                local bounceHeight = math.random(14, 20)
                local bounceSpeed = Random.new():NextNumber(0.005, 0.01) + 0.02

                local speed = baseSpeed

                local throwDirection = self.direction

                local justBounced = false

                local stopPlayingBounceSoundAndShake = false
                task.delay(5, function()
                    stopPlayingBounceSoundAndShake = true
                end)
                
                Maid.clean(Services.RunService.Heartbeat:Connect(function()
                    local bounceY = math.abs(math.cos(bounceTick) * bounceHeight)
                    bounceTick += bounceSpeed

                    if bounceY < 0.1 then
                        rotateMult = 20
                        speed = baseSpeed + 0.05
                        justBounced = true
                    else
                        rotateMult = math.lerp(rotateMult, 1, 0.01)
                        speed = math.lerp(speed, baseSpeed,  0.006)
                        if justBounced then
                            if not stopPlayingBounceSoundAndShake then
                                shared.lrnShared.LerinthegaCam:Shake({
                                    fadein = 0,
                                    fadeout = 0.3,
                                    duration = 0,
                                    intensity = 1
                                })
                                AudioPlayer:Play('rbxassetid://'..Assets.sounds.lrn.cherry_bounce)
                            end
                            justBounced = false
                        end
                    end

                    if throwDirection == 'left' then
                        x -= speed
                    else
                        x += speed
                    end

                    cherry.Rotation += Vector3.new(0, 0, (0.1 * rotateMult))

                    cherry.Position = basePos + Vector3.new(x, bounceY, 0)
                end))

                task.wait(0.3)

                self.AnimationSignatures.idle({
                    animloop = true,
                    frametime = 0.1,
                    size = Vector3.new(0, 0, 0)
                })

                task.wait(0.1)
            end

            throwCherry()
        end
    }

    function self:InitMove(move)
        self.Moves[move]()
    end

    self.object = lerinModel
end

return LerinthegaClass