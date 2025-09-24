return function(Func)
	local Try = {}
	
	function Try:Catch(Catcher)
		local s, e = pcall(Func)
		if not s then
			return Catcher(e)
		end
		return e
	end
	
	return Try
end