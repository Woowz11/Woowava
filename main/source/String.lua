local WString = {}

WString.TableToString = function(tbl, indent)
    indent = indent or 0
    
	if next(tbl) == nil then
        return "{}"
    end
	
	local lines = {}
    local pad = string.rep(" ", indent)

    table.insert(lines, pad .. "{")
    
    -- если массив (последовательные числа)
    local isArray = true
    local i = 1
    for _ in pairs(tbl) do
        if tbl[i] == nil then
            isArray = false
            break
        end
        i = i + 1
    end

    if isArray then
        for i, v in ipairs(tbl) do
            if type(v) == "table" then
                table.insert(lines, string.rep(" ", indent + 2) .. WString.TableToString(v, indent + 2) .. ",")
            elseif type(v) == "string" then
                table.insert(lines, string.rep(" ", indent + 2) .. '"' .. v .. '",')
            else
                table.insert(lines, string.rep(" ", indent + 2) .. tostring(v) .. ",")
            end
        end
    else
        for k, v in pairs(tbl) do
            local key
            if type(k) == "number" then
                key = "[" .. k .. "]"
            else
                key = k
            end
            if type(v) == "table" then
                table.insert(lines, string.rep(" ", indent + 2) .. key .. " = " .. WString.TableToString(v, indent + 2) .. ",")
            elseif type(v) == "string" then
                table.insert(lines, string.rep(" ", indent + 2) .. key .. ' = "' .. v .. '",')
            else
                table.insert(lines, string.rep(" ", indent + 2) .. key .. " = " .. tostring(v) .. ",")
            end
        end
    end

    table.insert(lines, pad .. "}")
    return table.concat(lines, "\n")
end

WString.Pad = function(str, length, char, side)
	char  = char  or " "
    side  = side  or "right"
    local str_len = #str

    if str_len >= length then
        return str -- уже длиннее или равно
    end

    local pad_len = length - str_len
    local filler  = string.rep(char, pad_len)

    if side == "left" then
        return filler .. str
    else -- "right"
        return str .. filler
    end
end

return WString