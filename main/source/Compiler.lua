local Try = require("TryCatch")
local WString = require("String")

local WCompiler = {}

WCompiler.Compile = function()
	Try(function()
		
		local RawFilePath = arg[2]
		if(not RawFilePath) then error("Файл не указан!") end
		print("Компиляция [" .. RawFilePath .. "]")
		
		local RawFile = io.open(RawFilePath, "r")
		if(not RawFile) then error("Файл не найден!") end
		
		local RawContent = RawFile:read("*a")
		RawFile:close()
		
		print(RawContent)
		
		local Tokens = WCompiler.GetTokens(RawContent)
		
		print(WString.TableToString(Tokens))
		
		local AnalyzedResult = WCompiler.Analyze(Tokens)
		
		print(WString.TableToString(AnalyzedResult))
		
	end):Catch(function(e)
		error("Произошла ошибка при компиляции!\n" .. e)
	end)
end

WCompiler.GetTokens = function(WOVCode)
	local Result = {}
	Try(function()
		local i = 1
        local len = #WOVCode

		function MultiString(str)
			str = str:gsub("\n","\\n"):gsub("\t","\\t")
			return str
		end

        while i <= len do
            local c = WOVCode:sub(i,i)

            -- Пробелы и переносы строк пропускаем
            if c:match("%s") then
                i = i + 1

            -- Строка в кавычках
            elseif c == '"' then
                local start = i
                i = i + 1
                while i <= len do
                    local cc = WOVCode:sub(i,i)
                    if cc == '"' then
                        i = i + 1
                        break
                    elseif cc == '\\' and i < len then
                        i = i + 2
                    else
                        i = i + 1
                    end
                end
                table.insert(Result, MultiString(WOVCode:sub(start, i-1)))

            -- Комментарии
            elseif c == '/' and i < len then
                local nextc = WOVCode:sub(i+1,i+1)

                -- Однострочный //
                if nextc == '/' then
                    local start = i
                    i = i + 2
                    while i <= len and WOVCode:sub(i,i) ~= "\n" do
                        i = i + 1
                    end
                    table.insert(Result, WOVCode:sub(start, i-1))

                -- Многострочный /* ... */
                elseif nextc == '*' then
                    local start = i
                    i = i + 2
                    while i <= len-1 do
                        if WOVCode:sub(i,i+1) == "*/" then
                            i = i + 2
                            break
                        else
                            i = i + 1
                        end
                    end
                    table.insert(Result, MultiString(WOVCode:sub(start, i-1)))
                else
                    table.insert(Result, c)
                    i = i + 1
                end

            -- Слово / идентификатор
            elseif c:match("%w") then
                local start = i
                while i <= len and WOVCode:sub(i,i):match("%w") do
                    i = i + 1
                end
                table.insert(Result, WOVCode:sub(start,i-1))

            -- Пунктуация и прочие символы
            else
                table.insert(Result, c)
                i = i + 1
            end
        end
	end):Catch(function(e)
		error("Произошла ошибка при создании токенов!\n" .. e)
	end)
	return Result
end

WCompiler.Analyze = function(Tokens)
	local Result = {}
	Try(function()
	
	end):Catch(function(e)
		error("Произошла ошибка при анализе!\n" .. e)
	end)
	return Result
end

return WCompiler