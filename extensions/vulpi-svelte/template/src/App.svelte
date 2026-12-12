<script lang="ts">
  import { invoke } from '@vulpi-apps/api';

  let name = $state('Vulpi');
  let output = $state('Click a button to invoke a native V command.');

  async function handleGreet() {
    try {
      const res = await invoke<string>('app.greet', name);
      output = String(res);
    } catch (err) {
      output = String(err);
    }
  }

  async function handleOsInfo() {
    try {
      const res = await invoke('os.info');
      output = JSON.stringify(res, null, 2);
    } catch (err) {
      output = String(err);
    }
  }
</script>

<main class="card">
  <p class="eyebrow">Create Vlang App × Vulpi + Svelte</p>
  <h1>Desktop App Ready</h1>
  <p class="subtitle">Svelte 5 frontend connected to native V via @vulpi-apps/api.</p>
  <div class="actions">
    <input bind:value={name} type="text" aria-label="Your name" />
    <div class="buttons">
      <button type="button" onclick={handleGreet}>Greet Backend</button>
      <button type="button" class="secondary" onclick={handleOsInfo}>Host Info</button>
    </div>
  </div>
  <pre aria-live="polite">{output}</pre>
</main>
