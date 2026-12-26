# CI

BuildBuddy Workflows runs the BCR overlay checks on Bazel 8.4.1, 9.2.0 and
10.0.0rc2 from [`buildbuddy.yaml`](../../buildbuddy.yaml). They compile with the
runner's host toolchain and use BuildBuddy for caching and results only.
BuildBuddy supplies credentials to its own runs, so the repository stores no
BuildBuddy keys. Pull requests and merge queues use a separate remote cache from
`main`; only post-merge builds write the cache `main` reads.

GitHub Actions runs hook checks, cross-builds distributions without a remote
cache, and smokes them on native hosts. Smoke jobs verify the commit, run
attempt, repository, platform and SHA-256 before executing binaries. `CI` fails
if any of these jobs or any BuildBuddy action fails or is missing. It waits up
to 90 minutes for BuildBuddy. After rerunning a failed BuildBuddy action, rerun
the failed GitHub Actions jobs too.

Bazel 9 repository contents caches stay disabled because LLVM repositories can
retain absolute symlinks.

Releases require successful main CI at the exact tagged commit, then rebuild the
distributions. Publishing stays in GitHub Actions.
