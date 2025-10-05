local Try = require("TryCatch")
local U = require("L_utf8")

local M = {}

M.FromWoowava = function(WoowavaCode, DebugMode)
	return Try(function()
		print("Начало токенизации")
	
		local Result = M.Tokenization(WoowavaCode)
	
		if DebugMode then print(require("String").FromTable(Result)) end
	
		local Error = Result["Error"]
		if next(Error) ~= nil then
			local ErrorStack = ""
			for _, E in ipairs(Error) do
				ErrorStack = ErrorStack .. E .. "\n"
			end
			error("Произошла ошибка при токенезировании!\n\n[\n\n".. ErrorStack .. "\n]")
		end
	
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
	local Error_ = {}
	
	local Current = nil
	local Buffer = ""
	
	local x = 0
	local y = 0
	
	function NewLine()
		x = 0
		y = y + 1
	end
	
	function Error(Message)
		table.insert(Error_, "[" .. x .. ":" .. y .. "]: " .. Message)
	end
	
	function InBuffer(Needle, Exclude)
		if Exclude then
			for _, Ex in ipairs(Exclude) do
				if string.find(Buffer, Ex, 1, true) then return false end
			end
		end
		
		if string.find(Buffer, Needle, 1, true) then return true end
		return false
	end
	
	function Start(C)
		if C == '"' then
			Current = "STRING"
			return
		end
	
		Current = "OTHER"
		Buffer = Buffer .. C
	end
	
	function Continue(C)
		if Current == "STRING" and C == '"' then
			End(C)
			return
		end
		
		if C == '"' then End(C) Current = "STRING" return end
	
		Buffer = Buffer .. C
		
		if InBuffer("\\n", {"\\\n"}) then NewLine() end
	end
	
	function End(C)
		if Current == nil then error("Неизвестный Current в End('" .. tostring(C) .. "')!") end
		
		if C == nil and Current == "STRING" then Error("Не найдена закрывающая строку '\"'!") end
		
		table.insert(Token, {Current, Buffer, x, y})
		
		Buffer = ""
		Current = nil
	end
	
	function TokenSymbol(C)
		if Current == nil then
			Start(C)
		else
			Continue(C)
		end
		
		x = x + 1
	end
	
	for C in U.gmatch(Code, ".") do
		TokenSymbol(C)
	end
	
	if Current ~= nil then End(nil) end
	
	Result["Token"] = Token
	Result["Error"] = Error_
	
	return Result
end

return M