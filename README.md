# 📜 ARA 5778 · Guide · Paper Preservation

[![CI](https://github.com/allyxzs/ara5778/actions/workflows/ci.yml/badge.svg)](https://github.com/allyxzs/ara5778/actions/workflows/ci.yml)
[![Pages](https://github.com/allyxzs/ara5778/actions/workflows/pages.yml/badge.svg)](https://allyxzs.github.io/ara5778/)
![Crystal](https://img.shields.io/badge/Crystal-core-000000?logo=crystal)
![License](https://img.shields.io/badge/license-MIT-green)

[English](README.md) · [Português](README.pt-BR.md) · [Español](README.es.md) · [Live page](https://allyxzs.github.io/ara5778/)

## About
A local-first, trilingual memory agent for **Paper Preservation** in the **Guide** role. Record moments and build the retrospective.

- 📜 Getting started with Paper Preservation
- 📜 Paper Preservation routine
- 📜 Common Paper Preservation mistakes
- 📜 Paper Preservation review

## Screenshot
![ARA 5778 screenshot](docs/screenshot.png)

## Demo
![ARA 5778 demo](docs/demo.gif)

## How to use
Open the live page, pick English, Português or Español (your choice is saved), and use the tools on the page. Your entries are saved automatically in this browser.

## Privacy & limits
Everything runs locally: data stays in your browser (localStorage), with no accounts and no tracking. Educational tool only: keep originals safe and respect privacy and rights over family archives.

## Development
Crystal is the primary language: the tested core lives in `src/ara5778.cr` with specs in `spec/ara5778_spec.cr`; `index.html` is the local-first web interface mirroring that logic.

```sh
crystal spec
node tests/run.mjs
```
