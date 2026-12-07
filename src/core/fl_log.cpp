#include <iostream>
#include <chrono>
#include <string>
#include <sstream>
#include <iomanip>


namespace Terminal {
    namespace Color {
        constexpr const char* Reset = "\033[0m";

        // Standard colors
        constexpr const char* Red    = "\033[38;2;255;0;0m";
        constexpr const char* Green  = "\033[38;2;0;255;0m";
        constexpr const char* Yellow = "\033[38;2;255;255;0m";
        constexpr const char* Black  = "\033[38;2;0;0;0m";

        // Dark colors
        constexpr const char* DarkGray   = "\033[38;2;128;128;128m";
        constexpr const char* DarkRed    = "\033[38;2;139;0;0m";
        constexpr const char* DarkGreen  = "\033[38;2;0;100;0m";
        constexpr const char* DarkYellow = "\033[38;2;204;153;0m";
    }

    namespace Background {
        // Dark colors
        constexpr const char* DarkRed = "\033[48;2;139;0;0m";
    }
}


std::string GetCurrentTime()
{
    using namespace std::chrono;

    auto now = system_clock::now();
    auto time = system_clock::to_time_t(now);
    std::tm tm = *std::localtime(&time);

    std::stringstream ss;
    ss << std::put_time(&tm, "%Y-%m-%d %H:%M:%S");

    return ss.str();
}


// incrementing status values corespond to incrementing severity.
// 0: DEBUG - gray
// 1:  INFO - green
// 3:  WARN - yellow
// 4: ERROR - red
// 5: FATAL - red background
void FL_LOG(int status, std::string msg, std::string ref = "null") {
    std::string current_time = GetCurrentTime();
    std::cout << Terminal::Color::DarkGray << "[" << current_time << "] " << Terminal::Color::Reset;

    // check status
    if(status == 0) { std::cout << "DEBUG" << Terminal::Color::Reset; }
    else if(status == 1) { std::cout << Terminal::Color::DarkGreen << " INFO" << Terminal::Color::Reset; }
    else if(status == 2) { std::cout << Terminal::Color::DarkYellow << " WARN" << Terminal::Color::Reset; }
    else if(status == 3) { std::cout << Terminal::Color::DarkRed << "ERROR" << Terminal::Color::Reset; }
    else if(status == 4) { std::cout << Terminal::Color::Black << Terminal::Background::DarkRed << "FATAL" << Terminal::Color::Reset; }

    
    // print message
    std::cout << " " << msg << std::endl;
}