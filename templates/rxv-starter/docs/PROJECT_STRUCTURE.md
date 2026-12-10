# Project structure

```text
.
├── main.v                 # entrypoint (module main)
├── main_test.v
├── pipeline/              # reactive feature module
│   ├── pipeline.v
│   └── pipeline_test.v
├── demo/
├── _module_template/
├── AGENTS.md
├── CONTRIBUTING.md
├── .env.example
├── QUALITY.md
├── v.mod
├── README.md
└── docs/
```

Entry lives at the project root (`main.v`). Feature modules stay at the **project root** so `import pipeline` works without custom `-path`.
