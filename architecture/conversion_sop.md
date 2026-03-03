# 📖 SOP: Selenium (Java/TestNG) to Playwright (TS/JS) Conversion

## 📋 Overview
This SOP defines the deterministic process for converting legacy Selenium Java tests using TestNG into modern Playwright scripts.

## 🤖 LLM Strategy (Ollama)
- **Model:** `gemma3:1b`
- **System Prompt:**
  ```text
  TARGET: Playwright TypeScript
  RULES:
  - Use 'test' and 'expect' from '@playwright/test'.
  - Use 'page.locator()' for all elements.
  - Use 'await' for all actions.
  - No explanations. No markdown. No intro text.
  - Convert Selenium 'By' to CSS selectors.
  
  EXAMPLE:
  Input: driver.findElement(By.id("u")).sendKeys("v");
  Output: await page.locator("#u").fill("v");
  ```

## 🛠️ Tooling
- **Tool:** `tools/converter.ps1`
- **Inputs:** Raw Java code via CLI or UI.
- **Outputs:** `.ts` or `.js` files in the `output/` directory.

## 🔄 Conversion Workflow
1. **Extraction:** Read the raw Java code.
2. **Analysis:** Identify TestNG annotations and Selenium WebDriver commands.
3. **Transformation:** Call Ollama API with the system prompt and source code.
4. **Post-Processing:**
   - Save the code to a file.
   - Verify syntax (optional).
   - Log any manual steps required (e.g., complex external dependencies).

## ⚠️ Edge Cases & Decisions
- **Thread.sleep:** Replace with `page.waitForTimeout` or ideally `waitForSelector`.
- **Select:** Use `page.selectOption`.
- **Alerts:** Use `page.on('dialog', ...)` listeners.
- **Frames:** Use `page.frameLocator`.
