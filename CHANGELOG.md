# Changelog

## 11.14.0 (2026-12-08)

## What's Changed
* fix: leave NDEBUG policy to C++ toolchains by @longlho in https://github.com/perplexityai/rocksdb/pull/27
* ci: migrate CI back to GitHub Actions by @longlho in https://github.com/perplexityai/rocksdb/pull/34
* chore(deps): update dependency lefthook to v2.2.4 by @renovate[bot] in https://github.com/perplexityai/rocksdb/pull/33
* chore(deps): update bazel-contrib/setup-bazel action to v0.19.2 by @renovate[bot] in https://github.com/perplexityai/rocksdb/pull/29
* chore(deps): update dependency @commitlint/cli to v21.3.0 by @renovate[bot] in https://github.com/perplexityai/rocksdb/pull/31
* chore(deps): update dependency bazel to v9.3.1 by @renovate[bot] in https://github.com/perplexityai/rocksdb/pull/32
* chore(deps): update dependency bazel to v9.3.3 by @renovate[bot] in https://github.com/perplexityai/rocksdb/pull/35
* feat: upgrade RocksDB overlay to v11.14.0 by @longlho in https://github.com/perplexityai/rocksdb/pull/36
* chore(deps): update actions/upload-artifact digest to cf430e0 by @renovate[bot] in https://github.com/perplexityai/rocksdb/pull/28

## New Contributors
* @renovate[bot] made their first contribution in https://github.com/perplexityai/rocksdb/pull/33

**Full Changelog**: https://github.com/perplexityai/rocksdb/compare/v11.8.1.bcr.1...v11.14.0

## 11.8.1.bcr.1 (2026-10-29)

## What's Changed
* feat: enable shared jemalloc in RocksDB overlay by @longlho in https://github.com/perplexityai/rocksdb/pull/11
* fix: address RocksDB BCR review by @longlho in https://github.com/perplexityai/rocksdb/pull/12
* fix: repair Bazel 9 and macOS BCR presubmit by @longlho in https://github.com/perplexityai/rocksdb/pull/14
* fix: align overlay releases with BCR versions by @longlho in https://github.com/perplexityai/rocksdb/pull/15
* fix: restore release-please with BCR versioning by @longlho in https://github.com/perplexityai/rocksdb/pull/16
* ci: migrate overlay builds and artifact smoke to Buildkite by @longlho in https://github.com/perplexityai/rocksdb/pull/19
* fix: shard slow macOS suites and add native overlay CI by @longlho in https://github.com/perplexityai/rocksdb/pull/18
* fix: align release baseline with published BCR version by @longlho in https://github.com/perplexityai/rocksdb/pull/20
* chore(deps): configure Renovate with CI Bazel lockfiles by @longlho in https://github.com/perplexityai/rocksdb/pull/21
* feat(bazel): add Bazel 10-compatible overlay revision by @longlho in https://github.com/perplexityai/rocksdb/pull/23
* fix: align overlay build flags with RocksDB by @longlho in https://github.com/perplexityai/rocksdb/pull/24
* fix: generate release notes without unpublished baseline tag by @longlho in https://github.com/perplexityai/rocksdb/pull/25


**Full Changelog**: https://github.com/perplexityai/rocksdb/compare/v0.2.1...v11.8.1.bcr.1

## 0.2.1 (2026-10-06)

## What's Changed
* fix: enforce optimized RocksDB distributions with with_cfg by @longlho in https://github.com/perplexityai/rocksdb/pull/8
* refactor: rename overlay module to rocksdb by @longlho in https://github.com/perplexityai/rocksdb/pull/10


**Full Changelog**: https://github.com/perplexityai/rocksdb/compare/v0.2.0...v0.2.1

## 0.2.0 (2026-10-06)

## What's Changed
* fix: namespace BCR module as pplx_rocksdb by @longlho in https://github.com/perplexityai/rocksdb/pull/5
* feat: enable hermetic RocksDB compression codecs by @longlho in https://github.com/perplexityai/rocksdb/pull/7


**Full Changelog**: https://github.com/perplexityai/rocksdb/compare/v0.1.0...v0.2.0

## 0.1.0 (2026-10-06)

## What's Changed
* feat: add RocksDB Bazel overlay for ARM64 Linux and Darwin by @longlho in https://github.com/perplexityai/rocksdb/pull/1
* feat: add distribution CI, Linux amd64 support, and release workflows by @longlho in https://github.com/perplexityai/rocksdb/pull/2
* fix: bootstrap releases without a nonexistent previous tag by @longlho in https://github.com/perplexityai/rocksdb/pull/3

## New Contributors
* @longlho made their first contribution in https://github.com/perplexityai/rocksdb/pull/1

**Full Changelog**: https://github.com/perplexityai/rocksdb/commits/v0.1.0
