import { useState } from 'react';
import { invoke } from '@vulpi-apps/api';

export function App() {
  const [name, setName] = useState('Vulpi');
  const [output, setOutput] = useState('Click a button to invoke a native V command.');

  async function handleGreet() {
    try {
      const res = await invoke<string>('app.greet', name);
      setOutput(String(res));
    } catch (err) {
      setOutput(String(err));
    }
  }

  async function handleOsInfo() {
    try {
      const res = await invoke('os.info');
      setOutput(JSON.stringify(res, null, 2));
    } catch (err) {
      setOutput(String(err));
    }
  }

  return (
    <main className="card">
      <p className="eyebrow">Create Vlang App × Vulpi + React</p>
      <h1>Desktop App Ready</h1>
      <p className="subtitle">React 19 frontend connected to native V via @vulpi-apps/api.</p>
      <div className="actions">
        <input
          type="text"
          value={name}
          onChange={(e) => setName(e.target.value)}
          aria-label="Your name"
        />
        <div className="buttons">
          <button type="button" onClick={handleGreet}>
            Greet Backend
          </button>
          <button type="button" className="secondary" onClick={handleOsInfo}>
            Host Info
          </button>
        </div>
      </div>
      <pre aria-live="polite">{output}</pre>
    </main>
  );
}
