# Team settings

Every desk reads this file before starting.

## Editing tool
- All editing happens in HyperFrames compositions, using the CLI through `npx hyperframes …`.
  (`/usr/bin/hyperframes` is the HyperFrames Studio desktop app, not the CLI. Don't call it.)

## Helpers for looking at footage
ffmpeg_for_looking: no

While this is `no`, no desk runs ffmpeg or ffprobe at all. Desks work from what the user tells them
and from frames HyperFrames itself can produce, and the story editor asks the user for a transcript.

Only the user changes this line. If they set it to `yes`, desks may use ffmpeg/ffprobe ONLY to look at
footage (read length and resolution, save still frames into `work/frames/`, detect silences, pull a
temporary audio file for transcription), never to change or export footage.

## Transcription
transcript_source: user
<!-- user = the user pastes or drops a transcript into work/transcript.txt -->

## Questions for the user
Desks can't talk to the user directly. When you need the user's decision (a real choice, not something you can settle from the plan, brand.md or these settings):
- Finish whatever doesn't depend on the answer.
- End your reply to the producer with exactly:
  ```
  QUESTION: <one short question>
  OPTIONS: <option 1> | <option 2> | <option 3>
  ```
  2 to 4 options, each under 8 words, your recommendation first.
- Don't guess the answer, and don't mark yourself done while waiting on it.

## Defaults
- Target length: as short as the content allows
- Hook: the first 5 seconds show the most interesting moment or the payoff
- Main format: 16:9, 1920×1080, 30 fps
- Also make a 9:16 version: no
