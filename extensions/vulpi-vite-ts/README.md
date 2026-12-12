# vulpi-vite-ts

Adds a Vite + TypeScript frontend (`@vulpi-apps/api`, `@vulpi-apps/cli`, `@vulpi-apps/vite-plugin`, `@vulpi-apps/test`) onto the `vulpi` base template.

## What you get

- `package.json` with `dev`, `build`, `type-check`, `vulpi:dev`, `vulpi:build`, `vulpi:check`, and `vulpi:bundle` scripts
- `vite.config.ts` wired with `vulpiVitePlugin()`
- `src/` TypeScript entrypoint calling `@vulpi-apps/api` (`invoke('app.greet', ...)` and `invoke('os.info')`)
- `vulpi.config.json` updated with `"distDir": "dist"`, `"devUrl": "http://127.0.0.1:5173"`, and `"frontendBuild": "npm run build"`

## Usage

```bash
npm install
npm run vulpi:dev
```
