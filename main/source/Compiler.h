#pragma once
#include <string>

bool CompileFile(const std::wstring& filename);
std::wstring ReadFileContent(const std::wstring& filepath);
bool FileExists(const std::wstring& filepath);