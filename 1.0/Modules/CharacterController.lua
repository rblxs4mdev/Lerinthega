local CharacterController = {}
CharacterController.__index = CharacterController

Services = loadstring(readfile(shared.lrnFolder..'/Misc/Services.lua'))()
Maid = loadstring(readfile(shared.lrnFolder..'/Modules/Maid.lua'))()

local lplr = Services.Players.LocalPlayer
local character = lplr.Character or lplr.CharacterAdded:Wait()
local humanoid = character:WaitForChild('Humanoid')
local root = character:WaitForChild('HumanoidRootPart')

ControlModule = require(lplr.PlayerScripts.PlayerModule.ControlModule)

local oldMovingDirection = 'Right'
local function getMovingDirection()
    local moveVector = ControlModule:GetMoveVector()
    if not moveVector then return 'None' end

    local directions = {
        [Vector3.new(0, 0, 0)] = 'None',
        [Vector3.new(0, 0, -1)] = 'Front',
        [Vector3.new(0, 0, 1)] = 'Back',
        [Vector3.new(-1, 0, 0)] = 'Left',
        [Vector3.new(1, 0, 0)] = 'Right',
        [Vector3.new(-1, 0, -1)] = 'Left',
        [Vector3.new(1, 0, -1)] = 'Right',
        [Vector3.new(1, 0, 1)] = 'Right',
        [Vector3.new(-1, 0, 1)] = 'Left',
        [Vector3.new(1, 0, 1)] = 'Right',
        [Vector3.new(-1, 0, 1)] = 'Left',
    }

    if oldMovingDirection ~= directions[moveVector] and directions[moveVector] == 'Left' or directions[moveVector] == 'Right' then
        oldMovingDirection = directions[moveVector]
    end

    return oldMovingDirection
end

function CharacterController.new(character)
    local bodyVelocity = Maid.clean(Instance.new('BodyVelocity'))
    bodyVelocity.P = 7
    bodyVelocity.MaxForce = Vector3.new(0, 0, math.huge)
    bodyVelocity.Velocity = Vector3.new(0, 0, 0)
    bodyVelocity.Parent = character.HumanoidRootPart

    humanoid.WalkSpeed = 30
    
    Maid.clean(Services.RunService.Heartbeat:Connect(function(deltaTime)
        local currentCFrame = root.CFrame
        local targetAngle = getMovingDirection():find('Left') and math.rad(90) or getMovingDirection():find('Right') and math.rad(-90) or 0
        local targetCFrame = CFrame.new(root.Position) * CFrame.Angles(0, targetAngle, 0)
        root.CFrame = currentCFrame:lerp(targetCFrame, 1 - math.exp(-5 * deltaTime))
    end))
end

return CharacterController