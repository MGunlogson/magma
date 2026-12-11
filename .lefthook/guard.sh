# shellcheck shell=sh
# Sourced by every lefthook git hook before lefthook runs (lefthook.yml `rc`;
# STANDARDS.md § Hooks). lefthook 2.3.2's stage_fixed hides unstaged changes
# before pre-commit jobs run and puts them back at stale line numbers when a
# fixer adds or removes lines, so no job can see them; refuse partly staged
# files here instead.
case "${0##*/}" in
pre-commit)
	partial=$(git diff --cached --name-only -z --diff-filter=ACMR |
		xargs -0 -r git diff --name-only --)
	if [ -n "$partial" ]; then
		echo "These staged files also have unstaged changes:" >&2
		echo "$partial" | while IFS= read -r f; do echo "  $f"; done >&2
		echo "Stage them whole, or set the rest aside (git stash push --keep-index) and commit again." >&2
		exit 1
	fi
	;;
esac
