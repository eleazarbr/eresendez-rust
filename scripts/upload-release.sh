#!/usr/bin/env bash
set -euo pipefail

if [[ $# -ne 1 || ! ${1:-} =~ ^[0-9]+$ ]]; then
    printf 'Usage: %s <github-actions-run-id>\n' "$0" >&2
    exit 2
fi

script_dir=$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)
branch=$(git -C "$script_dir/.." branch --show-current)
if [[ $branch != main ]]; then
    printf 'Switch to main before uploading a release.\n' >&2
    exit 1
fi

repo=eleazarbr/eresendez-rust
run_id=$1
commit=$(gh api "repos/$repo/actions/runs/$run_id" --jq '
    select(
        .path == ".github/workflows/release.yml"
        and .event == "workflow_dispatch"
        and .head_branch == "main"
        and .head_repository.full_name == "eleazarbr/eresendez-rust"
        and .status == "completed"
        and .conclusion == "success"
    ) | .head_sha
')
if [[ ! $commit =~ ^[0-9a-f]{40}$ ]]; then
    printf 'Run %s must be a successful manual release from main.\n' "$run_id" >&2
    exit 1
fi

artifact="eresendez-rust-$commit"
archive="$artifact.tar.gz"
download_dir=$(mktemp -d "${TMPDIR:-/tmp}/eresendez-rust-release.XXXXXX")
trap 'rm -rf -- "$download_dir"' EXIT

gh run download "$run_id" --repo "$repo" --name "$artifact" --dir "$download_dir"
(
    cd "$download_dir"
    test -f "$archive"
    shasum -a 256 --check "$archive.sha256"
)

host=digitalocean
incoming=/var/www/eresendez-rust/incoming
ssh -o BatchMode=yes -o StrictHostKeyChecking=yes "$host" "mkdir -p '$incoming'"
rsync -rt -e 'ssh -o BatchMode=yes -o StrictHostKeyChecking=yes' \
    "$download_dir/$archive" "$download_dir/$archive.sha256" "$host:$incoming/"
ssh -o BatchMode=yes -o StrictHostKeyChecking=yes "$host" "cd '$incoming' && sha256sum --check '$archive.sha256'"

printf 'Uploaded and verified %s at %s:%s/.\n' "$archive" "$host" "$incoming"
