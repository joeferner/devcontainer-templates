#!/usr/bin/env sh
# Runs on the host before the dev container is created.
set -eu
# Per-project network shared by the dev container and the project's compose
# services, so services are reachable by name (e.g. postgres:5432).
docker network inspect "$1" >/dev/null 2>&1 || docker network create "$1" >/dev/null
