#ifndef EDITOR_H
#define EDITOR_H

#include <vector>
#include "TextLine.h"

class Editor {
public:
    Editor() = default;
    void append(const TextLine& t);
    void print() const;
private:
    std::vector<TextLine> lines;
};

#endif
