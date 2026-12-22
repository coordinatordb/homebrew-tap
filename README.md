<p align="center">
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset="https://raw.githubusercontent.com/coordinatordb/coordinatordb/main/.github/assets/logo-dark.png">
    <source media="(prefers-color-scheme: light)" srcset="https://raw.githubusercontent.com/coordinatordb/coordinatordb/main/.github/assets/logo-light.png">
    <img alt="CoordinatorDB" src="https://raw.githubusercontent.com/coordinatordb/coordinatordb/main/.github/assets/logo-light.png" width="442">
  </picture>
</p>

<h3 align="center">
  Homebrew Tap for CoordinatorDB
</h3>

<p align="center">
  <a href="https://coordinatordb.com"><img src="https://img.shields.io/badge/docs-coordinatordb.com-0A66C2?style=flat-square" alt="Documentation"></a>
  <a href="https://github.com/coordinatordb/coordinatordb/releases"><img src="https://img.shields.io/github/v/release/coordinatordb/coordinatordb?style=flat-square&display_name=tag" alt="Latest Release"></a>
  <a href="LICENSE"><img src="https://img.shields.io/badge/license-Elastic%202.0-0A66C2?style=flat-square" alt="Elastic License 2.0"></a>
</p>

[Homebrew](https://brew.sh/) tap for installing **CoordinatorDB** (`coordinator-db`) on macOS (Apple Silicon & Intel) and Linux (`x86_64` & `ARM64`, `glibc 2.28+`).

## Install

```bash
brew install coordinatordb/tap/coordinatordb
```

Verify the installation:

```bash
coordinator-db --version
```

## Run CoordinatorDB

### Foreground Server

```bash
coordinator-db serve --path ./my-db
```

### Background Service (`brew services`)

Start CoordinatorDB as a managed background service (data is stored in `$(brew --prefix)/var/coordinatordb`):

```bash
brew services start coordinatordb
brew services info coordinatordb
brew services stop coordinatordb
```

Logs are written to `$(brew --prefix)/var/log/coordinatordb.log` and `$(brew --prefix)/var/log/coordinatordb.err.log`.

### Connect

Open the interactive SQL console:

```bash
coordinator-db client
```

Or open the built-in Browser Playground at `http://127.0.0.1:24702/play`, or query over HTTP:

```bash
curl -sS 'http://127.0.0.1:24702/' -d "SELECT version()"
```

## Upgrade

```bash
brew update
brew upgrade coordinatordb
```

If you run CoordinatorDB as a background service, restart it after upgrading:

```bash
brew services restart coordinatordb
```

## Uninstall

```bash
brew services stop coordinatordb
brew uninstall coordinatordb
brew untap coordinatordb/tap
```

> Removing the formula does not delete your database files in `$(brew --prefix)/var/coordinatordb`.

## Links & License

- **Database Repository**: [github.com/coordinatordb/coordinatordb](https://github.com/coordinatordb/coordinatordb) ([Elastic License 2.0](https://github.com/coordinatordb/coordinatordb/blob/main/LICENSE))
- **Documentation**: [coordinatordb.com/docs](https://coordinatordb.com/docs/overview)
- **Installation Guide**: [coordinatordb.com/docs/get-started/installation](https://coordinatordb.com/docs/get-started/installation)
- **Go Client**: [github.com/coordinatordb/coordinatordb-go](https://github.com/coordinatordb/coordinatordb-go)
- **JavaScript / TypeScript Client**: [github.com/coordinatordb/coordinatordb-js](https://github.com/coordinatordb/coordinatordb-js)
- **Rust Client**: [github.com/coordinatordb/coordinatordb-rs](https://github.com/coordinatordb/coordinatordb-rs)
- **JDBC Driver**: [github.com/coordinatordb/coordinatordb-jdbc](https://github.com/coordinatordb/coordinatordb-jdbc)
- **Helm Charts**: [github.com/coordinatordb/coordinatordb-helm](https://github.com/coordinatordb/coordinatordb-helm)
- **Agent Skills**: [github.com/coordinatordb/agent-skills](https://github.com/coordinatordb/agent-skills)
- **Tap Repository License**: [Elastic License 2.0 (ELv2)](LICENSE)
