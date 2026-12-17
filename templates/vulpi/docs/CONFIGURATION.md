# Configuration

## `v.mod`

Dependencies are declared in `v.mod` (`https://github.com/vulpi-apps/vulpi@v0.19.0`). `create-vlang-app` automatically sets `name` from your project directory basename so `vulpi inspect` and `vulpi bundle` reflect your project name.

## `vulpi.config.json`

`vulpi.config.json` configures:

- `app_id`, `entry` (`main.v`), `distDir` (`frontend` by default, or `dist` when using a Vite addon)
- `windows[]` (`id`, `title`, `width`, `height`, `url`, `origins`)
- `allow[]` (explicit per-window, per-origin IPC command grants; everything else is denied by default)
- `remote` (`allow_remote: false`, strict `csp`)
- `mobile` (`bundle_id`, `orientation`, `status_bar`, `url_schemes`, `permissions`, `android: { min_sdk, target_sdk, application_id }`, `ios: { deployment_target, bundle_id }`) and `bundle.resource_dirs` (`v0.19.0+`)

## Environment variables

- `VULPI_DEV_URL`: set automatically by `npx vulpi dev` (or `npm run vulpi:dev` / manually via `.env`) to point the webview at a frontend HMR server instead of embedded `vulpi://app/` assets.
