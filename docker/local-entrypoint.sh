#!/bin/bash

set -euo pipefail

usage() {
	cat <<'EOF'
Usage:
  docker run --rm -it -v "$(pwd)":/gluon gluon [--shell]
  docker run --rm -it -v "$(pwd)":/gluon gluon --build <target>

Options:
  --shell          Open an interactive shell.
  --build TARGET   Run actions/run-build.sh for TARGET.
  --help           Show this message.

With no options, actions/run-build-local.sh is executed.
EOF
}

export CCACHE_DIR="${CCACHE_DIR:-/gluon/.ccache}"
export CCACHE_MAXSIZE="${CCACHE_MAXSIZE:-20G}"
export MAKEFLAGS="${MAKEFLAGS:--j$(nproc)}"
mkdir -p "$CCACHE_DIR"

case "${1:-}" in
	--shell)
		cd /gluon
		exec bash
		;;
	--build)
		if [ "$#" -ne 2 ]; then
			echo "Error: --build requires a target." >&2
			usage >&2
			exit 2
		fi
		cd /gluon
		exec ./actions/run-build.sh "$2"
		;;
	--help|-h)
		usage
		;;
	*)
		if [ "$#" -ne 0 ]; then
			echo "Error: unknown argument: $1" >&2
			usage >&2
			exit 2
		fi
		cd /gluon
		exec ./actions/run-build-local.sh
		;;
esac
