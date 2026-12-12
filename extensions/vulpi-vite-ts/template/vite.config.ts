import { defineConfig } from 'vite';
import { vulpiVitePlugin } from '@vulpi-apps/vite-plugin';

export default defineConfig({
  plugins: [vulpiVitePlugin()],
  build: {
    outDir: 'dist',
  },
});
