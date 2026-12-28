local badexecutormoment = true
if badexectormoment then
  return tostring(math.random(10000, 1000000))
else
  return string.gsub(string.rep(".", math.random(8, 32)), ".", function() return string.format("%x", math.random(0, 15)) end)
end
