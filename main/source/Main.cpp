#include <iostream>
#include <string>

int main(int argc, char* argv[]) {
    if (argc < 2) {
        std::cerr << "AYE: no filename provided\n";
        return 1;
    }

    std::string filename = argv[1];
    std::cout << "Компиляция файла: " << filename << "\n";

    // Здесь будет логика твоего компилятора

    return 0;
}