#include "crow.h"
#include <fstream>
#include <sstream>
#include <string>
#include <array>
#include <cstdio>
#include <memory>
#include <sys/stat.h>

struct CommandResult {
    int exit_code;
    std::string output;
};

CommandResult run_command(const std::string& command) {
    std::array<char, 256> buffer{};
    std::string result;

    FILE* raw_pipe = popen(command.c_str(), "r");
    if (!raw_pipe) {
        return {-1, "Error: no se pudo ejecutar el comando."};
    }

    while (fgets(buffer.data(), static_cast<int>(buffer.size()), raw_pipe) != nullptr) {
        result += buffer.data();
    }

    int status = pclose(raw_pipe);
    return {status, result};
}

int main() {
    // Asegurar que el directorio temp exista
    mkdir("temp", 0755);

    crow::SimpleApp app;

    CROW_ROUTE(app, "/")([]() {
        std::ifstream file("web/index.html");
        std::stringstream buffer;
        buffer << file.rdbuf();
        crow::response res(buffer.str());
        res.set_header("Content-Type", "text/html; charset=UTF-8");
        return res;
    });

    CROW_ROUTE(app, "/style.css")([]() {
        std::ifstream file("web/style.css");
        std::stringstream buffer;
        buffer << file.rdbuf();
        crow::response res(buffer.str());
        res.set_header("Content-Type", "text/css; charset=UTF-8");
        return res;
    });

    CROW_ROUTE(app, "/app.js")([]() {
        std::ifstream file("web/app.js");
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

        // Parser: valida sintaxis e imprime AST
        CommandResult parser_result = run_command("./parser temp/input.rs 2>&1");

        // Lexer: imprime tabla de tokens
        CommandResult lexer_result = run_command("./lexer temp/input.rs 2>&1");

        bool success = (parser_result.exit_code == 0);

        crow::json::wvalue response;
        response["success"] = success;
        response["ast_output"]   = parser_result.output.empty()
                                   ? "Sin salida del parser." : parser_result.output;
        response["lexer_output"] = lexer_result.output.empty()
                                   ? "Sin salida del lexer."  : lexer_result.output;
        response["message"] = success ? "Análisis sintáctico exitoso."
                                      : "Se detectaron errores sintácticos.";

        return crow::response{response};
    });

    app.port(18080).multithreaded().run();
    return 0;
}