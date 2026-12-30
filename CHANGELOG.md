# Changelog

## Unreleased

- CI: ShellCheck, the compose file, `setup.sh --dry-run`, a search for secrets. Dependabot keeps the GitHub Actions up to date.
- `SECURITY.md`: how to report a vulnerability.
- README: pictures, how to run without compose, the same content in English and Russian.

## 1.0.1 — 2026-12-18

Documentation only, the server works the same as in 1.0.0.

- The world preset of `.env.example` is tested: Steam achievements keep counting with it. Console cheats
  (`devcommands`) turn them off, world modifiers don't.

## 1.0.0 — 2026-12-15

First release.

- Valheim server on LinuxGSM for Docker Compose and Podman Quadlet: PlayFab crossplay, vanilla, world settings in `.env`.
- Tested with a full run in Docker Compose. The Quadlet template is not tested from this repository.
