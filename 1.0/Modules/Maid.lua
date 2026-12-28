local Maiden = {}

function Maiden:CleanupAndStart()
    if shared.cleanedObjects then
        for _, obj in shared.cleanedObjects do
            pcall(function() obj:Disconnect() end)
            pcall(function() obj:Disable() end)
            pcall(function() obj:Cancel() end)
            pcall(function() task.cancel(obj) end)
            pcall(function() obj:Destroy() end)
        end
    end
    shared.cleanedObjects = {}
end

function Maiden.clean(obj)
    table.insert(shared.cleanedObjects, obj)
    return obj
end

function Maiden.loop(target, func, yields)
    local function runLoop()
        if type(target) == "table" then
            for index, value in ipairs(target) do 
                func(index, value)
                task.wait()
            end
        elseif type(target) == "number" then
            for i = 1, target do
                func(i)
                task.wait()
            end
        elseif type(target) == "function" then
            while target() do
                func()
                task.wait()
            end
        else
            while target do
                func()
                task.wait()
            end
        end
    end

    if yields == true then
        runLoop()
        return nil
    else
        local thread = Maiden.clean(task.spawn(runLoop))
        return {Break = function() task.cancel(thread) end}
    end
end

return Maiden