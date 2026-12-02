#!/usr/bin/env sh
# Idempotent installer / updater for the AI Research Agent Kit collection.
# Clones missing components or runs fast-forward updates on existing Git checkouts;
# never overwrites non-Git user directories.

set -eu

TARGET="antigravity"
ONLY="all"

usage() {
  cat <<'EOF'
Usage: sh scripts/install.sh [--target antigravity|claude|codex|cursor] [--only <list>]

Options:
  --target <harness>   Agent harness to install into (default: antigravity)
                         antigravity -> ~/.gemini/config/{skills,plugins}
                         claude      -> ~/.claude/skills
                         codex       -> ~/.agents/skills
                         cursor      -> ~/.agents/skills
  --only <csv>         Comma-separated subset: academic-research,google-colab-cli,codex-collab
  -h, --help           Show this help message
EOF
}

while [ "$#" -gt 0 ]; do
  case "$1" in
    --target)
      TARGET="$2"
      shift 2
      ;;
    --only)
      ONLY="$2"
      shift 2
      ;;
    -h|--help)
      usage
      exit 0
      ;;
    *)
      echo "Unknown option: $1" >&2
      usage >&2
      exit 1
      ;;
  esac
done

case "$TARGET" in
  antigravity)
    SKILLS_DIR="${HOME}/.gemini/config/skills"
    PLUGINS_DIR="${HOME}/.gemini/config/plugins"
    ;;
  claude)
    SKILLS_DIR="${HOME}/.claude/skills"
    PLUGINS_DIR=""
    ;;
  codex|cursor)
    SKILLS_DIR="${HOME}/.agents/skills"
    PLUGINS_DIR=""
    ;;
  *)
    echo "Unsupported --target: ${TARGET} (expected antigravity, claude, codex, or cursor)" >&2
    exit 1
    ;;
esac

wants() {
  [ "$ONLY" = "all" ] && return 0
  case ",${ONLY}," in
    *,"$1",*) return 0 ;;
    *) return 1 ;;
  esac
}

sync_repo() {
  repo_url="$1"
  dest_dir="$2"
  label="$3"

  parent_dir=$(dirname "$dest_dir")
  mkdir -p "$parent_dir"

  if [ -d "${dest_dir}/.git" ]; then
    echo "[update] ${label} -> ${dest_dir}"
    git -C "$dest_dir" pull --ff-only
  elif [ -e "$dest_dir" ]; then
    echo "[skip]   ${dest_dir} already exists and is not a Git checkout; leaving untouched."
  else
    echo "[clone]  ${label} -> ${dest_dir}"
    git clone "$repo_url" "$dest_dir"
  fi
}

if wants "academic-research"; then
  sync_repo \
    "https://github.com/Zer0Echo/academic-research-skill.git" \
    "${SKILLS_DIR}/academic-research" \
    "academic-research-skill"
fi

if wants "google-colab-cli"; then
  sync_repo \
    "https://github.com/Zer0Echo/google-colab-cli-skill.git" \
    "${SKILLS_DIR}/google-colab-cli" \
    "google-colab-cli-skill"
fi

if wants "codex-collab"; then
  if [ -n "$PLUGINS_DIR" ]; then
    sync_repo \
      "https://github.com/Zer0Echo/codex_antigravity_collab.git" \
      "${PLUGINS_DIR}/codex-collab" \
      "codex_antigravity_collab"
  else
    echo "[note]   codex_antigravity_collab is a Google Antigravity plugin (MCP + rules + skill); skipping for --target ${TARGET}."
  fi
fi

echo "Done."
