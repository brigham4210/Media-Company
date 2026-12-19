#!/usr/bin/env bash
# Copies the media company's agents and the /media-company, /video-team and /youtube-publish commands into your Claude setup.
# The copies here in the repo are the originals: edit them, then run this again.
# It only replaces the media company's own files; your other agents and skills are untouched.
# channel-defaults.md is only copied the first time, so your filled-in defaults are never overwritten.
set -euo pipefail
here="$(cd "$(dirname "$0")" && pwd)"
mkdir -p "$HOME/.claude/agents" "$HOME/.claude/skills/media-company" "$HOME/.claude/skills/video-team" "$HOME/.claude/skills/youtube-publish"
cp "$here"/agents/*.md "$HOME/.claude/agents/"
cp "$here/skills/media-company/SKILL.md" "$HOME/.claude/skills/media-company/SKILL.md"
cp "$here/skills/video-team/SKILL.md" "$HOME/.claude/skills/video-team/SKILL.md"
cp "$here/skills/youtube-publish/SKILL.md" "$HOME/.claude/skills/youtube-publish/SKILL.md"
if [ ! -f "$HOME/.claude/skills/youtube-publish/channel-defaults.md" ]; then
  cp "$here/skills/youtube-publish/channel-defaults.md" "$HOME/.claude/skills/youtube-publish/channel-defaults.md"
fi
echo "Installed $(ls "$here"/agents/*.md | wc -l | tr -d ' ') agents, /media-company, /video-team and /youtube-publish. Changes apply from your next Claude session."
