#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_ROOT="$(cd "$SCRIPT_DIR/../.." && pwd)"

if [[ -t 1 ]]; then
    RED=$'\033[31m'
    BLUE=$'\033[34m'
    YELLOW=$'\033[33m'
    RESET=$'\033[0m'
else
    RED=""
    BLUE=""
    YELLOW=""
    RESET=""
fi

info() {
    printf "%s[INFO]%s %s\n" "$BLUE" "$RESET" "$*"
}

warn() {
    printf "%s[WARN]%s %s\n" "$YELLOW" "$RESET" "$*"
}

error() {
    printf "%s[ERROR]%s %s\n" "$RED" "$RESET" "$*" >&2
}

cd "$PROJECT_ROOT"

if docker compose version >/dev/null 2>&1; then
    COMPOSE_CMD=(docker compose)
elif command -v docker-compose >/dev/null 2>&1; then
    COMPOSE_CMD=(docker-compose)
else
    error "docker compose or docker-compose is required."
    exit 1
fi

if (($# > 0)); then
    USER_ARGS="$(printf ' %q' "$@")"
else
    USER_ARGS=""
fi

ROS_COMMAND="source /opt/ros/noetic/setup.bash && exec rviz${USER_ARGS}"

info "Launching rviz inside ros-noetic-visualization container via ${COMPOSE_CMD[*]} (profile ros1)."

"${COMPOSE_CMD[@]}" --profile ros1 -d run --rm ros-noetic-visualization bash -lc "$ROS_COMMAND"
