# Changelog

All notable changes to `k-transfer-syncplan` follow [SemVer 2.0.0](https://semver.org/) and the K ecosystem versioning policy.

## [0.1.1] - 2026-12-20

### Fixed
- Scoped internal module namespace to `transfer_syncplan_core` (`internal/transfer_syncplan_core.k`) to guarantee collision-free multi-package imports across the 2,020-library K ecosystem.
- Re-verified `k task ci`, dual-bound TLC 1.7.4, source mutation witness, and consumer SemVer `^0.1.0` resolution.

## [0.1.0] - 2026-12-20

### Added
- Pure-K implementation of `transfer_syncplan` (双向同步计划) on K `>=0.8.5`.
- Clean modular layout (`transfer_syncplan.k` facade + `internal/` core).
- End-to-end test (`tests/e2e.k`), finite-domain oracle (`verification/model.k`), dual-bound TLC 1.7.4 verification, and mutation counterexample.
- Declarative `k.kcl` + `k.lock` package manifest with `tasks` and SemVer tag `v0.1.0`.
