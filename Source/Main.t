C = terralib.includec("stdio.h")

local t = {}  -- динамическая таблица Lua

t[1] = 42
t[2] = "hello"
t[3] = {a = 1, b = 2}

terra main(argc : int, argv : &rawstring)
	C.printf(t[2])
end

terralib.saveobj("wov.exe", { main = main })