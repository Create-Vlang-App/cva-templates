# vulpi-svelte

Adds a Svelte 5 + Vite + TypeScript frontend (`@vulpi-apps/{api,cli,vite-plugin,test}@^0.16.10`) onto the `vulpi` base template.

## Usage

`@vulpi-apps/cli` is installed in `devDependencies`, so no global `vulpi` binary is required:

```bash
npm install
npx vulpi doctor        # works without V installed; checks V 0.5.3+ & OS WebView headers
npm run vulpi:check
npm run vulpi:dev
npm run vulpi:build
```
