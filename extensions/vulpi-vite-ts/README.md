# vulpi-vite-ts

Adds a Vite + TypeScript frontend (`@vulpi-apps/api`, `@vulpi-apps/cli`, `@vulpi-apps/vite-plugin`, `@vulpi-apps/test`) onto the `vulpi` base template.

## What you get

- `package.json` with `dev`, `build`, `type-check`, `vulpi:doctor`, `vulpi:dev`, `vulpi:build`, `vulpi:check`, and `vulpi:bundle` scripts (resolved via local `@vulpi-apps/cli` — no global `vulpi` install required)
- `vite.config.ts` wired with `vulpiVitePlugin()`
- `src/` TypeScript entrypoint calling `@vulpi-apps/api` (`invoke('app.greet', ...)` and `invoke('os.info')`)
- `vulpi.config.json` updated with `"distDir": "dist"`, `"devUrl": "http://127.0.0.1:5173"`, and `"frontendBuild": "npm run build"`

## Usage

```bash
npm install
npx vulpi doctor        # works without V installed; checks V 0.5.3+ & OS WebView headers
npm run vulpi:check
npm run vulpi:dev
npm run vulpi:build
```
