---
title: "Solución de problemas de Antigravity CLI (agy)"
description: "Errores comunes al instalar Antigravity CLI y cómo resolverlos: agy command not found, PATH, permisos, checksum, cuarentena de macOS, musl."
---

# Solución de problemas

## `antigravity: command not found` (probaste el nombre equivocado)

Corriste el instalador oficial, terminó sin errores (checksum verificado, PATH
añadido a `~/.bashrc`/`~/.profile`) — y aun así `antigravity --version` dice
`command not found`. **No falló nada**: el comando no se llama `antigravity`,
se llama **`agy`**.

```bash
agy --version
```

!!! info "Por qué confunde"
    El producto, el dominio (`antigravity.google`) y el propio instalador se
    llaman "Antigravity" — pero el binario que queda en `~/.local/bin/` es
    `agy`. Es la primera duda de casi todo el que instala por primera vez, y
    puede hacerte creer que la instalación falló cuando en realidad terminó
    bien.

## `agy: command not found` / `agy no se reconoce`

El binario **sí se instaló**; lo que falla es el `PATH` (la terminal aún no lo encuentra).
**No reinstales** — es un problema de ruta, no de instalación. El binario queda en
**`~/.local/bin/agy`** (en Windows: `%LOCALAPPDATA%\agy\bin\agy.exe`).

=== "Linux / macOS"

    ```bash
    # 1) Confirma que el binario existe:
    ls -l ~/.local/bin/agy
    # 2) Añade al PATH y recarga:
    echo 'export PATH="$HOME/.local/bin:$PATH"' >> ~/.bashrc   # o ~/.zshrc
    source ~/.bashrc                                            # o ~/.zshrc
    ```

=== "Windows"

    Abre una terminal **nueva** (el PATH no se actualiza en la sesión actual). Si sigue
    sin reconocerse, revisa que `%LOCALAPPDATA%\agy\bin` esté en el PATH de usuario
    ([ver Windows](windows.md)).

!!! info "Por qué pasa"
    Un script no puede cambiar el `PATH` de la terminal que lo invocó. Siempre necesitas
    una **terminal nueva** o `source` tras instalar.

!!! danger "NO concluyas 'no se instaló' si `which agy` no devuelve nada"
    Un `which agy` vacío, o un `find` que no encuentra nada, **NO** significa que la
    instalación falló — casi siempre significa que **buscaste en el lugar equivocado**. El
    binario está en **`~/.local/bin/agy`**, no en `~/.antigravity/` ni en `/usr/local/bin`.
    Comprueba SIEMPRE con `ls -l ~/.local/bin/agy` (o corre `~/.local/bin/agy --version`);
    **nunca** deduzcas "no instalado" desde un `which`/`find` en otras rutas.

!!! warning "macOS: el instalador oficial dice `~/.bashrc`, pero macOS usa `zsh`"
    El instalador oficial de Google (`curl … | bash`) corre bajo `bash` y sugiere añadir el
    PATH a `~/.bashrc`. Pero desde macOS Catalina el shell por defecto es **`zsh`**, que **no
    lee `~/.bashrc`** → el binario queda instalado en `~/.local/bin/agy` pero ninguna terminal
    nueva lo encuentra. La solución es usar **`~/.zshrc`**:

    ```bash
    # 1) Verifica tu shell (en macOS suele ser /bin/zsh):
    echo $SHELL
    # 2) Confirma que el binario ejecuta por ruta absoluta:
    ~/.local/bin/agy --version
    # 3) Añade el PATH al archivo correcto de zsh y recarga:
    echo 'export PATH="$HOME/.local/bin:$PATH"' >> ~/.zshrc
    source ~/.zshrc
    ```

    No hace falta borrar la línea que quedó en `~/.bashrc`; es inofensiva. Nuestro wrapper
    `scripts/install_antigravity.sh` ya detecta el shell y escribe en el archivo correcto.

## `agy --version` no imprime nada

Casi siempre es el mismo problema de PATH: estás invocando un `agy` que no existe en esta
sesión. Prueba con la ruta absoluta:

```bash
~/.local/bin/agy --version
```

Si con ruta absoluta sí imprime, es PATH (ver arriba).

## `Write Error: Permission denied`

El instalador no pudo escribir en `~/.local/bin`. Instala en otro directorio:

```bash
curl -fsSL https://antigravity.google/cli/install.sh | bash -s -- --dir "$HOME/bin"
```

Recuerda añadir ese directorio a tu `PATH`.

## `Security Halt: checksum does not match`

El instalador detectó que el archivo descargado no coincide con el checksum SHA512
esperado. **No lo ignores.** Reintenta (pudo ser una descarga corrupta); si persiste,
revisa tu red/proxy/firewall o un posible problema en el servidor.

## macOS: "Apple no puede comprobar si contiene malware"

Quita la cuarentena de Gatekeeper:

```bash
xattr -d com.apple.quarantine ~/.local/bin/agy
```

## `Either curl or wget is required`

Instala uno de los dos:

```bash
sudo apt install -y curl     # Debian/Ubuntu
sudo dnf install -y curl     # Fedora
```

## "Ya está instalado" pero quiero reinstalar

El instalador es idempotente. Para forzar una instalación limpia, borra el binario primero:

```bash
rm ~/.local/bin/agy                       # Linux/macOS
Remove-Item "$env:LOCALAPPDATA\agy\bin\agy.exe" -Force   # Windows (PowerShell)
```

## Linux musl / Alpine: el binario no ejecuta

El instalador oficial detecta musl automáticamente. Si lo descargaste a mano, asegúrate de
usar la variante `linux_<arch>_musl`. Más detalle en el [Manual técnico](manuales/tecnico.md).

## macOS: `agy --version` funciona pero `agy` "no hace nada" (crash en macOS &lt; 12)

Síntoma típico: `agy --version` imprime la versión, pero `agy` (o `agy -p "hola"`) **regresa
al prompt sin mostrar nada** — ni salida ni error visible. El error real queda en el log:

```bash
tail -40 ~/.gemini/antigravity-cli/cli.log
```

Si ves algo como:

```
dyld: Symbol not found: _SecTrustCopyCertificateChain
  Referenced from: /Users/<tu-usuario>/.local/bin/agy (which was built for Mac OS X 12.0)
```

…es **incompatibilidad de versión de macOS**, no un problema de PATH, permisos ni librerías:

- `agy` está compilado para **macOS 12.0 (Monterey)**. El símbolo `_SecTrustCopyCertificateChain`
  es una API que Apple introdujo en macOS 12.0.
- En **macOS 11 (Big Sur) o anterior** ese símbolo no existe → en cuanto `agy` hace una conexión
  **HTTPS** (verificar el certificado TLS) **crashea** (SIGABRT). Por eso `--version` (que no
  usa red) sí funciona, pero cualquier acción real muere.

**Verifica tu versión SIEMPRE primero:**

```bash
sw_vers
```

**Solución:** es incompatibilidad de sistema operativo — **no hay librería instalable que lo
arregle**. Actualiza macOS a **12.0+** (Ajustes → Actualización de software) o usa un Mac más
nuevo (o Linux / Windows).

## macOS: permitir grabación de pantalla para asistencia remota (Google Meet)

Si vas a recibir soporte remoto por **Google Meet** y necesitas **compartir tu pantalla**,
macOS exige que autorices explícitamente a tu navegador a grabar la pantalla.

!!! note "Para macOS Ventura y versiones posteriores (macOS 13+)"
    1. Haz clic en el menú **Apple** (el ícono de la manzana en la esquina superior izquierda).
    2. Selecciona **Configuración del Sistema** (*System Settings*).
    3. En el menú lateral izquierdo, haz clic en **Privacidad y seguridad** (*Privacy & Security*).
    4. Desplázate hacia abajo en el panel derecho y selecciona **Grabación de pantalla** (*Screen Recording*).
    5. Busca en la lista el navegador que usas para Google Meet (por ejemplo, **Google Chrome**).
    6. Activa el interruptor junto a ese navegador.
    7. Es posible que el sistema te pida ingresar la contraseña de tu Mac o usar **Touch ID** para confirmar el cambio.
    8. Aparecerá un mensaje indicando que el navegador no podrá grabar la pantalla hasta que se reinicie. Haz clic en **Salir y volver a abrir** (*Quit & Reopen*).

## macOS: asistencia remota con AnyDesk (1 comando)

Si `agy` no puede correr en el Mac (por ejemplo, en **macOS 11** — ver la sección del crash
más arriba) o simplemente necesitas que alguien te asista viendo tu pantalla, **AnyDesk** sí
funciona en **macOS 11+**. Este repo trae un script que lo instala y te abre los paneles de
permisos:

```bash
/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/varelaia/antigravity-installer/main/scripts/install_anydesk.sh)"
```

El script instala AnyDesk (Homebrew si existe, si no el `.dmg` oficial), lo lanza y **abre**
los paneles de **Grabación de pantalla** y **Accesibilidad**.

!!! warning "macOS no deja que un script otorgue estos permisos — es por diseño (TCC/SIP)"
    Los permisos de **Grabación de pantalla** y **Accesibilidad** solo los activa el usuario
    a mano. El script te **abre** el panel exacto; tú das **1 clic** por permiso: activa
    **AnyDesk**, y también tu **navegador** (Chrome/Safari) si vas a compartir pantalla en
    Google Meet. Ningún instalador puede palomearlos solo sin MDM corporativo ni desactivar
    SIP — cualquiera que diga lo contrario, miente o te pide bajar la seguridad del sistema.

    Al terminar, dale a quien te asiste tu **número de 9 dígitos** de AnyDesk.

---

¿Tu caso no está aquí? Abre un *issue* en
[GitHub](https://github.com/varelaia/antigravity-installer/issues).
