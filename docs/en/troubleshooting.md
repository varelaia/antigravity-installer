---
title: "Antigravity CLI (agy) troubleshooting"
description: "Common errors when installing Antigravity CLI and how to resolve them: agy command not found, PATH, permissions, checksum, macOS quarantine, musl."
---

# Troubleshooting

## `antigravity: command not found` (you tried the wrong name)

You ran the official installer, it finished with no errors (checksum verified,
PATH appended to `~/.bashrc`/`~/.profile`) — and `antigravity --version` still
says `command not found`. **Nothing failed**: the command isn't called
`antigravity`, it's called **`agy`**.

```bash
agy --version
```

!!! info "Why it's confusing"
    The product, the domain (`antigravity.google`), and the installer itself
    are all called "Antigravity" — but the binary left in `~/.local/bin/` is
    `agy`. It's almost everyone's first question on a fresh install, and it
    can make a successful install look like a failed one.

## `agy: command not found` / `agy not recognized`

The binary **was installed** — what's failing is the `PATH` (your terminal just can't find it
yet). **Don't reinstall** — it's a path problem, not an install problem. The binary lives at
**`~/.local/bin/agy`** (on Windows: `%LOCALAPPDATA%\agy\bin\agy.exe`).

=== "Linux / macOS"

    ```bash
    # 1) Confirm the binary exists:
    ls -l ~/.local/bin/agy
    # 2) Add to PATH and reload:
    echo 'export PATH="$HOME/.local/bin:$PATH"' >> ~/.bashrc   # or ~/.zshrc
    source ~/.bashrc                                            # or ~/.zshrc
    ```

=== "Windows"

    Open a **new** terminal (the PATH doesn't update in the current session). If it's still
    not recognized, check that `%LOCALAPPDATA%\agy\bin` is on the user PATH
    ([see Windows](windows.md)).

!!! info "Why it happens"
    A script cannot change the `PATH` of the terminal that invoked it. You always need
    a **new terminal** or `source` after installing.

!!! danger "Don't conclude 'it didn't install' if `which agy` returns nothing"
    An empty `which agy`, or a `find` that finds nothing, does **NOT** mean the install
    failed — it almost always means you **looked in the wrong place**. The binary is at
    **`~/.local/bin/agy`**, not `~/.antigravity/` or `/usr/local/bin`. Always check with
    `ls -l ~/.local/bin/agy` (or run `~/.local/bin/agy --version`); **never** infer "not
    installed" from a `which`/`find` in other paths.

!!! warning "macOS: the official installer says `~/.bashrc`, but macOS uses `zsh`"
    Google's official installer (`curl … | bash`) runs under `bash` and suggests adding the
    PATH to `~/.bashrc`. But since macOS Catalina the default shell is **`zsh`**, which **does
    not read `~/.bashrc`** → the binary is installed at `~/.local/bin/agy` but no new terminal
    finds it. The fix is to use **`~/.zshrc`**:

    ```bash
    # 1) Check your shell (on macOS it's usually /bin/zsh):
    echo $SHELL
    # 2) Confirm the binary runs via its absolute path:
    ~/.local/bin/agy --version
    # 3) Add the PATH to the correct zsh file and reload:
    echo 'export PATH="$HOME/.local/bin:$PATH"' >> ~/.zshrc
    source ~/.zshrc
    ```

    You don't need to delete the line left in `~/.bashrc`; it's harmless. Our wrapper
    `scripts/install_antigravity.sh` already detects the shell and writes to the correct file.

## `agy --version` prints nothing

Almost always the same PATH problem: you're invoking an `agy` that doesn't exist in this
session. Try with the absolute path:

```bash
~/.local/bin/agy --version
```

If it does print with the absolute path, it's PATH (see above).

## `Write Error: Permission denied`

The installer couldn't write to `~/.local/bin`. Install in another directory:

```bash
curl -fsSL https://antigravity.google/cli/install.sh | bash -s -- --dir "$HOME/bin"
```

Remember to add that directory to your `PATH`.

## `Security Halt: checksum does not match`

The installer detected that the downloaded file doesn't match the expected SHA512
checksum. **Don't ignore it.** Retry (it may have been a corrupt download); if it persists,
check your network/proxy/firewall or a possible server-side problem.

## macOS: "Apple cannot check it for malicious software"

Remove Gatekeeper quarantine:

```bash
xattr -d com.apple.quarantine ~/.local/bin/agy
```

## `Either curl or wget is required`

Install one of the two:

```bash
sudo apt install -y curl     # Debian/Ubuntu
sudo dnf install -y curl     # Fedora
```

## "Already installed" but I want to reinstall

The installer is idempotent. To force a clean install, delete the binary first:

```bash
rm ~/.local/bin/agy                       # Linux/macOS
Remove-Item "$env:LOCALAPPDATA\agy\bin\agy.exe" -Force   # Windows (PowerShell)
```

## Linux musl / Alpine: the binary won't run

The official installer detects musl automatically. If you downloaded it by hand, make sure
to use the `linux_<arch>_musl` variant. More detail in the [Technical manual](manuales/tecnico.md).

## macOS: `agy --version` works but `agy` "does nothing" (crash on macOS &lt; 12)

Typical symptom: `agy --version` prints the version, but `agy` (or `agy -p "hi"`) **returns
to the prompt showing nothing** — no output, no visible error. The real error is in the log:

```bash
tail -40 ~/.gemini/antigravity-cli/cli.log
```

If you see something like:

```
dyld: Symbol not found: _SecTrustCopyCertificateChain
  Referenced from: /Users/<your-user>/.local/bin/agy (which was built for Mac OS X 12.0)
```

…it's a **macOS version incompatibility**, not a PATH, permissions, or library problem:

- `agy` is built for **macOS 12.0 (Monterey)**. The `_SecTrustCopyCertificateChain` symbol is
  an API Apple introduced in macOS 12.0.
- On **macOS 11 (Big Sur) or earlier** that symbol doesn't exist → as soon as `agy` makes an
  **HTTPS** connection (verifying the TLS certificate) it **crashes** (SIGABRT). That's why
  `--version` (no network) works, but any real action dies.

**Always check your version first:**

```bash
sw_vers
```

**Fix:** it's an OS incompatibility — **no installable library fixes it**. Update macOS to
**12.0+** (System Settings → Software Update) or use a newer Mac (or Linux / Windows).

## macOS: allow screen recording for remote assistance (Google Meet)

If you're going to receive remote support over **Google Meet** and need to **share your
screen**, macOS requires you to explicitly authorize your browser to record the screen.

!!! note "For macOS Ventura and later (macOS 13+)"
    1. Click the **Apple** menu (the apple icon in the top-left corner).
    2. Select **System Settings**.
    3. In the left sidebar, click **Privacy & Security**.
    4. Scroll down in the right pane and select **Screen Recording**.
    5. Find the browser you use for Google Meet in the list (for example, **Google Chrome**).
    6. Turn on the switch next to that browser.
    7. The system may ask you to enter your Mac password or use **Touch ID** to confirm the change.
    8. A message will appear saying the browser can't record the screen until it's restarted. Click **Quit & Reopen**.

## macOS: remote assistance with AnyDesk (1 command)

If `agy` can't run on the Mac (for example, on **macOS 11** — see the crash section above) or
you simply need someone to assist you by viewing your screen, **AnyDesk** does work on
**macOS 11+**. This repo ships a script that installs it and opens the permission panes for you:

```bash
/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/varelaia/antigravity-installer/main/scripts/install_anydesk.sh)"
```

The script installs AnyDesk (Homebrew if present, else the official `.dmg`), launches it, and
**opens** the **Screen Recording** and **Accessibility** panes.

!!! warning "macOS won't let a script grant these permissions — by design (TCC/SIP)"
    **Screen Recording** and **Accessibility** permissions can only be enabled by the user, by
    hand. The script **opens** the exact pane; you give **one click** per permission: enable
    **AnyDesk**, and also your **browser** (Chrome/Safari) if you're going to share your screen
    in Google Meet. No installer can flip them for you without corporate MDM or disabling SIP —
    anyone claiming otherwise is lying or asking you to lower your system's security.

    When done, give whoever assists you your AnyDesk **9-digit number**.

---

Your case isn't here? Open an *issue* on
[GitHub](https://github.com/varelaia/antigravity-installer/issues).
