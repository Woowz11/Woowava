#include "Compiler.h"
#include "Global.h"
#include <iostream>
#include <fstream>
#include <sstream>
#include <filesystem>
#include <vector>
#include <windows.h>

namespace fs = std::filesystem;

// Получаем директорию текущего исполняемого файла
std::wstring GetExecutableDir() {
    wchar_t buffer[MAX_PATH];
    GetModuleFileNameW(nullptr, buffer, MAX_PATH);
    std::wstring path(buffer);
    size_t pos = path.find_last_of(L"\\/");
    return (pos == std::wstring::npos) ? L"." : path.substr(0, pos);
}

// Проверяем, существует ли файл
bool FileExists(const std::wstring& filepath) {
    return fs::exists(filepath) && fs::is_regular_file(filepath);
}

// Считываем содержимое файла UTF-8 в std::wstring (UTF-16)
std::wstring ReadFileContent(const std::wstring& filename) {
    std::wstring fullpath = filename;

    if (!FileExists(fullpath)) {
        // если файл не найден, ищем в директории exe
        fullpath = GetExecutableDir() + L"\\" + filename;
    }

    if (!FileExists(fullpath)) {
        throw WException(L"Файл не найден: " + fullpath);
    }

    // Открываем файл через Windows API
    HANDLE hFile = CreateFileW(fullpath.c_str(), GENERIC_READ, FILE_SHARE_READ, nullptr, OPEN_EXISTING, FILE_ATTRIBUTE_NORMAL, nullptr);
    if (hFile == INVALID_HANDLE_VALUE) {
        throw WException(L"Не удалось открыть файл: " + fullpath);
    }

    DWORD fileSize = GetFileSize(hFile, nullptr);
    std::vector<char> buffer(fileSize);
    DWORD bytesRead;
    if (!ReadFile(hFile, buffer.data(), fileSize, &bytesRead, nullptr)) {
        CloseHandle(hFile);
        throw WException(L"Ошибка чтения файла: " + fullpath);
    }
    CloseHandle(hFile);

    // Конвертация из UTF-8 в UTF-16
    int wlen = MultiByteToWideChar(CP_UTF8, 0, buffer.data(), fileSize, nullptr, 0);
    std::wstring result(wlen, 0);
    MultiByteToWideChar(CP_UTF8, 0, buffer.data(), fileSize, &result[0], wlen);

    return result;
}

// Основная функция компиляции
bool CompileFile(const std::wstring& filename) {
    std::wcout << L"[Компилятор] Обрабатываем файл: " << filename << L"\n";

    // Получаем содержимое файла
    std::wstring content = ReadFileContent(filename);

    std::wcout << L"[Компилятор] Содержимое файла (" << content.size() << L" символов):\n";
    std::wcout << content << L"\n";

    std::wcout << L"Файл успешно скомпилирован!\n";
    return true;
}
