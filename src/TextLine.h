#ifndef TEXTLINE_H
#define TEXTLINE_H

#include <string>

class TextLine {
public:
    TextLine() = default;
    explicit TextLine(const std::string& s);
    const std::string& get() const;
private:
    std::string data;
};

#endif