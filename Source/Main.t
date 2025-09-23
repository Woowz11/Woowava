C = terralib.includec("stdio.h")

terra main()
	C.printf("Hello, Terra!\n")
end

terralib.saveobj("wov.exe", { main = main })