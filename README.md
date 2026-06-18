# 🎮 pi-gui Windows

> [!NOTE]  
> This repository hosts the Windows installer and build guides for the **`pi-gui`** Electron shell (desktop runtime for the `pi` coding agent).

Upstream [minghinmatthewlam/pi-gui](https://github.com/minghinmatthewlam/pi-gui) only provides official pre-compiled releases for **macOS** and **Linux**. This repository provides the pre-packaged Windows version built from [SpookySandwich](https://github.com/SpookySandwich)'s Windows support port.

[中文版阅读 (Chinese version)](README_ZH.md)

---

## 🚀 Installation

1. Go to the [Releases](https://github.com/SpookySandwich/pi-gui-windows/releases) page.
2. Download the latest `pi-gui Setup <version>.exe` installer.
3. Run the installer on your Windows machine to install `pi-gui`.

---

## 🛠️ Building from Source (Optional)

If you prefer to compile and package the installer yourself, you can use the automated build scripts:

### Prerequisites
Make sure you have the following installed:
1. **[Git](https://git-scm.com/)**
2. **[Node.js](https://nodejs.org/)** (v18 or higher)
3. **[PNPM](https://pnpm.io/)** (Install globally via `npm i -g pnpm`)

### Steps
1. Clone this repository.
2. Double-click **`build.bat`** (or run `build.ps1` in PowerShell).
3. The script will automatically clone the fork, install dependencies, and generate a new `.exe` installer inside:
   ```text
   pi-gui/apps/desktop/dist/
   ```

---

## 🔗 Links

- **Windows Port Fork:** [SpookySandwich/pi-gui (windows-port)](https://github.com/SpookySandwich/pi-gui/tree/windows-port)
- **Upstream Repository:** [minghinmatthewlam/pi-gui](https://github.com/minghinmatthewlam/pi-gui)
- **Original Pull Request:** [Pull Request #38 (Add Windows Support)](https://github.com/minghinmatthewlam/pi-gui/pull/38)

---

> [!IMPORTANT]  
> **🤖 AI Acknowledgment**  
> This repository, including its automation scripts, documentation structure, and release packaging setup, was developed with the assistance of an AI coding agent.
