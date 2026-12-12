import { defineConfig } from 'vite';
import { svelte } from '@sveltejs/vite-plugin-svelte';
import { vulpiVitePlugin } from '@vulpi-apps/vite-plugin';

export default defineConfig({
  plugins: [svelte(), vulpiVitePlugin()],
  build: {
    outDir: 'dist',
  },
});
