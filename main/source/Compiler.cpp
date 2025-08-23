#include "Compiler.h"
#include <iostream>

bool CompileFile(const std::wstring& filename) {
    // Здесь будет логика компиляции своего языка
    std::wcout << L"[Компилятор] Обрабатываем файл: " << filename << L"\n";

    // Пока просто имитация компиляции
    return true;
}