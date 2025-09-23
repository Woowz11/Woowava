terralib.includepath ="W:/Programs/Terra/include/terra/";

terralib.linklibrary("W:/Programs/Terra/lib/terra_s.lib")
terralib.linklibrary("W:/Programs/Terra/lib/lua51.lib")

C = terralib.includecstring([[
#include <stdio.h>
#include "terra.h"

int call_lua_from_terra()
{
    lua_State *L = luaL_newstate();
    if(!L) return -1;
    luaL_openlibs(L);
    terra_init(L);

    // Lua-код
    if(terra_dostring(L, "function mainlua() print('HELLO from Lua via Terra!') end") != 0) {
        printf("Lua error: %s\n", lua_tostring(L,-1));
        lua_close(L);
        return -2;
    }

    lua_getglobal(L, "mainlua");
    if(lua_pcall(L, 0, 0, 0) != 0) {
        printf("Lua call error: %s\n", lua_tostring(L,-1));
        lua_close(L);
        return -3;
    }

    lua_close(L);
    return 0;
}
]])

local call_lua_terra = terralib.externfunction("call_lua_from_terra", {} -> {int})

terra main(argc:int, argv: &rawstring)
    call_lua_terra()
end

terralib.saveobj("wov.exe", { main = main })
