#include "crow.h"
#include <fstream>
#include <sstream>
#include <string>
#include <array>
#include <cstdio>
#include <memory>

std::string run_command(const std::string& command) {
    std::array<char, 256> buffer{};
    std::string result;

    std::unique_ptr<FILE, decltype(&pclose)> pipe(popen(command.c_str(), "r"), pclose);
    if (!pipe) {
        return "Error: no se pudo ejecutar el comando.";
    }

    while (fgets(buffer.data(), static_cast<int>(buffer.size()), pipe.get()) != nullptr) {
        result += buffer.data();
    }

    return result;
}

int main() {
    crow::SimpleApp app;

    CROW_ROUTE(app, "/")([]() {
        std::ifstream file("web/index.html");
        if (!file.is_open()) {
            return crow::response(500, "No se pudo abrir web/index.html");
        }

        std::stringstream buffer;
        buffer << file.rdbuf();
        crow::response res(buffer.str());
        res.set_header("Content-Type", "text/html; charset=UTF-8");
        return res;
    });

    CROW_ROUTE(app, "/style.css")([]() {
        std::ifstream file("web/style.css");
        if (!file.is_open()) {
            return crow::response(500, "No se pudo abrir web/style.css");
        }

        std::stringstream buffer;
        buffer << file.rdbuf();
        crow::response res(buffer.str());
        res.set_header("Content-Type", "text/css; charset=UTF-8");
        return res;
    });

    CROW_ROUTE(app, "/app.js")([]() {
        std::ifstream file("web/app.js");
        if (!file.is_open()) {
            return crow::response(500, "No se pudo abrir web/app.js");
        }

        std::stringstream buffer;
        buffer << file.rdbuf();
        crow::response res(buffer.str());
        res.set_header("Content-Type", "application/javascript; charset=UTF-8");
        return res;
    });

    CROW_ROUTE(app, "/analyze").methods(crow::HTTPMethod::POST)
    ([](const crow::request& req) {
        std::ofstream out("temp/input.rs");
        if (!out.is_open()) {
            return crow::response(500, "No se pudo crear temp/input.rs");
        }

        out << req.body;
        out.close();

        std::string parser_output = run_command("./parser temp/input.rs 2>&1");
        std::string lexer_output = run_command("./lexer < temp/input.rs 2>&1");

        bool success = parser_output.find("Análisis sintáctico exitoso.") != std::string::npos;

        crow::json::wvalue response;
        response["success"] = success;
        response["parser_output"] = parser_output.empty() ? "Sin salida del parser." : parser_output;
        response["lexer_output"] = lexer_output.empty() ? "Sin salida del lexer." : lexer_output;

        return crow::response{response};
    });

    app.port(18080).multithreaded().run();
    return 0;
}