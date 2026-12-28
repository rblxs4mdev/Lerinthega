local LerinthegaCam = {}

local folder = shared.lrnFolder

Services = loadstring(readfile(shared.lrnFolder..'/Misc/Services.lua'))()
Maid = loadstring(readfile(shared.lrnFolder..'/Modules/Maid.lua'))()

function LerinthegaCam:InitCamera(Camera, Map, lplr, opponent)
    Camera.CameraType = Enum.CameraType.Scriptable

    local camPart = Map:WaitForChild('CamPart', 3)
    if not camPart then return end

    local CameraActive = true
    local CameraDistance = 20
    local CameraLerpSpeed = 0.05
    local Specific = nil
    local originalCameraDistance = CameraDistance
    local activeShakes = {}

    local CameraModes = {
        FocusedOnPlayer = function()
            return lplr.Character.HumanoidRootPart.CFrame * CFrame.new(0, 2, 0)
        end,

        FocusedOnOpponent = function()
            return opponent:GetPivot() * CFrame.new(-1.5, 3, 0)
        end,

        Default = function()
            local BaseDistance = 8
            local DistanceMultiplier = 0.8
            local MinDistance = 8
            local CameraHeight

            local playerPosition = lplr.Character.HumanoidRootPart.Position
            local opponentPosition = opponent:GetPivot().Position
            local middle = (playerPosition + opponentPosition) / 2
            local distance = (playerPosition - opponentPosition).Magnitude

            CameraHeight = (distance / 8) + 1

            CameraDistance = math.max(MinDistance, BaseDistance + distance * DistanceMultiplier)

            return CFrame.new(middle + Vector3.new(0, CameraHeight, 0))
        end
    }

    local CurrentCameraMode = 'FocusedOnPlayer'

    Maid.clean(Services.RunService.Heartbeat:Connect(function()
        if not CameraModes[CurrentCameraMode] then return end

        local target = Specific or CameraModes[CurrentCameraMode]()

        local camPosition = CFrame.new(target.Position)
        camPart.CFrame = camPart.CFrame:Lerp(camPosition, CameraLerpSpeed)

        if CameraActive then
            local totalShake = Vector3.zero

            for i = #activeShakes, 1, -1 do
                local shakeData = activeShakes[i]
                local elapsed = tick() - shakeData.start
                local settings = shakeData.settings
                local fadein = settings.fadein or 0
                local duration = settings.duration or 1
                local fadeout = settings.fadeout or 0
                local strength = settings.intensity or 1

                if elapsed < fadein and fadein > 0 then
                    strength *= elapsed / fadein
                elseif elapsed > duration then
                    local fadeElapsed = elapsed - duration
                    if fadeElapsed >= fadeout then
                        table.remove(activeShakes, i)
                        strength = 0
                    elseif fadeout > 0 then
                        strength *= 1 - fadeElapsed / fadeout
                    end
                end

                if strength > 0 then
                    totalShake += Vector3.new(
                        (math.random() - 0.5) * strength,
                        (math.random() - 0.5) * strength,
                        (math.random() - 0.5) * strength
                    )
                end
            end

            Camera.CFrame = camPart.CFrame * CFrame.new(0, 0, CameraDistance) * CFrame.new(totalShake) * CFrame.new(
                math.cos(tick() * 0.5) * 4,
                math.sin(tick() * 1) * 2,
                math.sin(tick() * 0.5) * 2
            )
        end
    end))

    local funcs = {
        SetCameraMode = function(self, mode)
            CurrentCameraMode = mode
        end,

        SetCameraDistance = function(self, num)
            CameraDistance = num
        end,

        ResetCameraDistance = function()
            CameraDistance = originalCameraDistance
        end,

        FocusOnSpecific = function(self, obj)
            Specific = obj
        end,

        Shake = function(self, tbl)
            table.insert(activeShakes, {
                settings = tbl,
                start = tick()
            })
        end
    }

    shared.lrnShared.LerinthegaCam.Shake = funcs.Shake
    shared.lrnShared.LerinthegaCam.SetCameraMode = funcs.SetCameraMode
    shared.lrnShared.LerinthegaCam.FocusOnSpecific = funcs.FocusOnSpecific

    return funcs
end

return LerinthegaCam