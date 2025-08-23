#include <io.h>
#include <fcntl.h>
#include <windows.h>
#include <iostream>
#include <string>
#include "Compiler.h"

int wmain(int argc, wchar_t* argv[]) {
    // UTF-16 для консоли
    _setmode(_fileno(stdout), _O_U16TEXT);
    _setmode(_fileno(stderr), _O_U16TEXT);

    if (argc < 2) {
        std::wcerr << L"Не указаны аргументы!\n";
        return 1;
    }

    std::wstring filename = argv[1];
    std::wcout << L"Компиляция файла: " << filename << L"\n";

    // Вызов функции компилятора
    if (!CompileFile(filename)) {
        std::wcerr << L"Ошибка компиляции!\n";
        return 1;
    }

    std::wcout << L"Файл успешно скомпилирован!\n";
    return 0;
}
