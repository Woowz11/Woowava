local Try = require("TryCatch")
local U = require("L_utf8")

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
	Code = Code:gsub("[\n\r]", "\\n")

	local Result = {}
	
	Result["Version"] = "Woowava " .. require("Info").Version
	
	local Token = {}
	
	-- Токенизация Woowava кода	
	local Error = {}
	
	local Current = nil
	local Buffer = ""
	
	function Start(C)
		Current = "OTHER"
		Buffer = Buffer .. C
		End(C)
	end
	
	function Continue(C)
		Buffer = Buffer .. C
	end
	
	function End(C)
		if Current == nil then error("Неизвестный Current в End('" .. tostring(C) .. "')!") end
		
		table.insert(Token, {Current, Buffer})
		
		Buffer = ""
		Current = nil
	end
	
	function TokenSymbol(C)
		if Current == nil then
			Start(C)
		else
			Continue(C)
		end
	end
	
	for C in U.gmatch(Code, ".") do
		TokenSymbol(C)
	end
	
	if Current ~= nil then End(nil) end
	
	Result["Token"] = Token
	Result["Error"] = Error
	
	return Result
end

return M