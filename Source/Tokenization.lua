local Try = require("TryCatch")

local M = {}

M.FromWoowava = function(WoowavaCode, DebugMode)
	return Try(function()
		print("Начало токенизации")
	
		local Result = {}
	
		table.insert(Result, "HELLO NIGA")
	
		if DebugMode then print(require("String").FromTable(Result)) end
	
		print("Успешно токенезировано")
		return Result
	end):Catch(function(e)
		error("Не получилось токенезировать!\n" .. e)
	end)
end

return M