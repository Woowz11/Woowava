local WExplorer = require("Explorer")
local Try = require("TryCatch")

local WCompiler = {}

WCompiler.Test = function()
	Try(function()
		print("kaka")
	end):Catch(function(e)
		error("Произошла ошибка при компиляции!\n" .. e)
	end)
end

return WCompiler