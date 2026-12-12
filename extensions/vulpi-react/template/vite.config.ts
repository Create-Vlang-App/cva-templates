import { defineConfig } from 'vite';
import react from '@vitejs/plugin-react';
import { vulpiVitePlugin } from '@vulpi-apps/vite-plugin';

export default defineConfig({
  plugins: [react(), vulpiVitePlugin()],
  build: {
    outDir: 'dist',
  },
});
