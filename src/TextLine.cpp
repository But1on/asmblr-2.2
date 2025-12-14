#include "TextLine.h"

TextLine::TextLine(const std::string& s) : data(s) {}

const std::string& TextLine::get() const {
    return data;
}