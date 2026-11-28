# Voice FX Studio 2.2 — Pro Studio

Desktop-first browser-based live vocal processing and karaoke workstation. No build, backend, account or API key required. YouTube playback requires internet access.

## Deploy to GitHub Pages
1. Extract the ZIP. Create a GitHub repository (e.g. `voice-fx-studio`).
2. Upload all extracted files and the `assets/` folder directly to the repository root (including `.nojekyll`, `voicefx-worklet.js`, favicon files and `site.webmanifest`). Preserve the folder structure. Commit changes on `main`.
3. Open repository **Settings → Pages → Build and deployment**. Select **Deploy from a branch**, `main`, `/(root)`, then **Save**.
4. Open the HTTPS URL displayed by GitHub Pages (typically `https://YOUR-USERNAME.github.io/voice-fx-studio/`). Enable HTTPS if the option is available. Allow microphone access in the browser when prompted. Do not use the GitHub file preview as the website.

## Use
- Recommended: a current desktop Chrome or Edge browser, microphone, headphones, and an OS that supports the audio devices. Start mic, grant permission, enable speaker/headphones, and keep volume low at first. Headphones prevent acoustic feedback.
- **Audio source**: independent 0–150% mic gain and mute. The original voice-effect input trim remains separate.
- **Signal monitor**: paste a YouTube video URL and choose Open video. Play using the embedded player. Enlarge/restore, native fullscreen, independent video volume and mute, and close are available. If embedding is restricted, try a different video or use Open on YouTube.
- **Studio**: select a preset to enable the rack, adjust live rotary controls or sliders, and open one of the four advanced rack sections at a time. The stereo peak meter measures the local processed audio, not the YouTube iframe.
- **Karaoke**: for a backing track that can be mixed and recorded, load a local audio file. The YouTube player is an independent sound source and is NOT captured in the exported mix. If using loudspeakers, the mic may pick up room sound; use headphones for clean vocal recording.
- **Recording**: choose mix/vocal/music, bit depth and stereo/mono; record one bus per take (up to 10 minutes).
- **Settings**: select devices where supported. Turn off browser noise suppression before starting the microphone if it harms singing quality.

## Local use
Open `index.html` for compatibility-mode audio, or run `START-LOCAL.bat` (requires Python 3) and open `http://localhost:8000`. Use localhost or HTTPS for YouTube (direct file URLs may fail). Keep the worklet file beside index.html. For hosted use there is no need to install Python.

## Limits and testing
Pitch correction is basic monophonic DSP; reference voice matching is not AI voice cloning. Hardware quality, permissions, sample rate and latency vary. Some browsers/devices do not expose output selection. YouTube may block embedded playback or require a referrer, network access or a user gesture; the app cannot override these restrictions. Local audio processing stays in the browser; YouTube is an external service. No mobile layout is promised.

Validated JavaScript syntax and exercised the compatibility audio graph with a synthetic vocal tone in Chromium, including mic-gain/mute logic, rack controls, local backing track, 24-bit stereo WAV recording, and mocked YouTube player API interactions. Live hardware, actual YouTube streaming and a deployed GitHub Pages site were not tested here.

## Branding update (2.2)
Updated website header, studio emblem and footer, plus multi-size ICO/PNG icons and a web manifest. Audio code is unchanged from 2.1. When updating an existing deployment, overwrite the existing files, upload all new assets, and open the deployed HTTPS page. If an old bookmark icon remains, refresh the page (Ctrl+F5), then remove and re-add the bookmark if necessary; browsers control favicon caching. All paths are relative to support GitHub Pages project subdirectories. The manifest supplies shortcut metadata, not an offline service worker.
