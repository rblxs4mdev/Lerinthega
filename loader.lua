local oldReadFile = getgenv().readfile
makefolder('Lerinthega')
getgenv().readfile = function(file)
    file = file:sub(11, #file)
    local contents = game:HttpGet('https://raw.githubusercontent.com/rblxs4mdev/Lerinthega/refs/heads/main/1.0/'..file, true)
    writefile('Lerinthega/'..file, contents)
    return oldReadFile('Lerinthega/'..file)
end
loadstring(game:HttpGet('https://raw.githubusercontent.com/rblxs4mdev/Lerinthega/refs/heads/main/1.0/MainLerinthega.lua', true))()
