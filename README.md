# 🚀 Selenium to Playwright Converter

A deterministic, AI-powered tool designed to transform legacy **TestNG Selenium Java** test suites into modern, high-quality **Playwright TypeScript/JavaScript** code.

## 🎯 Project Overview
This tool leverages local LLMs (via Ollama) to perform intelligent code translation while maintaining high standards for readability and best practices (Page Object Model, modern locators, etc.).

### 🏗️ 3-Layer Architecture (A.N.T.)
- **Layer 1: Architecture (`architecture/`):** Contains Standard Operating Procedures (SOPs) for the conversion logic.
- **Layer 2: Navigation:** Handled by the AI reasoning layer to route data between inputs and tools.
- **Layer 3: Tools (`tools/`):** Deterministic PowerShell and Python scripts that execute the core logic.

---

## 📊 Process Flow
Below is the architectural flow of how a Selenium Java snippet becomes a Playwright script:

```mermaid
graph TD
    A[User Input: Selenium Java] --> B{UI Interaction}
    B --> C[Frontend: app.js]
    C --> D[API Call: Local Ollama]
    D --> E[Model: gemma3:1b / deepseek-r1:8b]
    E --> F[Prompt Engineering: conversion_sop.md]
    F --> G[Code Generation]
    G --> H[Post-Processing & Formatting]
    H --> I[Output: Playwright TS/JS]
    I --> J[Save to /output/ directory]
```

---

## ✨ Features
- **Premium UI:** Modern dark-mode interface with glassmorphism and neon accents.
- **Local AI Power:** Uses **Ollama** to run models locally, ensuring your code never leaves your machine.
- **Smart Mapping:** Automatically converts `@Test`, `@BeforeMethod`, and `@DataProvider` into Playwright equivalents.
- **Readability First:** Prioritizes modern Playwright patterns (like `waitForSelector`) over legacy 1:1 mappings.
- **Export Ready:** One-click copy or download your converted `.ts` or `.js` files.

---

## 🛠️ Installation & Setup

### 1. Prerequisites
- **Ollama:** Installed and running on your machine.
- **Models:** Pull the recommended models:
  ```bash
  ollama pull gemma3:1b
  ollama pull deepseek-r1:8b
  ```

### 2. CORS Configuration (Mandatory for UI)
To allow the browser-based UI to communicate with your local Ollama instance, open PowerShell as Administrator and run:
```powershell
[Environment]::SetEnvironmentVariable("OLLAMA_ORIGINS", "*", "User")
```
**Important:** Restart the Ollama application after setting this variable.

### 3. Running the Project
The project includes a lightweight PowerShell web server. To start it:
1. Navigate to the project root.
2. Run the following command:
   ```powershell
   powershell -ExecutionPolicy Bypass -File tools/server.ps1 -Port 8081
   ```
3. Open your browser to: **[http://localhost:8081](http://localhost:8081)**

---

## 📝 Usage
1. Paste your **TestNG Selenium Java** code into the "Source Input" pane.
2. Select your preferred **Target Engine** (e.g., DeepSeek R1: 8B).
3. Choose the **Output Language** (TypeScript/JavaScript).
4. Click **CONVERT**.
5. Copy or Download the generated code from the "Generated Output" pane.

---

## 📜 Project Constitution
This project follows the **B.L.A.S.T.** protocol (Blueprint, Link, Architect, Stylize, Trigger) for deterministic and self-healing automation. See `gemini.md` for full architectural invariants.

---

## 🤝 Maintenance
For updates or fixes, refer to the **Maintenance Log** in `gemini.md`.
- **Created By:** SUVAM BISWAS
- **Version:** 1.0.0
