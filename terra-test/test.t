local utils = require("test2")
local C = terralib.includec("stdio.h")

terra main()
    var y = utils.square(5)
    C.printf("square(5) = %d\n", y)
end

main()
terralib.saveobj("hello.exe", { main = main })