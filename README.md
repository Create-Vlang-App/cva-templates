# CVA Templates

<div align="center">

**Official templates and extensions for [create-vlang-app](https://github.com/Create-Vlang-App/create-vlang-app).**

Compose a base template with optional overlays — one command, any V stack.

[![CI Integrity](https://github.com/Create-Vlang-App/cva-templates/actions/workflows/ci-integrity.yml/badge.svg)](https://github.com/Create-Vlang-App/cva-templates/actions/workflows/ci-integrity.yml)
[![CI Templates](https://github.com/Create-Vlang-App/cva-templates/actions/workflows/ci-templates.yml/badge.svg)](https://github.com/Create-Vlang-App/cva-templates/actions/workflows/ci-templates.yml)
[![CI Extensions](https://github.com/Create-Vlang-App/cva-templates/actions/workflows/ci-extensions.yml/badge.svg)](https://github.com/Create-Vlang-App/cva-templates/actions/workflows/ci-extensions.yml)
[![CI Profiles](https://github.com/Create-Vlang-App/cva-templates/actions/workflows/ci-profiles.yml/badge.svg)](https://github.com/Create-Vlang-App/cva-templates/actions/workflows/ci-profiles.yml)
[![V](https://img.shields.io/badge/V-0.5%2B-4B6EAF?style=flat-square)](https://vlang.io)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg?style=flat-square)](LICENSE)
[![Website](https://img.shields.io/badge/site-create--awesome--vlang--app.vercel.app-8B5CF6?style=flat-square)](https://create-awesome-vlang-app.vercel.app)
[![Discord](https://img.shields.io/discord/1527933660764831825?style=flat-square&label=Discord&logo=discord&logoColor=white)](https://discord.gg/bR5VyATgka)

[Official Site](https://create-awesome-vlang-app.vercel.app) · [Catalog](https://create-awesome-vlang-app.vercel.app/templates) · [CLI](https://github.com/Create-Vlang-App/create-vlang-app) · [Contributing](CONTRIBUTING.md) · [Authoring](docs/AUTHORING.md)

</div>

---

## Quick start

> **Inicio rápido en español:** instala la CLI con el comando siguiente, explora las plantillas en el [sitio oficial](https://create-awesome-vlang-app.vercel.app) y únete a la [comunidad de Discord](https://discord.gg/bR5VyATgka) si necesitas ayuda.

Install the CLI, then scaffold:

```bash
curl -fsSL https://create-awesome-vlang-app.vercel.app/install.sh | sh

create-vlang-app my-app \
  --template web-server \
  --addons github-setup

# Headless / CI
create-vlang-app my-app \
  --template web-server \
  --addons github-setup \
  --no-interactive --force
```

Against this checkout:

```bash
create-vlang-app ./my-app \
  --template web-server \
  --addons github-setup \
  --catalog-path templates.json \
  --no-interactive --force --no-install
```

Browse templates and extensions on the live site: **[create-awesome-vlang-app.vercel.app](https://create-awesome-vlang-app.vercel.app)**.

## Available templates

| Template | Domain | Use case |
|----------|--------|----------|
| [web-server](./templates/web-server) | Core | HTTP API with `veb` |
| [cli-app](./templates/cli-app) | Core | CLI with `cli` + `os` |
| [systems-app](./templates/systems-app) | Core | Low-level / systems binary |
| [library-starter](./templates/library-starter) | Core | Publishable V library |
| [vsl-starter](./templates/vsl-starter) | [vsl](https://github.com/vlang-science/vsl) | Scientific computing — linear algebra, stats, optimization |
| [vtl-starter](./templates/vtl-starter) | [vtl](https://github.com/vlang-science/vtl) | Tensor / ML — n-dimensional arrays, autograd hooks |
| [rxv-starter](./templates/rxv-starter) | [rxv](https://github.com/ulises-jeremias/rxv) | Reactive — observable pipelines and event streams |
| [vulpi](./templates/vulpi) | [Vulpi](https://github.com/vulpi-apps/vulpi) | Desktop app starter — headless lifecycle today, native webview when the installable module layout ships |

## Extensions

Overlay roots live under `extensions/<slug>/template/`. See each extension README.

| Extension | Domain | Adds |
|-----------|--------|------|
| [github-setup](./extensions/github-setup) | Core | GitHub Actions + `setup-v` |
| [v-docker](./extensions/v-docker) | Core | Dockerfile + compose |
| [v-fmt-vet](./extensions/v-fmt-vet) | Core | Makefile + pre-commit |
| [v-postgres](./extensions/v-postgres) | Core | Postgres compose + env |
| [v-sqlite](./extensions/v-sqlite) | Core | SQLite config samples |
| [development-container](./extensions/development-container) | Core | Dev container |
| [vsl-plotting](./extensions/vsl-plotting) | vsl | `vsl.plot` wiring and chart samples |
| [vsl-classical-ml](./extensions/vsl-classical-ml) | vsl | Classical ML smoke (linreg-style) |
| [vtl-nn-cpu](./extensions/vtl-nn-cpu) | vtl | Tiny CPU neural-network loop (CI-safe) |
| [vtl-vsl-bridge](./extensions/vtl-vsl-bridge) | vtl + vsl | Tensor → VSL plot bridge |
| [rxv-operators](./extensions/rxv-operators) | rxv | filter / map / reduce beyond `just` |

## Registry

Canonical catalog: [`templates.json`](./templates.json)

```text
https://raw.githubusercontent.com/Create-Vlang-App/cva-templates/main/templates.json
```

## Layout

```text
templates/<slug>/              # base project (includes docs/)
extensions/<slug>/README.md    # author docs (not merged)
extensions/<slug>/template/    # overlay merged into the project
ci/profiles/                   # L3 curated stacks
scripts/ci/                    # L0–L3 helpers
docs/                          # architecture, authoring, maintenance
```

## CI

| Workflow | Trigger | Scope |
|----------|---------|-------|
| [CI Integrity (L0)](./.github/workflows/ci-integrity.yml) | PR + `main` | Schema, paths, docs bar, extension `template/` |
| [CI Templates (L1)](./.github/workflows/ci-templates.yml) | PR + `main` | Every template via published CLI |
| [CI Extensions (L2)](./.github/workflows/ci-extensions.yml) | PR + weekly | Template × compatible addon |
| [CI Profiles (L3)](./.github/workflows/ci-profiles.yml) | PR + weekly | Curated stacks in `ci/profiles/` |

Details: [docs/TESTING.md](./docs/TESTING.md), [docs/CI_PUBLISHED_CLI.md](./docs/CI_PUBLISHED_CLI.md).

## Documentation

| File | Contents |
|------|----------|
| [docs/ARCHITECTURE.md](./docs/ARCHITECTURE.md) | Bank layout, template vs extension, merge model (mermaid diagram) |
| [docs/AUTHORING.md](./docs/AUTHORING.md) | Adding templates and extensions |
| [docs/AUTHORING.es.md](./docs/AUTHORING.es.md) | Guía de creación (traducción ES) |
| [docs/DOMAIN_AUTHORING.md](./docs/DOMAIN_AUTHORING.md) | vsl / vtl / rxv domain addons |
| [docs/recipes/DOMAIN_RECIPES.md](./docs/recipes/DOMAIN_RECIPES.md) | Upstream vsl / vtl / rxv example galleries |
| [docs/TESTING.md](./docs/TESTING.md) | Local testing and CI layers |
| [docs/CI_PUBLISHED_CLI.md](./docs/CI_PUBLISHED_CLI.md) | Published CLI install (Release → git build fallback) |
| [docs/TEMPLATE_QUALITY_M1.md](./docs/TEMPLATE_QUALITY_M1.md) | M1 quality bar for base templates |
| [docs/MAINTENANCE_RUNBOOK.md](./docs/MAINTENANCE_RUNBOOK.md) | Operator runbook |
| [docs/MAINTENANCE_CI.md](./docs/MAINTENANCE_CI.md) | CI layer maintenance |
| [docs/MAINTENANCE_SECURITY.md](./docs/MAINTENANCE_SECURITY.md) | Security policy |
| [docs/MAINTENANCE_TEMPLATES.md](./docs/MAINTENANCE_TEMPLATES.md) | Template quality & slug stability |
| [CONTRIBUTING.md](./CONTRIBUTING.md) | Contribution guide |
| [CONTRIBUTING.es.md](./CONTRIBUTING.es.md) | Guía de contribución (ES) |

## Related repositories

- [create-vlang-app](https://github.com/Create-Vlang-App/create-vlang-app) — CLI + scaffolding engine
- [website](https://github.com/Create-Vlang-App/website) — docs site → [live](https://create-awesome-vlang-app.vercel.app)
- [Create-Vlang-App](https://github.com/Create-Vlang-App) — organization home

## Contributors

<a href="https://github.com/Create-Vlang-App/cva-templates/contributors">
  <img src="https://contrib.rocks/image?repo=Create-Vlang-App/cva-templates" alt="contrib.rocks"/>
</a>

Made with [contributors-img](https://contrib.rocks).

## License

[MIT](LICENSE)
