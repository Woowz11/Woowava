local Try = require("TryCatch")

local M = {}

M.FromWoowava = function(WoowavaCode, DebugMode)
	return Try(function()
		print("Начало токенизации")
	
		local Result = M.Tokenization(WoowavaCode)
	
		if DebugMode then print(require("String").FromTable(Result)) end
	
		print("Успешно токенезировано")
		return Result
	end):Catch(function(e)
		error("Не получилось токенезировать!\n" .. e)
	end)
end

M.Tokenization = function(Code)
	local Result = {}
	
	Result["Version"] = "Woowava " .. require("Info").Version
	
	local Token = {}
	
	-- Токенизация Woowava кода
	
	
	Result["Token"] = Token
	
	return Result
end

return M