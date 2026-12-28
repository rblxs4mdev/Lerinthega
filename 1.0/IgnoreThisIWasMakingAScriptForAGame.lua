-- Kaizo [world 3] smile

local coreGui = game:GetService('CoreGui')
local playersService = game:GetService('Players')
local runService = game:GetService('RunService')
local replicatedStorage = game:GetService('ReplicatedStorage')

for _, parent in {coreGui, gethui()} do
    for _, windUI in parent:GetChildren() do
        if windUI.Name:lower() == 'windui' then
            windUI:Destroy()
        end
    end
end

local run = function(func)
    func()
end

local lplr = playersService.LocalPlayer

if shared.cleanedObjects then
    if shared.cleanedObjects.onCleanFunctions then
        for _, func in shared.cleanedObjects.onCleanFunctions do
            func()
        end
    end
    for _, obj in shared.cleanedObjects do
        pcall(function() obj:Disconnect() end)
        pcall(function() obj:Disable() end)
        pcall(function() obj:Cancel() end)
        pcall(function() task.cancel(obj) end)
        pcall(function() obj:Destroy() end)
    end
end
shared.cleanedObjects = {}
shared.cleanedObjects.onCleanFunctions = {}

function clean(obj)
    table.insert(shared.cleanedObjects, obj)
    return obj
end

function loop(target, func, yields)
    local function runLoop()
        if type(target) == "table" then
            for index, value in ipairs(target) do 
                func(index, value)
            end
        elseif type(target) == "number" then
            for i = 1, target do
                func(i)
            end
        elseif type(target) == "function" then
            while target() do
                func()
            end
        else
            while target do
                func()
            end
        end
    end
    if yields == true then
        runLoop()
        return nil
    else
        local thread = clean(task.spawn(runLoop))
        return {Break = function() task.cancel(thread) end}
    end
end

function onClean(func)
    table.insert(shared.cleanedObjects.onCleanFunctions, func)
end

local storage = game:FindFirstChild('Storage') or Instance.new('Folder')
storage.Name = 'Storage'
storage.Parent = game

local ESP = {}
ESP.__index = ESP

function ESP.new()
    local self = setmetatable({
        garbagecollection = {},
        Adornee = nil,
        Image = 'rbxassetid://140059199552848',
        Size = 2,
        AlwaysOnTop = true,
        Range = math.huge,
        SizeOffset = 20,
        Visible = true,
        Enabled = true,
        ClipsDescendants = true,
        Destroy = function() end
    }, ESP)

    local bGui = clean(Instance.new("BillboardGui"))
    bGui.Name = "bGui"
    bGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    bGui.Active = true
    bGui.LightInfluence = 1
    bGui.StudsOffset = Vector3.new(0, 2, 0)

    function self:Destroy()
        for _, obj in self.garbagecollection do
            pcall(function() obj:Disconnect() end)
            pcall(function() obj:Destroy() end)
        end
        bGui:Destroy()
    end

    function addGarbage(obj)
        table.insert(self.garbagecollection, obj)
        return obj
    end
    
    local bGuiconstraint = Instance.new("UISizeConstraint")
    bGuiconstraint.Name = "bGuiconstraint"
    bGuiconstraint.MinSize = Vector2.new(900, 900)
    bGuiconstraint.Parent = bGui
    
    local bkgFrame = Instance.new("Frame")
    bkgFrame.Name = "bkgFrame"
    bkgFrame.Size = UDim2.new(1, 0, 1, 0)
    bkgFrame.BorderColor3 = Color3.fromRGB(0, 0, 0)
    bkgFrame.BackgroundTransparency = 0.3
    bkgFrame.BorderSizePixel = 0
    bkgFrame.BackgroundColor3 = Color3.fromRGB(145, 99, 115)
    bkgFrame.Parent = bGui

    Instance.new('UICorner', bkgFrame)
    
    local bkgstroke = Instance.new("UIStroke")
    bkgstroke.Name = "bkgstroke"
    bkgstroke.Color = Color3.fromRGB(98, 66, 80)
    bkgstroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    bkgstroke.Thickness = 1.6
    bkgstroke.BorderStrokePosition = Enum.BorderStrokePosition.Inner
    bkgstroke.Parent = bkgFrame
    
    local ImageLabel = Instance.new("ImageLabel")
    ImageLabel.Size = UDim2.new(1, 0, 1, 0)
    ImageLabel.BorderColor3 = Color3.fromRGB(0, 0, 0)
    ImageLabel.BorderSizePixel = 0
    ImageLabel.BackgroundTransparency = 1
    ImageLabel.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    ImageLabel.Parent = bkgFrame
    
    local blgpadding = Instance.new("UIPadding")
    blgpadding.Name = "blgpadding"
    blgpadding.PaddingTop = UDim.new(0, 2)
    blgpadding.PaddingBottom = UDim.new(0, 2)
    blgpadding.PaddingLeft = UDim.new(0, 2)
    blgpadding.PaddingRight = UDim.new(0, 2)
    blgpadding.Parent = bkgFrame
    
    clean(addGarbage(runService.RenderStepped:Connect(function()
        if self.Adornee then
            bGui.Adornee = self.Adornee
            bGui.Parent = self.Adornee
        end
        if self.Image then
            ImageLabel.Image = self.Image
        end
        if self.ClipsDescendants then
            bGui.ClipsDescendants = self.ClipsDescendants
        end
        if self.AlwaysOnTop then
            bGui.AlwaysOnTop = self.AlwaysOnTop
        end
        if self.Range and self.Adornee and self.Adornee:IsA('BasePart') then
            local character = lplr.Character
            if character and character:FindFirstChild('HumanoidRootPart') then
                local dist = (self.Adornee.Position - character.HumanoidRootPart.Position).Magnitude
                if self.Enabled then
                    bGui.Enabled = dist < self.Range
                    rawset(self, 'Visible', bGui.Enabled)
                else
                    rawset(self, 'Visible', false)
                end
            end
        end
        bGui.Enabled = self.Enabled
        bGui.Size = UDim2.new(self.Size or 2, self.SizeOffset or 20, self.Size or 2, self.SizeOffset or 20)
    end)))

    return self
end

local WindUI = loadstring(game:HttpGet("https://github.com/Footagesus/WindUI/releases/latest/download/main.lua"))()

local Window = WindUI:CreateWindow({
    Title = "Japansploit", -- window title
    Icon = 'rbxassetid://91117119354002', -- lucide icon or "rbxassetid://" or URL. optional
    Author = "by lucklum3n", -- window subtitle. optional
    Folder = "MeLovesJapano", -- folder to save keys and imagez

    ToggleKey = Enum.KeyCode.V,
    Size = UDim2.fromOffset(580, 460), -- window size
    MinSize = Vector2.new(560, 350), -- minimal window size
    MaxSize = Vector2.new(850, 560), -- maximum window size
    Transparent = true, -- window transparency
    Theme = "Rose", -- library theme
    Resizable = true, -- the ability to rezize window
    SideBarWidth = 200, -- sidebar (tabs) width
    HideSearchBar = true, -- hide search bar
    ScrollBarEnabled = false, -- scrollbars that are located to the right of the scroll frame
 
    BackgroundImageTransparency = 0.85, -- background image transparency
    Background = "rbxassetid://82580033240905", -- rbxassetid
})

Window:SetIconSize(35)

local MainTab = Window:Tab({
    Title = "Main",
    Icon = "user",
})
local Visuals = Window:Tab({
    Title = "Visuals",
    Icon = "eye-off",
})
local MiscTab = Window:Tab({
    Title = "Misc",
    Icon = "blocks",
})
local Exploits = Window:Tab({
    Title = "Exploits",
    Icon = "bug",
})

run(function()
    local addedEsp = {}
    local addedConnection

    local function set(tripmine)
        if tripmine.Name == 'Tripmine' then
            local tmEsp = ESP.new()
            tmEsp.Adornee = tripmine
            tmEsp.Range = 80
            tmEsp.AlwaysOnTop = false
            tmEsp.Image = 'rbxassetid://98529968985359'

            table.insert(addedEsp, tmEsp)
        end
    end

    Visuals:Toggle({
        Title = "Highlight Tripmines",
        Flag = "highlight_tripmines",
        Desc = 'Highlight the hidden tripmines in stage 3, only visible within 80 studs',
        Callback = function(state)
            if state then
                loop(workspace.Debris:GetChildren(), function(_, tripmine)
                    set(tripmine)
                end)
                addedConnection = clean(workspace.Debris.ChildAdded:Connect(function(tripmine)
                    set(tripmine)
                end))
            else
                if addedConnection then
                    addedConnection:Disconnect()
                    addedConnection = nil
                end
                for _, hl in addedEsp do
                    hl:Destroy()
                end
                addedEsp = {}
            end
        end
    })
end)

run(function()
    local old
    local connection
    local whitelistConnection

    Visuals:Toggle({
        Title = "GodMode",
        Flag = "godmode",
        Desc = 'I live, therefore, I stay.',
        Callback = function(state)
            if state then
                if not connection then
                    local character = lplr.Character
                    if character and character:FindFirstChild('Humanoid') then
                        connection = clean(character.Humanoid:GetPropertyChangedSignal('Health'):Connect(function()
                            character.Humanoid.Health = 100
                        end))
                    end
                end
                if not whitelistConnection then
                    whitelistConnection = clean(workspace.Killbricks.Barrier.Touched:Connect(function(hit)
                        local target = playersService:GetPlayerFromCharacter(hit.Parent)
                        
                        if target and target == lplr then
                            replicatedStorage.Remotes.Die:FireServer('ExploitCall')
                        end
                    end))
                end
                if not old then
                    old = hookmetamethod(game, '__namecall', function(self, ...)
                        local method = getnamecallmethod()
                        local args = {...}
                        
                        if method == 'FireServer' and self.Name == 'Die' and args[1] ~= 'ExploitCall' then
                            return nil
                        end

                        return old(self, ...)
                    end)
                end
            else
                if old then
                    old = hookmetamethod(game, '__namecall', old)
                    old = nil
                end
                if whitelistConnection then
                    whitelistConnection:Disconnect()
                    whitelistConnection = nil
                end
                if connection then
                    connection:Disconnect()
                    connection = nil
                end
            end
        end
    })
end)

run(function()
    local enabled = false

    Exploits:Toggle({
        Title = "Anti Conveyor",
        Flag = "anti_conveyor",
        Desc = 'Disables conveyors from pushing you noob.',
        Callback = function(state)
            enabled = state
        end
    })

    loop(workspace.Map.Conveyors:GetChildren(), function(_, conveyor)
        if conveyor.Name == 'Conveyor' then
            local old = conveyor.AssemblyLinearVelocity
            clean(runService.RenderStepped:Connect(function()
                if enabled then
                    conveyor.AssemblyLinearVelocity = Vector3.zero
                else
                    conveyor.AssemblyLinearVelocity = old
                end
            end))
        end
    end)
end)

Tab:Button({
    Title = "Bypass Anticheat",
    Callback = function()
        lplr.PlayerScripts.BGonSensor:Destroy()
    end
})