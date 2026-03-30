const codeEl       = document.getElementById("code");
const astOutputEl  = document.getElementById("astOutput");
const lexerOutputEl= document.getElementById("lexerOutput");
const statusBox    = document.getElementById("statusBox");
const statusText   = document.getElementById("statusText");
const analyzeBtn   = document.getElementById("analyzeBtn");
const clearBtn     = document.getElementById("clearBtn");
const lineNumbers  = document.getElementById("lineNumbers");
const sysStatus    = document.getElementById("sysStatus");
const clockEl      = document.getElementById("clock");

// ── RELOJ ─────────────────────────────────────────────
function updateClock() {
  const now = new Date();
  const h = String(now.getHours()).padStart(2, '0');
  const m = String(now.getMinutes()).padStart(2, '0');
  const s = String(now.getSeconds()).padStart(2, '0');
  clockEl.textContent = `${h}:${m}:${s}`;
}
setInterval(updateClock, 1000);
updateClock();

// ── NÚMEROS DE LÍNEA ──────────────────────────────────
function updateLineNumbers() {
  const lines = codeEl.value.split('\n').length;
  lineNumbers.textContent = Array.from({length: lines}, (_, i) => i + 1).join('\n');
}

codeEl.addEventListener('input', updateLineNumbers);
codeEl.addEventListener('scroll', () => {
  lineNumbers.scrollTop = codeEl.scrollTop;
});
updateLineNumbers();

// ── TABS ──────────────────────────────────────────────
document.querySelectorAll('.tab').forEach(tab => {
  tab.addEventListener('click', () => {
    document.querySelectorAll('.tab').forEach(t => t.classList.remove('active'));
    document.querySelectorAll('.tab-content').forEach(c => c.classList.remove('active'));
    tab.classList.add('active');
    document.getElementById('tab-' + tab.dataset.tab).classList.add('active');
  });
});

// ── HELPERS ───────────────────────────────────────────
function setStatus(type, msg) {
  statusBox.className = 'status ' + type;
  statusText.textContent = msg;

  const icons = { neutral: '◈', success: '✔', error: '✘' };
  statusBox.querySelector('.status-icon').textContent = icons[type] || '◈';
}

function setOutput(el, text) {
  el.classList.remove('loaded');
  el.textContent = text;
  void el.offsetWidth; // reflow para reiniciar animación
  el.classList.add('loaded');
}

// ── ANALIZAR ──────────────────────────────────────────
analyzeBtn.addEventListener("click", async () => {
  setStatus('neutral', 'Analizando...');
  sysStatus.textContent = 'PROCESANDO...';
  setOutput(astOutputEl,   '// Ejecutando parser...');
  setOutput(lexerOutputEl, '// Ejecutando lexer...');

  try {
    const response = await fetch("/analyze", {
      method: "POST",
      headers: { "Content-Type": "text/plain; charset=UTF-8" },
      body: codeEl.value
    });

    const data = await response.json();

    setOutput(astOutputEl,   data.ast_output    || "Sin salida del parser.");
    setOutput(lexerOutputEl, data.lexer_output  || "Sin salida del lexer.");

    if (data.success) {
      setStatus('success', data.message || "Análisis sintáctico exitoso.");
      sysStatus.textContent = 'ANÁLISIS OK';
    } else {
      setStatus('error', data.message || "Se detectaron errores sintácticos.");
      sysStatus.textContent = 'ERROR DETECTADO';
    }

  } catch (err) {
    setStatus('error', "Error al conectar con el servidor.");
    setOutput(astOutputEl,   "// No se pudo obtener salida del parser.");
    setOutput(lexerOutputEl, "// No se pudo obtener salida del lexer.");
    sysStatus.textContent = 'SIN CONEXIÓN';
  }
});

// ── LIMPIAR ───────────────────────────────────────────
clearBtn.addEventListener("click", () => {
  codeEl.value = "";
  updateLineNumbers();
  setStatus('neutral', 'Esperando análisis...');
  setOutput(astOutputEl,   '// El árbol AST aparecerá aquí...');
  setOutput(lexerOutputEl, '// Los tokens aparecerán aquí...');
  sysStatus.textContent = 'SISTEMA LISTO';
});