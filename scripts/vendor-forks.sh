#!/bin/bash
# Keeps rust-core/vendor/ in step with the fork branches it is generated from.
#
# Each vendored crate is a copy of one folder of a fork's `sideinstaller`
# branch: the pinned upstream revision plus one commit per local change (the
# numbered changes in each vendor README). rust-core/vendor/forks.txt records
# which fork commit each folder was made from. The build only reads vendor/,
# so it needs neither the forks nor GitHub.
#
#   scripts/vendor-forks.sh fetch          clone the forks if missing, fetch them and upstream
#   scripts/vendor-forks.sh status         recorded commit vs. branch tip, and whether vendor/ matches
#   scripts/vendor-forks.sh check [crate]  fail if vendor/ differs from its recorded commit
#   scripts/vendor-forks.sh sync [crate]   copy the branch tip into vendor/ and record it
#
# The forks live in $SIDEINSTALLER_FORKS, by default SideInstaller-forks next to
# the main checkout (~/Desktop/SideInstaller-forks). How to change a vendored
# crate or move it to a newer upstream: NOTES.md, "Vendored crates".
set -euo pipefail

ROOT=$(git -C "$(dirname "$0")/.." rev-parse --show-toplevel)
VENDOR=$ROOT/rust-core/vendor
MANIFEST=$VENDOR/forks.txt
# The main checkout's parent, also from a worktree.
COMMON=$(git -C "$ROOT" rev-parse --path-format=absolute --git-common-dir)
FORKS=${SIDEINSTALLER_FORKS:-$(dirname "$(dirname "$COMMON")")/SideInstaller-forks}
TMPROOT=$(mktemp -d "${TMPDIR:-/tmp}/vendor-forks.XXXXXX")
trap '[ -n "$TMPROOT" ] && rm -rf "$TMPROOT"' EXIT

# Files the vendor folder owns: never copied from the fork, never deleted.
# Relative to the crate folder.
keep_files() {
	echo README.md
	case $1 in
	# Written by its build.rs (cbindgen) and gitignored upstream; Cargo.lock is
	# an old standalone lock, unused for a path dependency.
	idevice-ffi) echo idevice.h Cargo.lock ;;
	esac
}

# Paths in the fork folder that are not vendored.
skip_files() {
	case $1 in
	# C examples with their own CMake build; nothing here compiles them.
	idevice-ffi) echo examples ;;
	esac
}

die() { echo "vendor-forks: $*" >&2; exit 1; }

# Manifest rows: crate repo-dir fork-url upstream-url folder branch base commit
rows() { grep -v '^[[:space:]]*\(#\|$\)' "$MANIFEST"; }

row() {
	local r
	r=$(rows | awk -v c="$1" '$1 == c') || true
	[ -n "$r" ] || die "no crate '$1' in $MANIFEST"
	echo "$r"
}

crates() {
	if [ $# -gt 0 ]; then printf '%s\n' "$@"; else rows | awk '{print $1}'; fi
}

repo_of() { echo "$FORKS/$(row "$1" | awk '{print $2}')"; }

need_repo() {
	local repo
	repo=$(repo_of "$1")
	[ -d "$repo/.git" ] || die "$repo is missing; run: scripts/vendor-forks.sh fetch"
	echo "$repo"
}

# Prints a new temporary folder holding what vendor/<crate> should be for fork
# <commit>: the fork's folder, minus the skipped paths, plus the vendor
# folder's own files.
expected_tree() {
	local crate=$1 commit=$2 repo sub tmp p
	repo=$(need_repo "$crate")
	sub=$(row "$crate" | awk '{print $5}')
	git -C "$repo" cat-file -e "$commit^{commit}" 2>/dev/null ||
		die "$crate: commit $commit is not in $repo; run: scripts/vendor-forks.sh fetch"
	tmp=$(mktemp -d "$TMPROOT/tree.XXXXXX")
	# -m: fresh mtimes, so cargo sees a copied file as newer than its last build.
	git -C "$repo" archive "$commit" "$sub" | tar -m -x -C "$tmp"
	tmp=$tmp/$sub
	for p in $(skip_files "$crate"); do rm -rf "${tmp:?}/$p"; done
	for p in $(keep_files "$crate"); do
		rm -rf "${tmp:?}/$p"
		if [ -e "$VENDOR/$crate/$p" ]; then cp -pR "$VENDOR/$crate/$p" "$tmp/$p"; fi
	done
	echo "$tmp"
}

# Lists what differs between <tree> and vendor/<crate>, one `diff -rq` line each.
differences() {
	diff -rq "$2" "$VENDOR/$1" || true
}

# Makes vendor/<crate> equal to <tree>, copying only the files that differ.
apply_tree() {
	local crate=$1 tree=$2 dest=$VENDOR/$1 line rel dir name
	differences "$crate" "$tree" | while IFS= read -r line; do
		case $line in
		"Files $tree/"*" and $dest/"*" differ")
			rel=${line#"Files $tree/"}
			rel=${rel%%" and $dest/"*}
			cp -p "$tree/$rel" "$dest/$rel"
			;;
		"Only in $tree"*": "*)
			line=${line#"Only in "}
			dir=${line%%": "*} name=${line#*": "}
			rel=${dir#"$tree"}
			cp -pR "$dir/$name" "$dest$rel/$name"
			;;
		"Only in $dest"*": "*)
			line=${line#"Only in "}
			dir=${line%%": "*} name=${line#*": "}
			rm -rf "${dir:?}/$name"
			;;
		*) die "$crate: can't apply \"$line\"; fix vendor/$crate by hand" ;;
		esac
	done
}

cmd_fetch() {
	local dir url upstream
	mkdir -p "$FORKS"
	rows | awk '!seen[$2]++ {print $2, $3, $4}' | while read -r dir url upstream; do
		if [ ! -d "$FORKS/$dir/.git" ]; then
			git clone "$url" "$FORKS/$dir"
		fi
		git -C "$FORKS/$dir" remote get-url origin >/dev/null 2>&1 ||
			git -C "$FORKS/$dir" remote add origin "$url"
		git -C "$FORKS/$dir" remote get-url upstream >/dev/null 2>&1 ||
			git -C "$FORKS/$dir" remote add upstream "$upstream"
		git -C "$FORKS/$dir" fetch --tags origin
		git -C "$FORKS/$dir" fetch upstream
	done
}

cmd_status() {
	local crate repo branch commit tip tree diff
	for crate in $(crates "$@"); do
		read -r _ _ _ _ _ branch _ commit <<<"$(row "$crate")"
		repo=$(need_repo "$crate")
		tip=$(git -C "$repo" rev-parse --verify -q "$branch" || echo "?")
		tree=$(expected_tree "$crate" "$commit")
		diff=$(differences "$crate" "$tree")
		printf '%-22s recorded %.10s, %s tip %.10s%s, vendor/ %s\n' "$crate" "$commit" "$branch" "$tip" \
			"$([ "$tip" = "$commit" ] || echo ' (differs)')" \
			"$([ -z "$diff" ] && echo matches || echo DIFFERS)"
	done
}

cmd_check() {
	local crate commit tree diff failed=0
	for crate in $(crates "$@"); do
		commit=$(row "$crate" | awk '{print $8}')
		tree=$(expected_tree "$crate" "$commit")
		diff=$(differences "$crate" "$tree")
		if [ -n "$diff" ]; then
			echo "$crate: vendor/$crate differs from fork commit $commit:"
			printf '%s\n' "$diff" | sed -e "s|$tree|fork|g" -e "s|$VENDOR/$crate|vendor|g" -e 's/^/  /'
			failed=1
		else
			echo "$crate: matches fork commit $commit"
		fi
	done
	return $failed
}

cmd_sync() {
	local crate repo branch commit tip tree
	for crate in $(crates "$@"); do
		read -r _ _ _ _ _ branch _ commit <<<"$(row "$crate")"
		repo=$(need_repo "$crate")
		tip=$(git -C "$repo" rev-parse --verify "$branch^{commit}")
		tree=$(expected_tree "$crate" "$tip")
		apply_tree "$crate" "$tree"
		[ -z "$(differences "$crate" "$tree")" ] || die "$crate: vendor/$crate still differs after sync"
		# Swap the hash in place, keeping the columns aligned.
		awk -v c="$crate" -v t="$tip" '$1 == c {sub($8, t)} {print}' "$MANIFEST" >"$MANIFEST.tmp"
		mv "$MANIFEST.tmp" "$MANIFEST"
		# A tag keeps the recorded commit reachable after the branch is rebased.
		git -C "$repo" tag -f "vendored/${tip:0:12}" "$tip" >/dev/null
		echo "$crate: vendor/$crate now from $branch @ ${tip:0:12} (was ${commit:0:12})"
	done
	echo "Push the fork tags: git -C <fork> push origin --tags"
}

case ${1:-} in
fetch | status | check | sync)
	c=$1
	shift
	"cmd_$c" "$@"
	;;
*) sed -n '2,17s/^# \{0,1\}//p' "$0" && exit 2 ;;
esac
