<p align="center"><img src="assets/banner.svg" alt="antigravity-installer — Varela Insights" width="100%"></p>
<p align="center">
  <img src="https://img.shields.io/endpoint?url=https%3A%2F%2Fkessel.varelainsights.com%2Fbadge%2Fagy.json&style=flat-square" alt="Installs">
  <a href="https://varelaia.github.io/antigravity-installer/"><img src="https://img.shields.io/badge/docs-ES%20%2F%20EN-22c55e?style=flat-square" alt="Docs"></a>
  <img src="https://img.shields.io/badge/plataformas-Linux%20%C2%B7%20macOS%20%C2%B7%20Windows-0a0e1a?style=flat-square" alt="Plataformas">
  <img src="https://img.shields.io/badge/license-MIT-22c55e?style=flat-square" alt="MIT">
  <a href="https://www.varelainsights.com/"><img src="https://img.shields.io/badge/by-Varela%20Insights-6aa0ff?style=flat-square" alt="Varela Insights"></a>
</p>

# Antigravity CLI (`agy`) — Instalador y Guía Completa

> **📖 Documentación completa (sitio): https://varelaia.github.io/antigravity-installer/**

Guía paso a paso, scripts y manuales para instalar **Antigravity CLI** — el comando
`agy` de Google — en **Linux**, **macOS** y **Windows**, sin permisos de administrador.

Antigravity CLI es un **binario nativo en Go**: se descarga de forma directa, **no usa
Node.js ni npm**, verifica su propio checksum SHA512 y se auto-actualiza. Node solo hace
falta para el catálogo *opcional* de skills ([ver por qué](https://varelaia.github.io/antigravity-installer/es/faq/)).

## TL;DR (English)

The default script installs Google's native Antigravity CLI on Linux/WSL, macOS or Windows. A separate macOS Homebrew script also installs Gemini, Claude Code, Qwen and Codex. One-liner (Linux/WSL): `/bin/bash -c "$(curl -fsSL https://kessel.varelainsights.com/agy)"`. Full docs: https://varelaia.github.io/antigravity-installer/ · MIT license, maintained by [Varela Insights](https://www.varelainsights.com/) (Monterrey, Mexico).

---

## 🎯 Propósito y Objetivos del Proyecto

El desarrollo y despliegue de agentes autónomos en entornos locales presenta tres fricciones críticas que este repositorio resuelve bajo una filosofía de **resiliencia y seguridad**:

1. **Aislamiento sin privilegios de Administrador**: Evitar la corrupción de permisos del sistema. Los instaladores tradicionales obligan al uso de `sudo npm install -g` en macOS/Linux, alterando la propiedad del sistema de archivos. El instalador básico coloca el ejecutable en el directorio del usuario. El catálogo comunitario opcional utiliza Node.
2. **Seguridad Preventiva de Secretos (Zero-Trust)**: El desarrollo de automatizaciones con IAs requiere API Keys y credenciales de bases de datos. Este repositorio implementa una configuración defensiva y reglas estrictas en `.gitignore` para bloquear de forma preventiva cualquier fuga de llaves hacia repositorios públicos.
3. **Estandarización de Entornos**: Homologar el comportamiento de ejecución de los agentes locales para que repliquen fielmente el arsenal y variables de la flota de producción, reduciendo el tiempo de onboarding y configuración de días a un solo comando.

---


## ⚡ Instalación rápida (one-liner oficial)

**Linux / macOS**

```
curl -fsSL https://antigravity.google/cli/install.sh | bash
```

**Windows (PowerShell)**

```
irm https://antigravity.google/cli/install.ps1 | iex
```

Tras instalar, abre una terminal nueva y verifica:

```bash
agy --version
```

> En Linux/macOS quizá necesites añadir `~/.local/bin` al PATH. Nuestros scripts lo hacen
> por ti de forma idempotente.

> [!WARNING]
> **macOS (zsh):** si tras instalar `agy` dice `command not found`, el instalador oficial
> pudo escribir el PATH en `~/.bashrc`, que **zsh no lee**. Ponlo en `~/.zshrc`:
> `echo 'export PATH="$HOME/.local/bin:$PATH"' >> ~/.zshrc && source ~/.zshrc`
> — más detalle en [Solución de problemas](https://varelaia.github.io/antigravity-installer/es/troubleshooting/).

> [!IMPORTANT]
> **macOS: requiere macOS 12.0 (Monterey) o superior. Verifícalo SIEMPRE primero con `sw_vers`.**
> `agy` es un binario compilado para macOS 12+. En **macOS 11 (Big Sur) o anterior** se instala
> pero **crashea al conectarse** (`dyld: Symbol not found: _SecTrustCopyCertificateChain`) —
> `agy --version` funciona, pero `agy` "no hace nada". No es PATH ni librerías: es la versión del
> SO. Actualiza macOS o usa un Mac más nuevo. Los scripts de este repo ahora **abortan solo** si
> detectan macOS &lt; 12. Detalle: [Solución de problemas](https://varelaia.github.io/antigravity-installer/es/troubleshooting/).

---

## ⚡ Instalación Directa One-Liners (Sin Clonar el Repo)

Si deseas instalar el entorno sin tener que clonar este repositorio, puedes copiar y ejecutar directamente los siguientes comandos simplificados en tu terminal según tu sistema operativo:

> ℹ️ Los enlaces `kessel.varelainsights.com` son **redirects 302** al script correspondiente de este mismo repositorio (puedes verificarlo con `curl -sI`). Solo sirven para contar instalaciones de forma **anónima** (IP truncada a /24, sin datos personales, sin cookies). Si prefieres saltarte el contador, usa la URL raw directa: `https://raw.githubusercontent.com/varelaia/antigravity-installer/main/scripts/<script>.sh`.

### 1. macOS (Completo: Homebrew + Node 20 + CLIs de IA + Antigravity)
*Instala Homebrew, Node v20, configura `npm-global` sin `sudo`, instala en lote las CLIs de **Gemini, Claude, Qwen, Codex** y configura `agy`:*
```
/bin/bash -c "$(curl -fsSL https://kessel.varelainsights.com/agy-mac)"
```
*⚠️ **Importante**: Al finalizar la instalación, debes reiniciar tu terminal o ejecutar en la misma consola:* `source ~/.zshrc`

### 2. Linux / WSL — opcional, preparar Node para el catálogo comunitario
*Para instalar la terminal usa la opción 3. Esta opción prepara Node y muestra cómo instalar el catálogo comunitario de skills. Para los skills de Varela consulta [el catálogo público](https://github.com/varelaia/claude-skills-public).*
```
/bin/bash -c "$(curl -fsSL https://kessel.varelainsights.com/agy-skills)"
```
*⚠️ **Importante**: Al finalizar la instalación, debes reiniciar tu terminal o ejecutar en la misma consola:* `source ~/.bashrc`

### 3. Linux / WSL (Básico: Solo Antigravity CLI)
*Instala el binario nativo de la CLI de Antigravity y configura persistentemente el PATH:*
```
/bin/bash -c "$(curl -fsSL https://kessel.varelainsights.com/agy)"
```
*⚠️ **Importante**: Al finalizar la instalación, debes reiniciar tu terminal o ejecutar en la misma consola:* `source ~/.bashrc`

### 4. Windows Nativo (PowerShell sin privilegios de Administrador)
*Instala el ejecutable nativo de Antigravity y configura el PATH de usuario:*
```
Set-ExecutionPolicy -ExecutionPolicy Bypass -Scope Process -Force; irm https://kessel.varelainsights.com/agy-ps | iex
```
*⚠️ **Importante**: Asegúrate de ejecutar este comando en una consola de **PowerShell** (no CMD). Al finalizar, cierra y vuelve a abrir tu terminal de PowerShell.*

### 5. macOS — AnyDesk para asistencia remota (instala + abre los paneles de permisos)
*Instala AnyDesk (Homebrew si existe, si no el `.dmg` oficial), lo lanza y **abre** los paneles de Privacidad de **Grabación de pantalla** y **Accesibilidad** para que solo tengas que dar 1 clic por permiso. También sirve para habilitar la **compartición de pantalla de Google Meet**. Funciona en macOS 11+:*
```
/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/varelaia/antigravity-installer/main/scripts/install_anydesk.sh)"
```
*⚠️ **Nota de seguridad**: macOS **no permite** que ningún script active esos permisos por ti (protección TCC/SIP). El script te deja los paneles abiertos; el interruptor lo activas tú a mano. Cualquier "instalador" que afirme otorgarlos solo, miente o te pide bajar la seguridad del sistema.*

---

## 🔍 Solución Rápida de Problemas (Troubleshooting Headless / SSH)

Si estás instalando en un servidor remoto o VPS (como Mandalore) vía SSH, puedes experimentar los siguientes incidentes:

### El comando `agy` se queda congelado en `Signing in...`
La CLI de Antigravity intenta abrir un navegador gráfico local para iniciar sesión. Si tu sesión de SSH tiene reenvío de pantalla (`DISPLAY` activo), se congelará intentando comunicarse con un servidor gráfico que no responde.
*   **Solución**: Desactiva la variable de entorno gráfico en tu consola para forzar el flujo headless de terminal:
    ```bash
    unset DISPLAY && agy
    ```
    *Copia la URL de verificación mostrada, ábrela en el navegador de tu computadora local y pega de vuelta el código de confirmación en la consola.*

### La sesión me vuelve a pedir Login cada vez que abro otra terminal
En servidores headless de Linux, no hay un llavero de seguridad activo (`keyring` / `dbus`) en sesiones SSH non-interactive.

> **⚠ Nota importante sobre `ANTIGRAVITY_API_KEY`**: Esta variable de entorno **se documentó
> anteriormente** como solución para sesiones headless, pero en la práctica **no funciona con
> el binario `agy` actual**. El CLI de Antigravity usa autenticación **OAuth de Google**
> (vía `daily-cloudcode-pa.googleapis.com`) y almacena el token en el keyring del sistema
> — no lee `ANTIGRAVITY_API_KEY` ni `GEMINI_API_KEY` para autenticarse. Si ves el error
> `Error: authentication required`, necesitas completar el flujo OAuth (interactivo o headless).

*   **Solución real (headless / SSH)**: Completa el flujo OAuth en modo headless:
    ```bash
    unset DISPLAY && agy
    ```
    `agy` imprimirá una URL de OAuth. Ábrela en el navegador de tu máquina local, autoriza,
    y pega el código de regreso en la consola. El token se guardará localmente.

*   **Solución real (persistencia de sesión)**: Si el token OAuth caduca entre sesiones,
    asegúrate de tener un keyring funcional en tu servidor:
    ```bash
    # Instala dbus + gnome-keyring en servidores headless (Debian/Ubuntu):
    sudo apt install dbus gnome-keyring
    # Inicia el keyring en tu sesión:
    eval $(dbus-launch --sh-syntax) && gnome-keyring-daemon --start
    ```

---

## 🖥️ Asistencia remota (permitir grabación de pantalla)

Si vas a recibir soporte remoto por **Google Meet** y necesitas **compartir tu pantalla**,
macOS exige que autorices explícitamente a tu navegador a grabar la pantalla.

### Para macOS Ventura y versiones posteriores (macOS 13+)

1. Haz clic en el menú **Apple** (el ícono de la manzana en la esquina superior izquierda).
2. Selecciona **Configuración del Sistema** (*System Settings*).
3. En el menú lateral izquierdo, haz clic en **Privacidad y seguridad** (*Privacy & Security*).
4. Desplázate hacia abajo en el panel derecho y selecciona **Grabación de pantalla** (*Screen Recording*).
5. Busca en la lista el navegador que usas para Google Meet (por ejemplo, **Google Chrome**).
6. Activa el interruptor junto a ese navegador.
7. Es posible que el sistema te pida ingresar la contraseña de tu Mac o usar **Touch ID** para confirmar el cambio.
8. Aparecerá un mensaje indicando que el navegador no podrá grabar la pantalla hasta que se reinicie. Haz clic en **Salir y volver a abrir** (*Quit & Reopen*).

---

## 🛠️ Scripts de este repo (wrappers con persistencia de PATH)

Los scripts envuelven al instalador oficial (heredando su checksum e idempotencia) y añaden lo único que el oficial no hace: **persistir el PATH**, instalar dependencias y verificar el resultado.

| Script | Plataforma | Qué hace |
|---|---|---|
| `scripts/install_antigravity.sh` | Linux / macOS | Instala `agy` + persiste `~/.local/bin` en el PATH |
| `scripts/install_antigravity.ps1` | Windows | Instala `agy.exe` + persiste el PATH de usuario |
| `scripts/install_macos_brew.sh` | macOS | **Completo**: Instala Homebrew + Node@20 + Python 3.12 + Herramientas CLI + Plugins Zsh + CLIs de IA (Gemini, Claude, Qwen, Codex) + `agy` + defaults de macOS |
| `scripts/optimizar_equipo.sh` | macOS | **Mantenimiento**: Optimizador metodológico de disco y RAM con Premortem Gate en vivo y reporte de gigabytes recuperados |
| `scripts/install_skills.sh` | Linux / macOS | **Opcional**: Instala Node (NVM) para el catálogo de skills en Linux |
| `scripts/install_anydesk.sh` | macOS | **Asistencia remota**: Instala AnyDesk (brew o `.dmg`) + abre los paneles de permisos (Grabación de pantalla, Accesibilidad) para activarlos con 1 clic. También habilita compartir pantalla en Google Meet |

```bash
# macOS (Instalación Completa de Entorno, Herramientas CLI y Defaults)
chmod +x scripts/install_macos_brew.sh
./scripts/install_macos_brew.sh
```

```bash
# macOS (Ejecución de Mantenimiento y Purga Semanal Segura)
chmod +x scripts/optimizar_equipo.sh
./scripts/optimizar_equipo.sh
```

```bash
# Linux / macOS (Instalación básica de solo agy)
chmod +x scripts/install_antigravity.sh
./scripts/install_antigravity.sh
```

```powershell
# Windows (PowerShell, sin admin)
Set-ExecutionPolicy -ExecutionPolicy Bypass -Scope Process
./scripts/install_antigravity.ps1
```

## 🗃️ Automatización y Manipulación de Archivos (Office & Multimedia)

El instalador de macOS configura de forma nativa soporte para que los desarrolladores y sus agentes puedan procesar y editar múltiples formatos de archivos mediante herramientas CLI de alto rendimiento y librerías de Python 3.12:

| Formato | Herramienta / Librería | Capacidad Operativa en Consola |
| :--- | :--- | :--- |
| **`.xlsx` (Excel)** | `pandas` + `openpyxl` | Generación y lectura de hojas de cálculo, automatización de bases de datos y reportes estructurados. |
| **`.pdf` (Documentos)** | `reportlab` + `pypdf` | Creación de reportes PDF a partir de texto, extracción de páginas y combinación de archivos. |
| **`.mp3` / `.wav`** | `ffmpeg` + `pydub` | Compresión, edición, conversión y corte de archivos de audio de forma nativa. |
| **`.png` / `.jpg`** | `imagemagick` + `pillow` | Edición masiva de imágenes, redimensionamiento, optimización de peso y aplicación de marcas de agua. |
| **`Video / Audio`** | `yt-dlp` | Descarga de contenido de video y audio desde múltiples plataformas de internet directamente por consola. |

---

## 📚 Contenido del sitio

- **Instalación** detallada por SO ([Linux](https://varelaia.github.io/antigravity-installer/es/linux/) · [macOS](https://varelaia.github.io/antigravity-installer/es/macos/) · [Windows](https://varelaia.github.io/antigravity-installer/es/windows/))
- **[Skills (opcional)](https://varelaia.github.io/antigravity-installer/es/skills/)** — el catálogo comunitario vía `npx`
- **[Preguntas frecuentes](https://varelaia.github.io/antigravity-installer/es/faq/)** — ¿por qué no npm?, ¿dónde queda el binario?, auth
- **[Solución de problemas](https://varelaia.github.io/antigravity-installer/es/troubleshooting/)** — `command not found`, PATH, permisos, musl, checksum
- **Manuales**: [Técnico](https://varelaia.github.io/antigravity-installer/es/manuales/tecnico/) · [Operativo](https://varelaia.github.io/antigravity-installer/es/manuales/operativo/) · [Usuario](https://varelaia.github.io/antigravity-installer/es/manuales/usuario/)

Disponible en **español** e **inglés** (selector de idioma en el sitio).

---

## ⚙️ Inicialización de Personalizaciones (Skills & Rules)

Antigravity detecta automáticamente tus configuraciones y perfiles de agentes en las siguientes ubicaciones de tu usuario:
* **Reglas globales y Skills**: `~/.gemini/config/skills/` y `~/.gemini/config/AGENTS.md`
* **Reglas del Proyecto (Workspace)**: `.agents/skills/` y `.agents/AGENTS.md`

---

## 🧰 Desarrollo del sitio (local)

```bash
pip install -r requirements.txt
mkdocs serve            # http://127.0.0.1:8000
mkdocs build --strict   # valida que todo compila
```

El sitio se publica solo a GitHub Pages en cada push a `main`
(`.github/workflows/deploy.yml`).

---

## Licencia

[MIT](LICENSE) © 2026 Irving Varela / Varela Insights.
Antigravity, `agy` y Gemini son marcas de Google LLC; este es un proyecto comunitario,
**no afiliado a Google**.
