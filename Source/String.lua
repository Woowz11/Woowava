local M = {}

M.FromTable = function(t)
	local Tab = "   "

    local function Node(Element, Count)
        local Count = Count or 0
        local S = ""

        if type(Element) == "table" then
            S = S .. "\n" .. string.rep(Tab, Count) .. "{\n"
            Count = Count + 1

            for k, v in pairs(Element) do
                if type(k) == "string" then
                    S = S .. string.rep(Tab, Count) .. '["'..k..'"] = '
                elseif type(k) == "number" then
                    S = S .. string.rep(Tab, Count) .. "["..k.."] = "
                end

                S = S .. Node(v, Count) .. ",\n"
            end

            Count = Count - 1
            S = S .. string.rep(Tab, Count) .. "}"
            return S

        elseif type(Element) == "string" then
            return '"' .. tostring(Element) .. '"'
        else
            return tostring(Element)
        end
    end

    return Node(t)
end

return M