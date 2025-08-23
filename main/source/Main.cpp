#include <io.h>
#include <fcntl.h>
#include <windows.h>
#include <iostream>
#include <string>
#include "Compiler.h"
#include "Global.h"

int wmain(int argc, wchar_t* argv[]) {
	try{
		_setmode(_fileno(stdout), _O_U16TEXT);
		_setmode(_fileno(stderr), _O_U16TEXT);

		if (argc < 2) {
			throw WException(L"Не указаны аргументы!");
		}

		CompileFile(argv[1]);
	} catch (const WException& e){
		std::wcerr << L"Ошибка: " << e.message << std::endl;
		return 1;
	} catch (...){
		std::wcerr << "Ошибка: Неизвестная!" << std::endl;
		return 1;
	}
	return 0;
}
