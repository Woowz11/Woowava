local C = terralib.includec("stdio.h")

terra main()
    C.printf("hello, world\n")
end

main()

terralib.saveobj("hello", { main = main })