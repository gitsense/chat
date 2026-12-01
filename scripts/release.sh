#!/bin/bash
# Publish the tagged Chat source and matching CLI release assets together.
set -euo pipefail
if [ "$#" -ne 2 ]; then
    echo "Usage: $0 <published-chat-tag> <published-gsc-cli-tag>" >&2
    exit 1
fi
version=$1
cli_tag=$2
repo=gitsense/chat
image=gitsense/chat
cli_repo=https://github.com/gitsense/gsc-cli.git
for tag in "$version" "$cli_tag"; do
    [[ $tag =~ ^v[0-9][0-9A-Za-z.-]*$ ]] || { echo "Expected a version tag, got: $tag" >&2; exit 1; }
done
# Resolve annotated as well as lightweight tags to their commit.
remote_commit() {
    git ls-remote --exit-code "$1" "refs/tags/$2" "refs/tags/$2^{}" | awk 'END {print $1}'
}
chat_commit=$(git rev-parse --verify "refs/tags/$version^{commit}")
test "$chat_commit" = "$(remote_commit "https://github.com/$repo.git" "$version")" || { echo 'Chat tag differs from the published tag.' >&2; exit 1; }
cli_commit=$(remote_commit "$cli_repo" "$cli_tag")
work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT
mkdir "$work/src" "$work/dist"
git archive "$chat_commit" | tar -x -C "$work/src"
docker build --build-arg "GSC_CLI_VERSION=$cli_tag" --build-arg "GSC_CLI_COMMIT=$cli_commit" -t "$image:$version" -f "$work/src/docker/Dockerfile" "$work/src"
cid=$(docker create "$image:$version")
trap 'docker rm -v "$cid" >/dev/null; rm -rf "$work"' EXIT
docker cp "$cid:/gsc-docker-app/bin/dist/." "$work/dist/"
assets=()
for name in gsc-linux-amd64 gsc-linux-arm64 gsc-darwin-amd64 gsc-darwin-arm64 gsc-windows-amd64.exe; do
    test -s "$work/dist/$name" || { echo "Missing release asset: $name" >&2; exit 1; }
    assets+=("$work/dist/$name")
done
docker push "$image:$version"
gh release create "$version" "${assets[@]}" --verify-tag --repo "$repo" --title "GitSense Chat $version" --notes "GitSense Chat $chat_commit with gsc CLI $cli_tag ($cli_commit)."
docker tag "$image:$version" "$image:latest"
docker push "$image:latest"
