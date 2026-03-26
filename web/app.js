const codeEl = document.getElementById("code");
const astOutputEl = document.getElementById("astOutput");
const lexerOutputEl = document.getElementById("lexerOutput");
const statusBox = document.getElementById("statusBox");
const analyzeBtn = document.getElementById("analyzeBtn");
const clearBtn = document.getElementById("clearBtn");

analyzeBtn.addEventListener("click", async () => {
  statusBox.className = "status neutral";
  statusBox.textContent = "Analizando...";
  astOutputEl.textContent = "Procesando parser...";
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

    astOutputEl.textContent = data.ast_output || "Sin salida del parser.";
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
    astOutputEl.textContent = "No se pudo obtener salida del parser.";
    lexerOutputEl.textContent = "No se pudo obtener salida del lexer.";
  }
});

clearBtn.addEventListener("click", () => {
  codeEl.value = "";
  statusBox.className = "status neutral";
  statusBox.textContent = "Esperando análisis...";
  astOutputEl.textContent = "Aquí aparecerá el árbol o salida del parser...";
  lexerOutputEl.textContent = "Aquí aparecerán los tokens...";
});