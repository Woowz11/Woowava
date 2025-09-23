C = terralib.includec("stdio.h")

terra main(argc : int, argv : &rawstring)
	var i: int
    for i = 0, argc do
        C.printf("Arg %d: %s\n", i, argv[i])
    end
end

terralib.saveobj("wov.exe", { main = main })