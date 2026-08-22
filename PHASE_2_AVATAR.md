# Phase 2: replaceable real-time avatar

## Decision

Keep the avatar outside both brains. Claude and Codex publish the same body
signals through backtalk, so changing the face never changes a provider SDK,
thread, model, approval policy, or memory.

The first Phase 2 backend should be a local browser-rendered 3D avatar with
audio-driven visemes. It is the only route here that is reliably real-time on
an Intel Core Ultra laptop with integrated Arc graphics. The existing
ai-visualizer remains the zero-risk fallback.

Do not make raw LivePortrait or Kling Avatar the primary live backend:

- [LivePortrait](https://github.com/KlingAIResearch/LivePortrait) animates a
  source image from driving motion; the public project is not a turnkey
  audio-driven conversational avatar.
- [Kling Avatar](https://kling.ai/feature/avatars) is a generated-video
  workflow, not a low-latency local conversation loop.
- Photoreal neural heads generally assume CUDA-class NVIDIA hardware. That is
  a remote-GPU option for this laptop, not the local default.

## Backend order

1. **Existing visualizer:** current state/waveform files, fully local.
2. **Local 3D/WebGL:** GLB or VRM character, Web Audio amplitude plus viseme
   timing, blinking and idle/listening motion. A project such as
   [TalkingHead](https://github.com/met4citizen/talkinghead) is a useful
   implementation reference.
3. **Remote photoreal:** an adapter to a user-controlled NVIDIA host. Start
   with [Ditto](https://github.com/antgroup/ditto-talkinghead), which is
   explicitly audio-driven and designed for streaming. Keep AVTR-1 as an
   experimental listening/speaking backend only after its GPU and licensing
   constraints are acceptable.

## Provider-neutral contract

Every avatar backend consumes body events, never brain events:

| Input | Meaning |
|---|---|
| `idle`, `listening`, `thinking`, `speaking` | Existing backtalk lifecycle state |
| waveform/amplitude frames | Mouth movement fallback |
| PCM audio frames | Higher-quality local or remote lip sync |
| optional viseme frames | Exact mouth shapes when a TTS engine exposes timing |
| `interrupt` | Stop queued animation and audio immediately |

The adapter must expose `start`, `push_audio`, `push_state`, `interrupt`, and
`stop`. A backend failure falls back to ai-visualizer without interrupting the
voice conversation. No backend may hold provider credentials; a remote avatar
gets only audio and animation metadata.

## Acceptance targets

- Local animation stays smooth while Kokoro or Chatterbox runs on CPU.
- Mouth motion starts within 150 milliseconds of audible speech and stops on
  barge-in within one rendered frame plus the audio buffer.
- Claude and Codex can alternate without restarting the avatar server.
- No camera, microphone, or voice-reference clip leaves the laptop unless the
  user explicitly selects a remote backend.
- The entire existing stack still works when the Phase 2 package is absent.
