local Try = require("TryCatch")

local M = {}

M.ReadFile = function(Path)
	return Try(function()
		if Path == nil then error("Не указан файл!") end
		local File = io.open(Path, "r")
		if File then
			local Content = File:read("*a")
			File:close()
			return Content
		else
			error("Не найден файл!")
		end
	end):Catch(function(e)
		error("Не получилось прочитать файл [" .. tostring(Path) .. "]!\n" .. e)
	end)
end

M.WriteFile = function(Path, Content)
	Try(function()
		if Path == nil then error("Не указан файл!") end
		local File = io.open(Path, "w")
		if File then
			File:write(Content)
			File:close()
		else
			error("Не получилось создать файл!")
		end
	end):Catch(function(e)
		error("Не получилось записать файл [" .. tostring(Path) .. "]!\n" .. e)
	end)
end

return M