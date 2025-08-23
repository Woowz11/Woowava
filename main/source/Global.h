#pragma once
#include <exception>
#include <string>

class WException : public std::exception {
public:
    std::wstring message;

    WException(const std::wstring& msg) : message(msg) {}
};
