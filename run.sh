#!/usr/bin/env bash
# Pull, build and launch the Avalonia port of Git Extensions.
#
# Usage: ./run.sh [--no-pull] [--no-build] [--detach] [repository-path]
#   --no-pull        skip "git pull --ff-only" and the submodule update
#   --no-build       skip the build and launch the existing output
#   --detach         start the app in the background (setsid nohup), log to launch.log, print the PID
#   repository-path  repository to open (default: the Dashboard)
# This script never runs tests.
set -euo pipefail

cd "$(dirname "$(readlink -f "${BASH_SOURCE[0]}")")"

pull=1
build=1
detach=0
repo=
for arg in "$@"; do
    case "$arg" in
        --no-pull) pull=0 ;;
        --no-build) build=0 ;;
        --detach) detach=1 ;;
        -h|--help) sed -n '2,8p' "$0" | sed 's/^# \{0,1\}//'; exit 0 ;;
        --*) echo "run.sh: unknown option: $arg" >&2; exit 2 ;;
        *) repo=$arg ;;
    esac
done

export DOTNET_ROOT="$HOME/.dotnet"
export PATH="$HOME/.dotnet:$PATH"
export DOTNET_CLI_TELEMETRY_OPTOUT=1

if [ "$pull" = 1 ]; then
    git pull --ff-only
    # The build needs externals/Git.hub, externals/ICSharpCode.TextEditor and externals/conemu-inside.
    git submodule update --init --depth 1
fi

if [ "$build" = 1 ]; then
    build_cmd=(dotnet build GitExtensions.Avalonia.slnx -c Debug)
    if command -v systemd-inhibit >/dev/null 2>&1; then
        # --what=sleep needs interactive auth over ssh, so only inhibit idle.
        build_cmd=(systemd-inhibit --what=idle --why="gitext build" "${build_cmd[@]}")
    fi
    "${build_cmd[@]}"
fi

dll=artifacts/Debug/bin/GitExtensions.Avalonia/net10.0/GitExtensions.Avalonia.dll
if [ ! -f "$dll" ]; then
    echo "run.sh: $dll not found; run without --no-build" >&2
    exit 1
fi

# No path: start without arguments so the app shows the Dashboard (from $HOME, so the cwd is never taken as a repo).
dll=$PWD/$dll
log=$PWD/launch.log
app_args=()
if [ -n "$repo" ]; then
    app_args=(browse "$repo")
else
    cd "$HOME"
fi

if [ "$detach" = 1 ]; then
    setsid nohup dotnet "$dll" "${app_args[@]}" > "$log" 2>&1 &
    echo "Started GitExtensions.Avalonia, PID $! (log: $log)"
else
    exec dotnet "$dll" "${app_args[@]}"
fi
