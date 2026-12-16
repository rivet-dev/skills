#!/usr/bin/env bash
# Rebuilds plugin/skills from the published skills as a Markdown-only copy.
#
# Anthropic's plugin directory refuses code, package manifests and build files
# from organizations that are not Verified, so the bundled examples stay out of
# the plugin. Each skill already links to its examples on GitHub.
set -euo pipefail

root=$(cd "$(dirname "$0")/.." && pwd)
out="$root/plugin/skills"

rm -rf "$out"
mkdir -p "$out"

copy_skill() {
	local src=$1
	local name
	name=$(basename "$src")
	if [ -e "$out/$name" ]; then
		echo "duplicate skill name: $name" >&2
		exit 1
	fi

	(cd "$src" && find . -type f -name '*.md' -not -path './examples/*' -print0) |
		while IFS= read -r -d '' file; do
			mkdir -p "$out/$name/$(dirname "$file")"
			cp "$src/$file" "$out/$name/$file"
		done

	sed -i.bak 's/, mirrored under `examples\/` in this skill directory\././' "$out/$name/SKILL.md"
	rm "$out/$name/SKILL.md.bak"
}

# The directory refuses any file named like an instruction file Claude Code
# loads (CLAUDE.md, CLAUDE.local.md, AGENTS.md), in any case. Rename such
# pages to NAME-page.md and point every relative link at the new name.
rename_instruction_files() {
	local file dir base renamed
	while IFS= read -r -d '' file; do
		dir=$(dirname "$file")
		base=$(basename "$file" .md)
		renamed="$base-page.md"
		mv "$file" "$dir/$renamed"
		find "$out" -type f -name '*.md' -print0 |
			xargs -0 sed -i.bak -E "s#(\]\(([^)]*/)?)$base\.md([)\#])#\1$renamed\3#g"
		find "$out" -type f -name '*.md.bak' -delete
	done < <(find "$out" -type f \( -iname 'claude.md' -o -iname 'claude.local.md' -o -iname 'agents.md' \) -print0)
}

for dir in "$root"/*/ "$root"/skills/*/; do
	dir=${dir%/}
	[ -f "$dir/SKILL.md" ] || continue
	copy_skill "$dir"
done

rename_instruction_files

count=$(find "$out" -mindepth 1 -maxdepth 1 -type d | wc -l | tr -d ' ')
[ "$count" -gt 0 ] || { echo "no skills found" >&2; exit 1; }

# The directory refuses plugins whose non-image files total more than 500 KiB.
limit=$((500 * 1024))
bytes=$(find "$root/plugin" -type f ! -name '*.svg' ! -name '*.png' -print0 | xargs -0 cat | wc -c | tr -d ' ')
if [ "$bytes" -gt "$limit" ]; then
	echo "plugin is $bytes bytes, over the directory's $limit byte limit" >&2
	exit 1
fi

echo "built $count skills into plugin/skills ($bytes bytes)"
