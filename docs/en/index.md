---
title: "How to install Antigravity CLI (agy) on Linux, macOS and Windows"
description: "Complete guide to install Antigravity CLI, Google's agy command, on Linux, macOS and Windows. Scripts, manuals and troubleshooting."
---

<div class="vi-hero">
  <p class="vi-kicker">Varela Insights</p>
  <h2>Install <strong>Antigravity CLI</strong> without sudo</h2>
  <p class="vi-sub">Linux · macOS · Windows — verifiable one-liners, skills catalog, EN/ES manuals</p>
  <p><a class="vi-btn" href="#quick-install">Install now</a><a class="vi-btn vi-btn--ghost" href="https://github.com/varelaia/antigravity-installer">GitHub</a></p>
</div>


# How to install Antigravity CLI (`agy`)

**Antigravity CLI** is the terminal interface for Google's AI agent
[Antigravity](https://antigravity.google), invoked with the **`agy`** command. It brings
multi-step reasoning, multi-file editing and agent orchestration straight to your
terminal, optimized for keyboard-driven workflows and remote SSH sessions.

This guide explains how to install it **simply, quickly and verifiably** on
**Linux**, **macOS** and **Windows**, without administrator privileges.

!!! tip "In one sentence"
    Antigravity CLI is a **native Go binary**. It installs with a single command, **needs
    neither Node.js nor npm**, verifies its own SHA512 checksum and auto-updates.

## Quick install

=== "Linux / macOS"

    ```bash
    curl -fsSL https://antigravity.google/cli/install.sh | bash
    ```

=== "Windows (PowerShell)"

    ```powershell
    irm https://antigravity.google/cli/install.ps1 | iex
    ```

=== "Windows (CMD)"

    ```bat
    curl -fsSL https://antigravity.google/cli/install.cmd -o install.cmd && install.cmd && del install.cmd
    ```

Afterwards, open a **new** terminal and check:

```bash
agy --version
```

!!! warning "macOS: if it says `agy: command not found`, use `~/.zshrc` (not `~/.bashrc`)"
    The official installer runs under `bash` and suggests the PATH in `~/.bashrc`, but macOS
    uses **`zsh`**, which **does not read `~/.bashrc`**. Add it to `~/.zshrc` and reload:

    ```bash
    echo 'export PATH="$HOME/.local/bin:$PATH"' >> ~/.zshrc && source ~/.zshrc
    ```

    More detail in [Troubleshooting](troubleshooting.md).

## What do I need before I start?

| System | Prerequisite |
|---|---|
| **Linux / WSL** | `curl` or `wget` (`sudo apt install -y curl`) |
| **macOS** | **macOS 12.0 (Monterey)+** (check with `sw_vers`); nothing else — the installer removes quarantine. On macOS 11 or earlier `agy` [crashes](troubleshooting.md). |
| **Windows 10/11** | PowerShell 5.1+ (no admin required) |

## Choose your path

<div class="grid cards" markdown>

- :material-linux: **[Linux](linux.md)** — install, PATH, musl, WSL
- :material-apple: **[macOS](macos.md)** — Intel and Apple Silicon, Keychain, zsh
- :material-microsoft-windows: **[Windows](windows.md)** — PowerShell, CMD, user PATH
- :material-puzzle: **[Skills (optional)](skills.md)** — the community catalog via `npx`
- :material-help-circle: **[FAQ](faq.md)** — why not npm?
- :material-wrench: **[Troubleshooting](troubleshooting.md)** — common errors

</div>

## Why this site?

The official installer already handles the hard part well (verified download, platform
detection, auto-update). What it **doesn't** do is persist the binary on your `PATH`
or explain what happened. Here you'll find:

- **Wrapper scripts** that add idempotent PATH persistence on top of the official installer.
- **Manuals**: [technical](manuales/tecnico.md), [operational](manuales/operativo.md) and [user](manuales/usuario.md).
- Answers to the real questions: *where does the binary live? how do I update it? how do I uninstall it?*

> Community project by [Varela Insights](https://www.varelainsights.com). Not affiliated with Google.


<script type="application/ld+json">
{
  "@context": "https://schema.org",
  "@type": "SoftwareApplication",
  "name": "antigravity-installer",
  "applicationCategory": "DeveloperApplication",
  "operatingSystem": "Linux, macOS, Windows",
  "description": "Sudo-free installer for Google's Antigravity CLI (agy) plus AI coding CLIs (Gemini, Claude Code, Qwen, Codex) on Linux/WSL, macOS and Windows.",
  "inLanguage": "en",
  "url": "https://varelaia.github.io/antigravity-installer/",
  "sameAs": "https://github.com/varelaia/antigravity-installer",
  "license": "https://opensource.org/licenses/MIT",
  "offers": {
    "@type": "Offer",
    "price": "0",
    "priceCurrency": "USD"
  },
  "author": {
    "@type": "Organization",
    "name": "Varela Insights",
    "url": "https://www.varelainsights.com/",
    "founder": {
      "@type": "Person",
      "name": "Irving Varela"
    }
  }
}
</script>
