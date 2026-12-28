#!/bin/sh

set -e

if [ "${#}" -ne 2 ]; then
  echo "Usage: ${0} <github-repo> <docker-image>" >&2
  exit 1
fi

temp_dir="$(mktemp -d)"

trap 'rm -rf -- "${temp_dir}"' EXIT

git clone https://github.com/"${1}" "${temp_dir}"

cd "${temp_dir}"

printf '%s' "${DOCKER_PWD}" | docker login --username "${DOCKER_USER}" --password-stdin

#docker buildx build --platform linux/amd64,linux/arm64 --tag "${2}:latest" --push .
docker build -t "${2}:latest" .

docker push "${2}"