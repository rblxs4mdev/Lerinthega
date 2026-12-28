local AudioPlayer = {}

Services = loadstring(readfile(shared.lrnFolder..'/Misc/Services.lua'))()
Maid = loadstring(readfile(shared.lrnFolder..'/Modules/Maid.lua'))()

function AudioPlayer:Play(soundId, properties)
    local sound = Services.SoundService:FindFirstChild(soundId) and Services.SoundService:FindFirstChild(soundId):Clone() or Maid.clean(Instance.new('Sound'))
    sound:Stop()
    sound.TimePosition = 0
    sound.SoundId = soundId
    sound.Volume = 1
    sound.Name = soundId
    sound.Looped = false
    sound.Parent = Services.SoundService

    if properties then
        for prop, val in properties do
            sound[prop] = val
        end
    end

    sound:Play()
end

return AudioPlayer