#!/usr/bin/env bash
set -euo pipefail
source .github/ci/setup.sh
python3 tests/validate_bcr.py
registry=$(mktemp -d)
trap 'rm -rf "$registry"' EXIT
version=$(python3 -c 'import json; print(json.load(open("bcr/metadata.json"))["versions"][-1])')
python3 tools/stage_bcr_entry.py \
  --source-registry bcr --target-registry "$registry" \
  --module rocksdb --version "$version"
cd tests/bcr
# tests/bcr consumes @rocksdb with the host rules_cc toolchain (no hermetic
# @llvm or @rocksdb_development), so use BuildBuddy for remote cache + BES only
# and execute locally on the runner.
remote_cache_only_flags=()
if [[ -n "${BUILDBUDDY_ARTIFACTS_DIRECTORY:-}" ]]; then
  remote_cache_only_flags=(
    --remote_executor=
    --extra_execution_platforms=
    --platforms=
    --jobs=auto
  )
fi
set -euo pipefail
bazel build -c opt \
  --registry="file://$registry" \
  --registry=https://bcr.bazel.build \
  --incompatible_autoload_externally=+@rules_cc \
  ${remote_cache_only_flags[@]+"${remote_cache_only_flags[@]}"} \
  @rocksdb//:rocksdb //:smoke_test

set -euo pipefail
bazel test \
  --registry="file://$registry" \
  --registry=https://bcr.bazel.build \
  --incompatible_autoload_externally= \
  --copt=-O1 \
  --test_output=errors \
  ${remote_cache_only_flags[@]+"${remote_cache_only_flags[@]}"} \
  @rocksdb//:util_coding_test @rocksdb//:util_crc32c_test \
  @rocksdb//:util_compression_test \
  @rocksdb//:db_db_basic_test @rocksdb//:env_env_basic_test

set -euo pipefail
bazel test \
  --registry="file://$registry" \
  --registry=https://bcr.bazel.build \
  --incompatible_autoload_externally= \
  --copt=-O1 \
  --test_output=errors \
  --test_arg='--gtest_filter=BitvectorTest.*:LoudsTrieTest.*:*MemoryAllocatorTest.*:CreateMemoryAllocatorTest.*:DBTest2.ZSTDChecksum:*/BlockBasedTableTest.CompressionRatioThreshold/*' \
  ${remote_cache_only_flags[@]+"${remote_cache_only_flags[@]}"} \
  @rocksdb//:utilities_trie_index_trie_index_test \
  @rocksdb//:memory_memory_allocator_test \
  @rocksdb//:db_db_etc2_test @rocksdb//:table_table_test

