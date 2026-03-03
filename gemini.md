# 📜 Gemini: The Project Constitution

## 🎯 Project Overview
**Project Name:** Selenium to Playwright Converter
**Core Mission:** Build a deterministic tool that converts TestNG Selenium Java code (input) into high-quality Playwright TypeScript/JavaScript code (output).
**North Star:** Seamlessly transform legacy TestNG Selenium test suites into modern Playwright scripts.

## 🏗️ Architectural Invariants
1. **3-Layer Architecture:**
   - **Layer 1: Architecture (`architecture/`):** MD files describing SOPs and logic.
   - **Layer 2: Navigation:** LLM reasoning and routing.
   - **Layer 3: Tools (`tools/`):** Deterministic scripts (Python/Node.js) for execution.
2. **Data-First:** No tools are built before schemas are defined here.
3. **Self-Healing:** All errors must result in an update to the Architecture layer to prevent recurrence.

## 📊 Data Schemas
### Input Schema (Selenium Java)
```json
{
  "sourceCode": "string", // Raw TestNG Selenium Java code
  "options": {
    "language": "typescript" | "javascript",
    "outputDir": "string"
  }
}
```

### Output Schema (Playwright TS/JS)
```json
{
  "status": "success" | "error",
  "convertedCode": "string", // The final Playwright script
  "filesCreated": ["string"], // Paths to saved files
  "logs": ["string"], // Info/Warning logs during conversion
  "error": "string | null"
}
```

## 🛠️ Behavioral Rules
1. Never guess business logic.
2. Maintain high code quality and best practices for Playwright (Page Object Model, Locators, etc.).
3. Prioritize TypeScript for the Playwright output.
4. Ensure converted code is readable and maintainable.
5. **Readability First:** If a direct 1:1 mapping is ugly (e.g., long Thread.sleep), use modern Playwright patterns (e.g., waitForSelector).
6. **UI Integration:** The system must provide a visual interface for input/output.

## 📝 Maintenance Log
- **2026-03-01:** Project initialized via B.L.A.S.T. Protocol 0.
- **2026-03-01:** Phase 1-5 completed. UI-based multi-LLM converter deployed on `localhost:8081`.
