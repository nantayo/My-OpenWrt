#!/bin/sh
# 用法: check.sh <设备名|ALL> <家族键>
# 例:   check.sh ALL x86_64        -> 展开为 x86_64 全部设备
#       check.sh 2-7505 x86_64    -> 只选 2-7505
set -e

sel="$1"
target="$2"

matrix=$(jq -c --arg p "$target" --arg d "$sel" '
  .[$p] | to_entries
  | map(select($d == "ALL" or .key == $d))
  | map({
      device: .key,
      artifacts: ((.value.artifacts // []) | join("\n")),
      patches:   ((.value.patches   // []) | join("\n"))
    })
' "$(dirname "$0")/targets.json")

printf 'matrix=%s\n' "$matrix"
