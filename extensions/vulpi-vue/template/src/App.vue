<script setup lang="ts">
import { ref } from 'vue';
import { invoke } from '@vulpi-apps/api';

const name = ref('Vulpi');
const output = ref('Click a button to invoke a native V command.');

async function handleGreet() {
  try {
    const res = await invoke<string>('app.greet', name.value);
    output.value = String(res);
  } catch (err) {
    output.value = String(err);
  }
}

async function handleOsInfo() {
  try {
    const res = await invoke('os.info');
    output.value = JSON.stringify(res, null, 2);
  } catch (err) {
    output.value = String(err);
  }
}
</script>

<template>
  <main class="card">
    <p class="eyebrow">Create Vlang App × Vulpi + Vue</p>
    <h1>Desktop App Ready</h1>
    <p class="subtitle">Vue 3 frontend connected to native V via @vulpi-apps/api.</p>
    <div class="actions">
      <input v-model="name" type="text" aria-label="Your name" />
      <div class="buttons">
        <button type="button" @click="handleGreet">Greet Backend</button>
        <button type="button" class="secondary" @click="handleOsInfo">Host Info</button>
      </div>
    </div>
    <pre aria-live="polite">{{ output }}</pre>
  </main>
</template>
