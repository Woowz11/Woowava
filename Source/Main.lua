local Try  = require("TryCatch")
local Info = require("Info")

local function Has(Argument)
	for i = 1, #arg do
        if arg[i] == Argument then
            return true
        end
    end
    return false
end

Try(function()
	local In  = arg[2]
	local Out = arg[3]
	local DebugMode = Has("-D")

	local Actions = {
		version = {function()
			print("WOV версия: " .. Info.Version)
		end, "Узнать версию WOV", ""},
		tocpp = {function()
			require("ToCPP").Start(In, Out, DebugMode)
		end, "Скомпилировать файл в CPP", "(Path: Входящий) [Path: Выходящий] {'-D': Отладка}"}
	}

	local ActionType = arg[1]
	
	if (not ActionType) then ActionType = "help" else ActionType = string.lower(ActionType) end

	if (ActionType == "help") then
		print("WOV [Woowava] " .. Info.Version)
		print("------------- [ Help ] -------------")
		print("help - Показывает этот список")
		for ActionName, ActionData in pairs(Actions) do
			print(ActionName .. " - " .. ActionData[2] .. " | " .. ActionData[3])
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
	os.exit(1)
end)
