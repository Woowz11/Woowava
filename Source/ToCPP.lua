local Try = require("TryCatch")
local File = require("File")

local M = {}

M.Start = function(Path, OutPath, DebugMode)
	File.WriteFile(OutPath, M.FromWoowava(File.ReadFile(Path), DebugMode))
end

M.FromWoowava = function(WoowavaCode, DebugMode)
	return Try(function()
		print("Начало компиляции: Woowava -> CPP")
	
		local Tokens = require("Tokenization").FromWoowava(WoowavaCode, DebugMode)

		print("Успешно скомпилировано: Woowava -> CPP")
		return WoowavaCode
	end):Catch(function(e)
		error("Не получилось скомпилировать: Woowava -> CPP!\n" .. e)
	end)
end

return M