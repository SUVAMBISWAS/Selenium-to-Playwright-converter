# 🔍 Findings: Research & Discoveries

## 📅 2026-03-01
- Project initialized.
- B.L.A.S.T. Protocol 0 started.
- Target: Selenium (Java) with TestNG to Playwright (TS/JS).
- **North Star:** A converter that takes TestNG Selenium Java code as input and outputs Playwright code in TypeScript/JavaScript.
- **Source of Truth:** User enters Selenium Java code directly via a UI.
- **Delivery Payload:** Converted code is shown in the UI and saved to a new directory (e.g., `output/`).
- **Behavioral Rules:** Prioritize readability over strict 1:1 mapping; convert entire test classes (TestNG annotations, locators, assertions).

## 📅 2026-03-01 (Phase 2 & 3)
- Verified Ollama connectivity via PowerShell.
- Successfully called `gemma3:1b` for code conversion.
- **Discovery:** `gemma3:1b` struggles with complex syntax translation (often echoes Java code or uses incorrect TS imports). Recommend `deepseek-r1:8b` for higher reliability in production logic.
- Implemented `tools/converter.ps1` as the primary execution engine.

## 📅 2026-03-01 (Phase 4)
- Built a premium UI in `ui/` using HTML/CSS/JS with glassmorphism design.
- **Discovery:** Browser-based UI calls to Ollama (localhost:11434) require CORS authorization.
- **Action Required:** To use the UI, set the environment variable `OLLAMA_ORIGINS="*"` in Windows and restart Ollama.
- UI supports model selection (Gemma vs. DeepSeek) and code export.
