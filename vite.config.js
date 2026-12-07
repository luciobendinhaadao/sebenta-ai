import { defineConfig } from 'vite';
import react from '@vitejs/plugin-react';

export default defineConfig({
  base: '/sebenta-ai/',
  plugins: [react()],
});
