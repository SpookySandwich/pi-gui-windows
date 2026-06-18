# 🎮 pi-gui Windows (中文版)

> [!NOTE]  
> 本仓库包含用于从 [SpookySandwich](https://github.com/SpookySandwich) 的 Windows 分支构建 **`pi-gui`** Electron 客户端（`pi` 编程智能体桌面的运行时）的自动化构建脚本与指南。

上游官方的 [minghinmatthewlam/pi-gui](https://github.com/minghinmatthewlam/pi-gui) 目前仅提供 **macOS** 和 **Linux** 的预编译版本。本仓库提供基于您的 Windows 支持分支打包的 `.exe` 预编译安装包。

[English version (英文版)](README.md)

---

## 🚀 快速安装

1. 访问 [Releases (发布页面)](https://github.com/SpookySandwich/pi-gui-windows/releases)。
2. 下载最新的 `pi-gui Setup <version>.exe` 安装包。
3. 双击下载的文件即可在 Windows 上进行安装。

---

## 🛠️ 源码构建 (可选)

如果您希望自行编译和打包安装包，可以使用我们提供的自动化构建脚本：

### 前提条件
请确保您的 Windows 系统上已安装以下工具：
1. **[Git](https://git-scm.com/)**
2. **[Node.js](https://nodejs.org/)** (推荐 v18 或更高版本)
3. **[PNPM](https://pnpm.io/)** (通过 Node 运行 `npm i -g pnpm` 安装)

### 构建步骤
1. 克隆本仓库。
2. 双击运行 **`build.bat`** (或在 PowerShell 中运行 `build.ps1`)。
3. 脚本会自动克隆分支、安装依赖，并在以下路径中生成新的 `.exe` 安装程序：
   ```text
   pi-gui/apps/desktop/dist/
   ```

---

## 🔗 相关链接

- **Windows 支持分支:** [SpookySandwich/pi-gui (windows-port)](https://github.com/SpookySandwich/pi-gui/tree/windows-port)
- **官方上游仓库:** [minghinmatthewlam/pi-gui](https://github.com/minghinmatthewlam/pi-gui)
- **原始合并请求 (Pull Request):** [Pull Request #38 (Add Windows Support)](https://github.com/minghinmatthewlam/pi-gui/pull/38)

---

> [!IMPORTANT]  
> **🤖 AI 声明**  
> 本项目的自动化脚本、文档结构以及打包发布流程均由 AI 辅助开发与生成。
