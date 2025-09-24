local Try = require("TryCatch")

local Version = "0.0.1"

Try(function()
	local Actions = {
		version = {function()
			print("WOV версия: " .. Version)
		end, "Узнать версию WOV"},
		compile = {function()
			print("ку)))")
		end, "Скомпилировать файл в CPP"}
	}

	local ActionType = arg[1]
	
	if (not ActionType) then ActionType = "help" else ActionType = string.lower(ActionType) end

	if (ActionType == "help") then
		print("WOV [Woowava] " .. Version)
		print("------------- [ Help ] -------------")
		print("help - Показывает этот список")
		for ActionName, ActionData in pairs(Actions) do
			print(ActionName .. " - " .. ActionData[2])
		end
		print("------------------------------------")
	else
		local Action = Actions[ActionType]
		if (not Action) then error("Действие [" .. ActionType .. "] не найдено!") end
		Action[1]()
	end
end):Catch(function(e)
	print("------------------------------------")
	print("Произошла ошибка при выполнении!")
	print(e)
	print("------------------------------------")
end)
