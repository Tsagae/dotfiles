#!/usr/bin/env bash
# Optional laptop-specific host configuration.
# Run manually on the laptop host (not part of `dotfiles host`):
#   ~/dotfiles/host/laptop.sh   (or: dotfiles laptop)

set -euo pipefail

DOTFILES_DIR="$(cd "$(dirname "$(readlink -f "${BASH_SOURCE[0]}")")/.." && pwd)"
# shellcheck source=../lib/common.sh
source "$DOTFILES_DIR/lib/common.sh"

FORCE="${FORCE:-0}"

usage() {
	cat <<EOF
Usage: $(basename "$0") [--force] [-h|--help]

Apply optional laptop-specific configuration on the Fedora host.
Not executed automatically by 'dotfiles host'; run manually when needed.

Options
  --force    Run even if inside a container
  -h, --help Show this help
EOF
}

for arg in "$@"; do
	case "$arg" in
	--force) FORCE=1 ;;
	-h | --help | help)
		usage
		exit 0
		;;
	*) die "Unknown option '$arg'. Run '$(basename "$0") --help' for usage." ;;
	esac
done

if is_container && ((FORCE == 0)); then
	die "This looks like a container. Laptop setup is meant for the real machine (use --force to override)."
fi

have grubby || die "grubby is not installed (this script is meant for a Fedora host)."

section "Laptop configuration"
log "Disabling AMD Adaptive Backlight Modulation (amdgpu.abmlevel=0)"
as_root grubby --update-kernel=ALL --args="amdgpu.abmlevel=0"

section "Done"
ok "Laptop configuration applied. Reboot for kernel parameter changes to take effect."
