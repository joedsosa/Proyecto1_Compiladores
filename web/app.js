const codeEl = document.getElementById("code");
const parserOutputEl = document.getElementById("parserOutput");
const lexerOutputEl = document.getElementById("lexerOutput");
const statusBox = document.getElementById("statusBox");
const analyzeBtn = document.getElementById("analyzeBtn");
const clearBtn = document.getElementById("clearBtn");

analyzeBtn.addEventListener("click", async () => {
  statusBox.className = "status neutral";
  statusBox.textContent = "Analizando...";
  parserOutputEl.textContent = "Procesando parser...";
  lexerOutputEl.textContent = "Procesando lexer...";

  try {
    const response = await fetch("/analyze", {
      method: "POST",
      headers: {
        "Content-Type": "text/plain; charset=UTF-8"
      },
      body: codeEl.value
    });

    const data = await response.json();

    parserOutputEl.textContent = data.parser_output || "Sin salida del parser.";
    lexerOutputEl.textContent = data.lexer_output || "Sin salida del lexer.";

    if (data.success) {
      statusBox.className = "status success";
      statusBox.textContent = "Código válido: análisis sintáctico exitoso.";
    } else {
      statusBox.className = "status error";
      statusBox.textContent = "Código inválido: se detectaron errores sintácticos.";
    }
  } catch (error) {
    statusBox.className = "status error";
    statusBox.textContent = "Error al conectar con el servidor.";
    parserOutputEl.textContent = "No se pudo obtener salida del parser.";
    lexerOutputEl.textContent = "No se pudo obtener salida del lexer.";
  }
});

clearBtn.addEventListener("click", () => {
  codeEl.value = "";
  statusBox.className = "status neutral";
  statusBox.textContent = "Esperando análisis...";
  parserOutputEl.textContent = "Aquí aparecerá la salida del parser...";
  lexerOutputEl.textContent = "Aquí aparecerán los tokens...";
});