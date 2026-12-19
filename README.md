# Your media company

You run the channel. Three departments do the work in a loop: **Content** decides what to make, **Video** makes it, **Channel** releases it and reports what worked, which goes back to Content. You pick what gets made, and nothing is posted or sent without your yes.

Start in Claude Code with `/media-company`, or open the office (the Video Office launcher, or `office.html`) to watch the video team at work.

## Folders
- `company-settings.md`: the rules every agent obeys.
- `inbox/`: drop anything for a new video here: clips, photos, audio, notes, docs, data. You can also click the inbox in the office.
- `videos/<slug>/`: one folder per video. It passes from department to department:
  - `brief.md`: from Content, what the video is and why
  - `raw/`, `assets/`: your clips, and everything else (photos, audio, notes, data, logos)
  - `work/`: the plan, transcript, edit plan, packaging notes, thumbnail HTML
  - `composition/`: the HyperFrames project
  - `renders/`: `final.mp4`, `thumbnail.png`, `short-N.mp4`
  - `status.md`: each desk logs what it did, in order
- `library/`: `brand.md` (who the channel is for, colors, fonts, caption style, look), plus `music/`, `sfx/` and `fonts/`. Shared by every department.
- `departments/content/`: `ideas.md`, `calendar.md`, `research/`.
- `departments/video/`: `team-settings.md`, the video team's own rules (HyperFrames only, ffmpeg off).
- `departments/channel/`: `releases.md`, `incoming/` (comments and stats you export), `replies/` (reply drafts), `reports/`.
- `office.html`: the brick office. `office-status.js` tells it what's happening.

## The departments

| Department | Who | Does | Stays with you |
|---|---|---|---|
| Content | `content-strategist` | idea list with evidence, research, calendar, briefs | picking what gets made |
| Video | `/video-team` and 7 desk agents: `planner`, `story-editor`, `audio-engineer`, `colorist`, `motion-graphics`, `packaging-designer`, `shorts-clipper` | makes each video into a ready-to-post package | being on camera, takes, the look, title and thumbnail |
| Channel | `channel-manager` and `/youtube-publish` | release plans, comment reply drafts, stats reports, the YouTube upload | every post, upload and reply |

`/media-company` coordinates: it hands work to the right department and brings you every question and approval. Agents can't start other agents or talk to you, so the coordinator (your main Claude session) does the handing off. `/youtube-publish` is a skill, not an agent, because it has to stop and ask you before anything goes live.

## How work flows
1. Ask `/media-company` "what should I make next?" The content strategist brings scored ideas; you pick one, and it writes `videos/<slug>/brief.md`.
2. The video team plans it from the brief: hook, script, shot list and recording checklist. You film, or drop in photos, audio, notes and data.
3. The desks make the video, bringing you their questions. In the office, that person walks over to your desk.
4. You review the package: video, thumbnail, title and description.
5. The channel manager plans the release. `/youtube-publish` uploads it after your yes.
6. Later, export the video's stats and comments into `departments/channel/incoming/`. The channel manager drafts replies for you and writes a report, and the content strategist uses it for the next ideas.

## The agents
The 9 agents and the `/media-company`, `/video-team` and `/youtube-publish` commands are in `claude-setup/`. Claude reads them from your Claude setup folder, so after changing any of them here, run:

```bash
~/Media-Company/claude-setup/install.sh
```

On a new computer, clone this repository to `~/Media-Company` and run the same script.

## What stays on this computer
Your footage, everything in `inbox/` and `videos/`, the comments and stats you export (`departments/channel/incoming/` and `replies/`), and the music, sound effects and fonts in `library/` never go into git. Only the company itself is versioned: agents, commands, settings, brand, plans, reports and the office.
