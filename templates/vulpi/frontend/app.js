const outputEl = document.getElementById('output');
const nameInput = document.getElementById('name-input');
const greetBtn = document.getElementById('greet-btn');
const osBtn = document.getElementById('os-btn');

async function invokeBridge(command, payload) {
  if (!window.__vulpi__ || typeof window.__vulpi__.invoke !== 'function') {
    throw new Error('Vulpi native bridge is not attached in this browser context.');
  }
  return window.__vulpi__.invoke(command, payload);
}

greetBtn?.addEventListener('click', async () => {
  try {
    const name = nameInput instanceof HTMLInputElement ? nameInput.value : 'Vulpi';
    const res = await invokeBridge('app.greet', name);
    if (outputEl) outputEl.textContent = String(res);
  } catch (err) {
    if (outputEl) outputEl.textContent = String(err);
  }
});

osBtn?.addEventListener('click', async () => {
  try {
    const res = await invokeBridge('os.info', '');
    if (outputEl) {
      outputEl.textContent =
        typeof res === 'string' ? res : JSON.stringify(res, null, 2);
    }
  } catch (err) {
    if (outputEl) outputEl.textContent = String(err);
  }
});
