#include <io.h>
#include <fcntl.h>
#include <windows.h>
#include <iostream>
#include <string>

int wmain(int argc, wchar_t* argv[]) {
	/* Кириллица в консоли */
    _setmode(_fileno(stdout), _O_U16TEXT);
    _setmode(_fileno(stderr), _O_U16TEXT);

    if (argc < 2) {
        std::wcerr << L"Не указаны аргументы!\n";
        return 1;
    }

    std::wstring argument = argv[1];
    std::wcout << L"Аргумент: " << argument << L"\n";

    return 0;
}