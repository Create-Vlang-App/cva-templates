import './style.css';
import { invoke } from '@vulpi-apps/api';

const root = document.getElementById('app');
if (root) {
  root.innerHTML = `
    <main class="card">
      <p class="eyebrow">Create Vlang App × Vulpi + Vite TS</p>
      <h1>Desktop App Ready</h1>
      <p class="subtitle">TypeScript frontend bundled via Vite and connected via @vulpi-apps/api.</p>
      <div class="actions">
        <input id="name-input" type="text" value="Vulpi" aria-label="Your name" />
        <div class="buttons">
          <button id="greet-btn" type="button">Greet Backend</button>
          <button id="os-btn" type="button" class="secondary">Host Info</button>
        </div>
      </div>
      <pre id="output" aria-live="polite">Click a button to invoke a native V command.</pre>
    </main>
  `;
}

const outputEl = document.getElementById('output');
const nameInput = document.getElementById('name-input') as HTMLInputElement | null;

document.getElementById('greet-btn')?.addEventListener('click', async () => {
  try {
    const res = await invoke<string>('app.greet', nameInput?.value ?? 'Vulpi');
    if (outputEl) outputEl.textContent = String(res);
  } catch (err) {
    if (outputEl) outputEl.textContent = String(err);
  }
});

document.getElementById('os-btn')?.addEventListener('click', async () => {
  try {
    const res = await invoke('os.info');
    if (outputEl) outputEl.textContent = JSON.stringify(res, null, 2);
  } catch (err) {
    if (outputEl) outputEl.textContent = String(err);
  }
});
