local MaidClass = {}

function MaidClass:CleanupAndStart()
    if shared.cleanedObjects then
        for _, obj in shared.cleanedObjects do
            pcall(function() obj:Destroy() end)
            pcall(function() obj:Disconnect() end)
            pcall(function() obj:Disable() end)
            pcall(function() obj:Cancel() end)
            pcall(function() task.cancel(obj) end)
        end
    end
    shared.cleanedObjects = {}
end

function MaidClass.clean(obj)
    table.insert(shared.cleanedObjects, obj)
    return obj
end

function MaidClass.loop(func)
    local thread = MaidClass.clean(task.spawn(function() 
        while true do 
            func() 
            task.wait()
        end 
    end))
    return {Break = function() task.cancel(thread) end}
end

return MaidClass
