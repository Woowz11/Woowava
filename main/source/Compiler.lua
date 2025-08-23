local Try = require("TryCatch")
local Colorize = require("libs/ansicolors")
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
		
		print(RawContent) print("------------------------------------")
		
		local Tokens = WCompiler.Tokenization(RawContent)
		
		print(WString.TableToString(Tokens)) print("------------------------------------")
		
		local AnalyzedResult = WCompiler.Analyze(Tokens, RawFilePath)
		
		print(WString.TableToString(AnalyzedResult)) print("------------------------------------")
		
	end):Catch(function(e)
		error("Произошла ошибка при компиляции!\n" .. e)
	end)
end

WCompiler.Tokenization = function(WOVCode)
	local Result = {}
	local Tokens = {}
	local MaxX = 0
	local MaxY = 0
	Try(function()
        local i = 1
        local len = #WOVCode
        local X = 1
		local Y = 1

        local function addToken(value, startLine, startCol)
            table.insert(Tokens, {
                V = value,
                X = startLine,
                Y = startCol
            })
			if (X > MaxX) then MaxX = X end
			if (Y > MaxY) then MaxY = Y end
        end

        local function MultiString(str)
            str = str:gsub("\n","\\n"):gsub("\t","\\t")
            return str
        end

        while i <= len do
            local c = WOVCode:sub(i,i)
            local startLine, startCol = X, Y

            -- Пробелы и переносы строк
            if c == "\n" then
                i = i + 1
                X = X + 1
                Y = 1
            elseif c == "\t" then
                i = i + 1
                Y = Y + 4 -- или 1, как хочешь
            elseif c:match("%s") then
                i = i + 1
                Y = Y + 1

            -- Строка в кавычках
            elseif c == '"' then
                local start = i
                i = i + 1
                Y = Y + 1
                while i <= len do
                    local cc = WOVCode:sub(i,i)
                    if cc == '"' then
                        i = i + 1
                        Y = Y + 1
                        break
                    elseif cc == "\n" then
                        i = i + 1
                        X = X + 1
                        Y = 1
                    else
                        i = i + 1
                        Y = Y + 1
                    end
                end
                addToken(MultiString(WOVCode:sub(start, i-1)), startLine, startCol)

            -- Комментарии
            elseif c == '/' and i < len then
                local nextc = WOVCode:sub(i+1,i+1)
                if nextc == '/' then
                    local start = i
                    i = i + 2
                    Y = Y + 2
                    while i <= len and WOVCode:sub(i,i) ~= "\n" do
                        i = i + 1
                        Y = Y + 1
                    end
                    addToken(WOVCode:sub(start, i-1), startLine, startCol)

                elseif nextc == '*' then
                    local start = i
                    i = i + 2
                    Y = Y + 2
                    while i <= len-1 do
                        if WOVCode:sub(i,i+1) == "*/" then
                            i = i + 2
                            Y = Y + 2
                            break
                        elseif WOVCode:sub(i,i) == "\n" then
                            i = i + 1
                            X = X + 1
                            Y = 1
                        else
                            i = i + 1
                            Y = Y + 1
                        end
                    end
                    addToken(MultiString(WOVCode:sub(start, i-1)), startLine, startCol)
                else
                    addToken(c, startLine, startCol)
                    i = i + 1
                    Y = Y + 1
                end

            -- Идентификатор
            elseif c:match("%w") then
                local start = i
                while i <= len and WOVCode:sub(i,i):match("%w") do
                    i = i + 1
                    Y = Y + 1
                end
                addToken(WOVCode:sub(start,i-1), startLine, startCol)

            -- Символы
            else
                addToken(c, startLine, startCol)
                i = i + 1
                Y = Y + 1
            end
        end
	end):Catch(function(e)
		error("Произошла ошибка при создании токенов!\n" .. e)
	end)
	Result["Tokens"] = Tokens
	Result["Max"   ] = {MaxX, MaxY} 
	return Result
end

WCompiler.Analyze = function(Tokens, FileName)
	local Result = {}
	Try(function()
		local Errors = {}
		
		function PutError(T, Message)
			table.insert(Errors, Colorize(FileName .. ":" .. WString.Pad(tostring(T["X"]), #tostring(Tokens["Max"][1]), "0", "left") .. "-" .. WString.Pad(tostring(T["Y"]), #tostring(Tokens["Max"][2]), "0", "left") .. ": " .. Message))
		end
		
		for _, T in pairs(Tokens["Tokens"]) do
			PutError(T, "%{red}" .. T["V"])
		end
		
		if (#Errors ~= 0) then
			local ErrorMessage = ""
			for _, ErrorInfo in pairs(Errors) do
				ErrorMessage = ErrorMessage .. "\n" .. ErrorInfo
			end
			error(ErrorMessage)
		end
	end):Catch(function(e)
		error("Произошла ошибка при анализе!\n" .. e)
	end)
	return Result
end

return WCompiler