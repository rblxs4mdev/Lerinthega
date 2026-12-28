local Services = setmetatable({}, {
    __index = function(self, key)
        self[key] = game:GetService(key)
        return self[key]
    end
})

return Services