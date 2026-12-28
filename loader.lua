getgenv().readfile = function(file)
  return game:HttpGet('https://raw.githubusercontent.com/rblxs4mdev/Lerinthega/refs/heads/main/1.0/'..file)
end
getgenv().loadfile = function(file)
  return function()
    return loadstring(getgenv().readfile(file))()
  end
end
loadstring(game:HttpGet('https://raw.githubusercontent.com/rblxs4mdev/Lerinthega/refs/heads/main/1.0/MainLerinthega.lua', true))()
