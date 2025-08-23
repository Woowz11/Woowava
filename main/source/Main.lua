local script_dir = debug.getinfo(1, "S").source:sub(2):match("(.+)[/\\]") script_dir = script_dir or "./" package.path = script_dir .. "/?.lua;" .. package.path -- Используется для верной работы require

local WCompiler = require("Compiler")

WCompiler.Test()