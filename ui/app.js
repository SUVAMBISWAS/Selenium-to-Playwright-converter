const OLLAMA_URL = 'http://localhost:11434/api/generate';

const elements = {
    inputCode: document.getElementById('input-code'),
    outputCode: document.getElementById('output-code'),
    convertBtn: document.getElementById('convert-btn'),
    btnText: document.querySelector('.btn-text'),
    loader: document.getElementById('loader'),
    modelSelect: document.getElementById('model-select'),
    langSelect: document.getElementById('lang-select'),
    ollamaStatus: document.getElementById('ollama-status'),
    statusMessage: document.getElementById('status-message'),
    copyBtn: document.getElementById('copy-btn'),
    downloadBtn: document.getElementById('download-btn')
};

// Check Ollama connection
async function checkOllama() {
    try {
        const response = await fetch('http://localhost:11434/api/tags');
        if (response.ok) {
            elements.ollamaStatus.innerHTML = '🟢 Ollama Online';
            elements.ollamaStatus.className = 'status-indicator success-badge';
        } else {
            throw new Error();
        }
    } catch (e) {
        elements.ollamaStatus.innerHTML = '🔴 Ollama Offline';
        elements.ollamaStatus.className = 'status-indicator error-badge';
    }
}

checkOllama();

elements.convertBtn.addEventListener('click', async () => {
    const sourceCode = elements.inputCode.value.trim();
    if (!sourceCode) {
        alert('Please enter some Selenium Java code.');
        return;
    }

    const model = elements.modelSelect.value;
    const lang = elements.langSelect.value;

    // UI Feedback
    elements.convertBtn.disabled = true;
    elements.loader.style.display = 'block';
    elements.btnText.textContent = 'CONVERTING...';
    elements.statusMessage.textContent = `Using ${model} to convert...`;
    elements.outputCode.value = '';

    const systemPrompt = `
INSTRUCTION: Convert the following Selenium Java code into Playwright ${lang}.
RULES:
1. Return ONLY the code.
2. Use async/await.
3. Use page.locator().
4. No intro or outro.
5. No markdown code blocks.
`;

    try {
        const response = await fetch(OLLAMA_URL, {
            method: 'POST',
            headers: { 'Content-Type': 'application/json' },
            body: JSON.stringify({
                model: model,
                prompt: `### INPUT:\n${sourceCode}\n\n### OUTPUT:`,
                system: systemPrompt,
                stream: false
            })
        });

        if (!response.ok) throw new Error('Ollama connection failed.');

        const data = await response.json();
        let converted = data.response;

        // Clean up markdown if model disobeyed
        converted = converted.replace(/```typescript/g, '').replace(/```javascript/g, '').replace(/```/g, '').trim();

        elements.outputCode.value = converted;
        elements.statusMessage.textContent = 'Conversion successful!';
        elements.statusMessage.className = 'success-badge';

    } catch (err) {
        elements.statusMessage.textContent = `Error: ${err.message}`;
        elements.statusMessage.className = 'error-badge';
        elements.outputCode.value = 'Failed to convert code. Ensure Ollama is running and CORS is allowed.';
    } finally {
        elements.convertBtn.disabled = false;
        elements.loader.style.display = 'none';
        elements.btnText.textContent = 'CONVERT';
    }
});

// Copy Feature
elements.copyBtn.addEventListener('click', () => {
    navigator.clipboard.writeText(elements.outputCode.value);
    const originalText = elements.copyBtn.textContent;
    elements.copyBtn.textContent = 'Copied!';
    setTimeout(() => elements.copyBtn.textContent = originalText, 2000);
});

// Download Feature
elements.downloadBtn.addEventListener('click', () => {
    const code = elements.outputCode.value;
    const blob = new Blob([code], { type: 'text/plain' });
    const url = URL.createObjectURL(blob);
    const a = document.createElement('a');
    a.href = url;
    a.download = elements.langSelect.value === 'typescript' ? 'test.ts' : 'test.js';
    a.click();
});
