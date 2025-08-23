local script_dir = debug.getinfo(1, "S").source:sub(2):match("(.+)[/\\]") script_dir = script_dir or "./" package.path = script_dir .. "/?.lua;" .. package.path -- Используется для верной работы require
local Try = require("TryCatch")

local Version = "0.0.1"

Try(function()
	local Actions = {
		Version = {function()
			print("WOV " .. Version)
		end, "Узнать версию WOV"},
		Compile = {function()
			require("Compiler").Compile()
		end, "Скомпилировать файл"}
	}

	local ActionType = arg[1]

	if(not ActionType) then error("Не указано действие! Попробуйте \"Help\"") end

	if(ActionType == "Help") then
		print("------------- [ Help ] -------------")
		for ActionName, ActionData in pairs(Actions) do
			print(ActionName .. " - " .. ActionData[2])
		end
		print("------------------------------------")
	else
		local Action = Actions[ActionType]
		if(not Action) then error("Действие [" .. ActionType .. "] не найдено! Попробуйте \"Help\"") end
		Action[1]()
	end
end):Catch(function(e)
	print("------------------------------------")
	print("Произошла ошибка при выполнении WOV!")
	print(e)
	print("------------------------------------")
	os.exit(1)
end)
os.exit(0)