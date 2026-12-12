import { defineConfig } from 'vite';
import vue from '@vitejs/plugin-vue';
import { vulpiVitePlugin } from '@vulpi-apps/vite-plugin';

export default defineConfig({
  plugins: [vue(), vulpiVitePlugin()],
  build: {
    outDir: 'dist',
  },
});
