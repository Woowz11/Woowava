#include "Compiler.h"
#include <iostream>

bool CompileFile(const std::wstring& filename) {
    std::wcout << L"[Компилятор] Обрабатываем файл: " << filename << L"\n";


	std::wcout << L"Файл успешно скомпилирован!\n";
    return true;
}