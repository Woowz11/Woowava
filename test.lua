-- main.lua
-- подключаем модуль
local math_utils = require("test2")

local x = 5
local y = 10

print("Сумма:", math_utils.add(x, y))        -- Сумма: 15
print("Произведение:", math_utils.multiply(x, y))  -- Произведение: 50

io.stdin:read("*l")