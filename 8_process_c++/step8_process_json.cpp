#include <iostream>
#include <fstream>
#include <string>
#include <sstream>
#include <map>
#include <cctype>

// Trim whitespace helper
std::string trim(const std::string& s) {
    size_t start = s.find_first_not_of(" \t\n\r");
    size_t end = s.find_last_not_of(" \t\n\r");
    if (start == std::string::npos || end == std::string::npos)
        return "";
    return s.substr(start, end - start + 1);
}

int main() {
    std::ifstream file("../out_stage6.json");
    if (!file) {
        // silently fail if file can't be opened
        return 1;
    }

    std::map<std::string, int> data;
    std::string line;

    while (std::getline(file, line)) {
        line = trim(line);

        if (line.empty() || line == "{" || line == "}")
            continue;

        if (line.back() == ',') {
            line.pop_back();
            line = trim(line);
        }

        size_t colonPos = line.find(':');
        if (colonPos == std::string::npos) continue;

        std::string key = trim(line.substr(0, colonPos));
        std::string valueStr = trim(line.substr(colonPos + 1));

        if (key.front() == '"' && key.back() == '"') {
            key = key.substr(1, key.size() - 2);
        }

        int value = std::stoi(valueStr);

        data[key] = value;
    }

    int sum = 0;
    for (const auto& [_, val] : data) {
        sum += val;
    }

    std::ofstream outfile("../result_stage6.txt");
    if (!outfile) {
        return 1;
    }
    outfile << "Sum of all values: " << sum << "\n";
    outfile.close();

    return 0;
}
