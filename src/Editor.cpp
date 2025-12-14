#include "Editor.h"
#include <iostream>

void Editor::append(const TextLine& t) {
    lines.push_back(t);
}
// change for make test

void Editor::print() const {
    std::cout << "Editor content (" << lines.size() << " lines):\n";
    for (const auto& l : lines) {
        std::cout << "- " << l.get() << "\n";
    }
}