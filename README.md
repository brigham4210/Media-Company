# Your video team

You run the channel. Seven agents each own one desk of post-production, all working in HyperFrames, and the producer (your main Claude chat) hands each video from desk to desk. You make the choices: desks come to you with questions, and nothing is published without your yes.

The team makes videos. Its job ends with a **ready-to-post package** for each video. Running your social accounts is a separate job (see [Where the team's job ends](#where-the-teams-job-ends)).

Start in Claude Code with `/video-team`, or open the office (the Video Office launcher, or `office.html`) to see the team at work.

## Folders
- `inbox/`: drop anything for a new video here: clips, photos, audio, notes, docs, data. You can also click the inbox in the office.
- `videos/<slug>/`: one folder per video, made by the producer:
  - `raw/`: video clips
  - `assets/`: everything else (photos, audio, notes, docs, data, logos)
  - `work/`: the plan, transcript, edit plan, packaging notes, thumbnail HTML
  - `composition/`: the HyperFrames project
  - `shorts/`: vertical Short projects (only if you ask)
  - `renders/`: `final.mp4`, `thumbnail.png`, `short-N.mp4`
  - `status.md`: each desk logs what it did, in order
- `library/`: `brand.md` (colors, fonts, caption style, look), plus `music/`, `sfx/` and `fonts/` for the team to use.
- `team-settings.md`: the rules every desk follows (HyperFrames only, ffmpeg off, how to ask you questions).
- `office.html`: the brick office. `office-status.js` tells it what's happening.

## The team

| Desk | Who | Runs | Stays with you |
|---|---|---|---|
| 0 | `planner` | when you start from an idea | which hook, what to film |
| 1 | `story-editor` | every video | which takes and cuts |
| 2 | `audio-engineer` | every video | music choice |
| 3 | `colorist` | when there's footage or photos | the look |
| 4 | `motion-graphics` | every video | caption and title style |
| 5 | `packaging-designer` | every video | title and thumbnail |
| 6 | `/youtube-publish` (skill) | after you approve: YouTube upload only | the final yes to publish |
| – | `shorts-clipper` | only when you ask for Shorts | which moments |

The producer is `/video-team`, running in your main Claude session. Agents can't start other agents or talk to you, so the producer does the handing off and brings you their questions. The publisher is a skill, not an agent, because it has to stop and ask you before anything goes live.

## How work flows
1. Give `/video-team` an idea ("plan a video about …"). The planner writes the hook, script, shot list and recording checklist.
2. Drop your files in the inbox (or pick them in the office) and tell `/video-team` "make a video from the new files".
3. The producer moves them into `videos/<slug>/` and runs the desks in order.
4. When a desk needs a decision, it asks you through the producer. In the office, that person walks over to your desk.
5. You review the package (render, thumbnail, title, description) and ask for changes.
6. On your approval, `/youtube-publish` uploads it through YouTube Studio and waits for your final yes.

## Where the team's job ends
For each video, the team delivers a ready-to-post package in `videos/<slug>/`:

- `renders/final.mp4`: the finished video
- `renders/thumbnail.png`: the thumbnail
- `work/packaging.md`: title options with a pick, the description with chapters, and tags
- `renders/short-N.mp4`: vertical Shorts, only if you asked for them

The one posting step the team does is the YouTube upload with `/youtube-publish`, and only after your yes. Everything else about running your channel is **not** this team's job:

- posting to Instagram, TikTok or other apps
- a posting calendar or schedule
- replying to comments and messages
- tracking views, watch time and followers

That's social media management, which is ongoing work rather than one video at a time. If you set up a social media team later, it picks up the package from here, and `/youtube-publish` moves to that team.

## The agents
The 7 agents and the `/video-team` and `/youtube-publish` commands are in `claude-setup/`. Claude reads them from your Claude setup folder, so after changing any of them here, run:

```bash
~/Video-Team/claude-setup/install.sh
```

On a new computer, clone this repository to `~/Video-Team` and run the same script.

## What stays on this computer
Your footage and everything in `inbox/` and `videos/` never goes into git, and neither do the music, sound effects and fonts in `library/` (they're large, and may be licensed). Only the team itself is versioned: agents, commands, settings, brand and the office.
