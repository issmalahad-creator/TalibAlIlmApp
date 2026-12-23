# Reader voices: what is in the app, how a new voice plugs in

Written 2026-12-17 (Ismail asked for a smooth reader, any other free Arabic
voices, and a place for his own voice). Works the same on **Windows and
Android**: every voice below runs through the same offline engine
(`sherpa_onnx`, Piper/VITS models) on both. No voice here is tied to one
platform.

## 1. Voices in the app now

| Voice | Where it comes from | Licence | Quality | Platforms |
|---|---|---|---|---|
| Kareem, Jordanian Arabic, medium (`ar_JO-kareem-medium`) | rhasspy/piper-voices, pinned in `tool/fetch_tts_voice.sh` | MIT | Clear male voice, offline, best free Arabic voice we found | Windows + Android |

Only one built-in voice: it is the only free Arabic voice we found that is
both good enough and licensed for use inside an app.

## 2. Other free Arabic voices we looked at (2026-12-17)

| Voice | Why it is not built in |
|---|---|
| Kareem low (`ar_JO-kareem-low`) | Same speaker, lower quality. Nothing gained |
| Meta MMS TTS Arabic (`facebook/mms-tts-ara`) | CC-BY-NC: non-commercial only. Fine to try at home, not to ship |
| `nipponjo/tts-arabic-*` (FastPitch/Mixer ONNX) | No clear licence, and a different pipeline (not Piper), so it needs its own engine code |
| Coqui XTTS-v2 | Coqui Public Model Licence (non-commercial), large, needs a GPU |
| System voices (Windows Naayf/Hoda, Android Google TTS) | Free and already on many devices, but need a new plugin and sound different on each device. A later option, not done here |

Any other **Arabic Piper voice** can be added without a new build (§3), as
long as its own licence allows the use you have in mind.

## 3. Adding a voice (no rebuild)

In the reader, tap the voice button (person speaking icon), then
**"Add a voice from files"** and pick both files of a Piper voice together:
`name.onnx` and `name.onnx.json`.

What the app does (`lib/services/tts/tts_voice_importer.dart`):

1. Checks the `.json` is a Piper config with an Arabic espeak voice
   (`espeak.voice` = `ar…`). Anything else is refused.
2. Copies the model to the app's own folder, writes `tokens.txt` from the
   config's `phoneme_id_map`, and adds the metadata `sherpa_onnx` needs if
   the model lacks it (same keys as `tool/patch_tts_model_metadata.py`).
3. Reads one short sentence with it. If that fails, the voice is removed
   again and the app says so. Only voices that speak stay on the list.
4. Uses the voice's own `inference` values (speed, noise) and remembers it
   as the reader's voice.

An added voice can be removed from the same menu (asks first). The
built-in voice can't be removed.

## 4. Your own voice (Ismail)

The plan with stages is in `MY_VOICE_PLAN_2026-11-13.md`; the daily routine
is in `RECORDING_DAILY_PLAN.md` and `RECORDING_SESSION_BRIEF.md`. In short:

- **How much:** first trial at about 600 sentences (~1.8 h). A voice good
  enough for books at about 1,300 sentences (~4 h). More sentences keep
  helping. On 2026-11-13 there were 189 recordings (34 min).
- **Format:** WAV, mono, 16-bit, 48 kHz as recorded, no browser processing.
  The dataset step converts to 22.05 kHz.
- **Room:** the same quiet room, the same distance from the microphone,
  every time. No fan, no echo. Re-record any clip that is cut or noisy.
- **Script:** whole natural sentences from the recording script ("Arabic
  (Talib books voice)", built by `tool/voice/build_recording_script.py`
  from the app's own books). By 600 sentences it already covers about 92%
  of the sound pairs found in those books (`VOICE_SCRIPT_REPORT.md`). Not
  single words. Quran recordings stay out of the reading voice.
- **Training:** fine-tune Piper starting from the Kareem medium checkpoint,
  on the **Lenovo PC (RTX 3050, WSL) only**. Never on the other desktop and
  never in the cloud. Scripts are in `tool/voice/`.
- **Into the app:** export the trained model to `.onnx` + `.onnx.json`
  (stage V5) and add it with "Add a voice from files" (§3) on Windows and
  on the phone. Once it is good, it can also ship as a built-in voice pack.
  Starting from Kareem (MIT) keeps your voice free to ship.

## 5. What makes the reading smooth (2026-12-17)

- A PDF line that was wrapped in the middle of a sentence is joined to the
  next one before reading, so the voice no longer stops at every line end.
- Long lines are cut after a full stop or a comma where there is one, not
  just at the nearest space.
- Tatweel, Quranic pause signs, alef wasla and Persian/Urdu letter forms
  are mapped to letters the voice knows instead of becoming spaces inside a
  word.
- Each chunk keeps a short natural edge, fades in and out (no click), and
  ends with a pause sized by its last mark: longer after a full stop than
  after a comma.
- Two players take turns: the next paragraph is loaded while the current
  one plays, and the next page's first paragraph is ready before the page
  ends. No gap from opening each file.
- The same paragraph is never generated twice at once, and the old audio
  cache (made with the old shaping) is cleared once.

## 6. Checks on the Lenovo (not possible in the cloud)

- Listen to a few pages of a Turath book and a PDF from "My library" on
  Windows and on the phone: pauses, joins between paragraphs and pages.
- Add a Piper voice from files on both (for example `ar_JO-kareem-low`) and
  check it reads, switches and is removed cleanly.
- Full release builds for Windows and Android.
