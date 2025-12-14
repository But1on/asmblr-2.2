#include <iostream>
#include "Editor.h"
#include "TextLine.h"

int main() {
    TextLine line("Hello, Makefile!");
    Editor ed;
    ed.append(line);
    ed.print();
    std::cout << "Program iEdit finished.\n";
    return 0;
}
