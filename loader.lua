getgenv().readfile = function(file)
  return game:HttpGet('https://raw.githubusercontent.com/rblxs4mdev/Lerinthega/refs/heads/main/1.0/'..file)
end
loadstring(game:HttpGet('https://raw.githubusercontent.com/rblxs4mdev/Lerinthega/refs/heads/main/1.0/MainLerinthega.lua', true))()
