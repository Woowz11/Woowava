return function(Func)
	local Try = {}
	
	function Try:Catch(Catcher)
		local s, e = pcall(Func)
		if not s then
			Catcher(e)
		end
	end
	
	return Try
end