<p align="center">
  <img src="icon.png" width="180" alt="AIShot icon">
</p>

<h1 align="center">AIShot</h1>

<p align="center">
  One hotkey: screenshot → <b>straight into the AI app you're talking to</b>.<br>
  <i>No Finder digging · no drag &amp; drop · quick destinations in the menu bar</i>
</p>

<p align="center"><a href="README.ko.md">한국어</a></p>

---

For a regular screenshot, press <kbd>⌘⇧2</kbd> → drag a region (or hit <kbd>Space</kbd> for a window, <kbd>Esc</kbd>
to cancel) → the PNG is saved into your usual screenshot folder **and** handed
to the destination you chose from the [menu bar or Settings](#menu-bar):

| Destination setting | Where regular screenshots go | What gets pasted |
|---|---|---|
| A specific app — Claude, Antigravity, ChatGPT, Codex, Muse, or any other app | that app, regardless of what was frontmost; AIShot opens it when needed by default | configurable: **Automatic**, **PNG image**, or **File path** |
| A terminal — Ghostty, iTerm2, Terminal, WezTerm, kitty, Warp | the CLI agent you keep open there — Claude Code, Codex CLI, Gemini CLI — in whichever window, tab and split the terminal itself last had focused | escaped **file path** + auto ⌘V, optionally followed by <kbd>Return</kbd> |
| Destination **Automatic** + a frontmost terminal or IDE — Ghostty, Terminal, iTerm2, kitty, WezTerm, Warp, VS Code, Antigravity, Cursor | the frontmost app | with Paste as **Automatic**: escaped **file path** + auto ⌘V |
| Destination **Automatic** + a frontmost AI app or browser — Claude, Codex, ChatGPT, Gemini, Muse, Safari, Chrome | the frontmost app | with Paste as **Automatic**: the **PNG itself** + auto ⌘V |
| Destination **Automatic** + anything else | clipboard only; no ⌘V is sent | with Paste as **Automatic**: the **PNG itself**, ready to paste manually |
| **Dropover shelf** (with [Dropover](https://dropoverapp.com) installed) | a Dropover shelf; nothing is pasted and the clipboard is left alone | the capture **file** itself |

With any destination, **Also add each capture to a Dropover shelf** keeps the
paste and puts the capture file in a Dropover shelf as well ([below](#dropover-shelf)).

Every screenshot is also **saved as a file** with the native macOS naming
(`Screenshot 2026-07-08 at 11.09.27 AM.png`), so pasting and archiving happen
in one motion.

**No save-location setup needed**: AIShot saves to the same folder macOS uses for
⌘⇧3/4/5 screenshots. If you've moved that folder (System Settings /
`defaults write com.apple.screencapture location`), AIShot follows
automatically. You only need to configure the save location if you want
AIShot captures in a *different* folder than regular screenshots — run the
built-in folder chooser once:

```sh
open -nb space.techjuicelab.aishot --args --choose-dir
```

Full resolution order: `--out DIR` flag → the app's own folder (set by
`--choose-dir`, or `defaults write space.techjuicelab.aishot saveDir ...`) →
the system screenshot folder → `~/Desktop` (the macOS stock default).

AIShot keeps one lightweight **menu bar host** running. It owns the shortcuts
and opens the selection overlay itself, so the crosshair is up within a few
milliseconds of the key press instead of after an app launch. Saving and
pasting each shot then happens in a short-lived process that exits as soon as
the handoff is complete, so a slow destination never stalls the menu.

A drag started before the overlay was on screen is not lost: AIShot holds it
back from the window underneath and draws the same rectangle into the capture
once the overlay is ready (this uses the Accessibility permission auto-paste
already needs).

## Take a photo with iPhone

Press <kbd>⌘⇧9</kbd> or choose **Take Photo with iPhone…** from the AIShot
menu. Take a picture on your nearby iPhone or iPad and tap **Use Photo**.
AIShot saves it as a JPEG (`IMG_yyyyMMdd_HHmmss.jpg`) in your usual AIShot
folder and delivers it using your existing destination and paste settings.
Cancel from the iPhone or from the Mac waiting panel. Esc also cancels while
AIShot is handling the capture. If you cancel, no device is available, or the
import fails, the clipboard stays unchanged.

Open **Settings → iPhone Photos** to set the saved photo and pasted photo
separately. **Original size** keeps an incoming JPEG as received. **High** and
**Save space** limit the long edge to 2,560 and 1,600 px, respectively. **Custom**
lets you set the maximum long edge (320–12,000 px) and JPEG quality (40–100%).

For pasting, **Use saved photo** is the default. **Optimize for AI** keeps an
incoming JPEG as received when its long edge is at most 2,048 px and it is at
most 1 MB. For other images it first tries
a JPEG with a long edge of up to 2,048 px at 82% quality. AIShot compares the
results of on-device Korean and English OCR with those from the received photo.
If the smaller copy loses recognized text, AIShot uses a larger or full-size
JPEG. The check can only compare text it recognizes in the received photo, so
focus on small print when shooting. **Custom** lets you choose dimensions and
compression, and smaller settings can make text harder to read.

For **Optimize for AI** and **Custom**, apps receive the selected JPEG as an
image or a file path, according to your paste settings. When the JPEG differs
from the saved photo, AIShot saves it alongside with `-AI` or `-Paste` in the
filename. **Use saved photo** follows AIShot's usual PNG or file path behavior.

Use a nearby, unlocked iPhone or iPad. Keep Wi-Fi and Bluetooth on and sign in
to the same Apple Account with two-factor authentication on both devices.
Automatic paste uses AIShot's Accessibility permission. ContinuityCapture's
hotkey trigger was verified on macOS 26.
[Apple's Continuity Camera requirements](https://support.apple.com/en-us/102332)

## Copy text from a screenshot

Press <kbd>⌘⇧1</kbd> or choose **Copy Text from Screenshot…** from the menu bar, then drag over the text
you need. AIShot recognizes Korean and English with Apple Vision and copies
**only the text** to the clipboard, ready for you to paste with <kbd>⌘V</kbd>.
Recognition runs locally, with no network connection or API key.

```sh
open -gnb space.techjuicelab.aishot --args --ocr
```

This dedicated mode ignores the destination and automatic paste settings: it
does not open an app or paste automatically. The PNG is still saved in your
usual screenshot folder. Cancelling with <kbd>Esc</kbd> or capturing an area
where no text is recognized leaves the existing clipboard untouched.

The text follows the layout. A page in two columns is read down the left
column and then the right (it used to interleave them line by line), pieces
that share a row — table cells, a name and a time, a label and its value — are
joined on one line (wide gaps become tabs, so a table pasted into a spreadsheet
keeps its cells), and a blank line marks a paragraph gap or the start of the
next column. A second, low-confidence reading Vision sometimes reports on top
of a line touching the edge of the capture is dropped.

Recognition normally takes a quarter to half a second: the process that does it is
started with the shortcut and loads the recognizer while you are still
selecting, so the capture is read the moment it exists. **The first recognition
after a macOS update takes around 20 s** while Vision recompiles its models
(their cache is kept per macOS build). AIShot does that compile at login, and if
recognition still runs long, **Reading text…** appears near the top of the
screen; paste once it gives way to `✓ Text copied`. The next capture can start
as soon as the text is copied, while that confirmation is still on screen.

## Scrolling capture — a whole window in one image

Press <kbd>⌘⇧8</kbd> and the screen dims with the window under the cursor
highlighted. Click the one you want (<kbd>Esc</kbd> cancels) and AIShot rewinds
it to the top, scrolls to the bottom while photographing it, and matches the
overlaps into **a single tall PNG**. The result is saved and routed to your
destination exactly like a regular screenshot.

This is not browser-only — **anything that scrolls generally works**: Safari,
Chrome, Firefox, native apps. Because nothing outside a window can read its
scroll position, the seam is found by matching pixels, which leaves two limits:

- **Horizontally pinned sidebars** (Wikipedia's table of contents, say) repeat
  down the page. The content is complete; the margins carry echoes.
- Playing video or an infinite-scroll feed can stop the capture early when no
  seam can be justified. Everything up to that point is still exact.

What sits over the bottom edge of the window — its rounded corners, and a bar
that floats there — is taken from the last frame only. At every seam above it
the next frame's view of the same rows is used, so neither shows up down the
page.

### Knowing it finished

The capture opens with the same shutter macOS plays for its own screenshots, and
closes with a short chime and a panel near the top of the screen —
`✓ Scrolling capture complete — 4 frames · 2560×2027` — that fades after a couple
of seconds. A scrolling capture can run for tens of seconds with nothing on
screen, and without a signal there is no way to tell a finished one from a stuck
one. Failures get a different sound and a window explaining why.

The capture is copied and pasted while that panel is still up, well under a
second after the last frame, rather than once it has faded.

A Notification Center banner is posted too when permission exists. macOS often
withholds it from a locally-signed build of AIShot, so the on-screen panel is the
signal that actually arrives.

```sh
defaults write space.techjuicelab.aishot scrollNotify -bool false   # silence it
```

### Text recognition — off by default

Out of the box this is a screenshot and nothing more: a full-resolution PNG,
saved and copied. No recognition runs, because on a long page it costs more time
than the capture did.

There is one reason to turn it on, and it is a good one. A stitched page
routinely passes 30,000 px tall, and **Claude scales image input down to 2576 px
on the long edge** — send the picture alone and the body text arrives too small
to read. If handing long pages to a model is the job, switch **Settings → Scroll
OCR** on and macOS Vision extracts the text to travel with the image: the image
carries the layout, the text carries the content. Korean and English together,
no network and no API key.

| Value | Behavior |
|---|---|
| `off` (default) | no recognition; fastest |
| `sidecar` | paste the image only; write the text to a `.txt` beside the PNG |
| `doublePaste` | paste the image, swap the clipboard to the text, paste again. If the clipboard changes in between, the second paste stops. Copy the text from the .txt beside the image. |
| `textOnly` | paste the text only |
| `auto` | both while the image stays legible, text alone past 8000 px tall |

Vision answers for a piece of a page it cannot handle with part of the text or
none, and no error. AIShot therefore reads a page in pieces of at most
3840×2400 px — a window wider than that, such as one filling a 5K display, is
read through overlapping pieces across its width — and reads again any stretch
that shows something and came back without text. Expect a long page to take a
few seconds per 10,000 px of height.

With recognition on, the text is always written to the `.txt` as well — the
clipboard is transient, the file is not. **The PNG is saved at full resolution
under every setting**; what these change is only what reaches the clipboard.

```sh
defaults write space.techjuicelab.aishot scrollOcrMode doublePaste   # default off
defaults write space.techjuicelab.aishot scrollMaxFrames -int 120   # default 60
```

`scrollMaxFrames` is the stop that keeps an infinite-scroll page from running
forever.

## Menu bar

`build.sh` installs and starts a single menu bar host, then registers it as a
per-user LaunchAgent so it comes back after login. Click the viewfinder icon
for:

- **Capture Screenshot…** — starts the same one-shot interactive capture as
  the hotkey.
- **Copy Text from Screenshot…** — select an area and copy its recognized text
  to the clipboard.
- **Capture Scrolling Screenshot…** — pick a window and capture all of it as
  one stitched image.
- **Take Photo with iPhone…** — open the camera on a nearby iPhone or iPad and
  deliver the photo to your usual destination.
- **Destination: _current app_** — quickly switch between **Automatic
  (Frontmost App)** and installed presets. The current choice has a checkmark;
  **More Destinations in Settings…** opens the full picker.
- **Also Add to Dropover Shelf** — shown when Dropover is installed. When on,
  every capture also goes into a Dropover shelf after the paste.
- **Settings…** — the normal entry point for choosing any app and configuring
  paste format, destination auto-open, focus return, scrolling-capture OCR,
  interface language, iPhone photo quality, and built-in shortcuts.
- **Open Screenshot Folder** — opens the folder AIShot currently saves into.
- **Change Screenshot Folder…** — opens the same folder chooser as
  `--choose-dir` and saves the choice as AIShot's own folder.
- **Check for Updates…** — checks for a new version now
  ([Automatic updates](#automatic-updates)).
- **Quit AIShot** — stops the menu host for this session. The LaunchAgent
  starts it again after the next login.

If the menu icon is not running, start the singleton host manually:

```sh
open -gnb space.techjuicelab.aishot --args --menubar
```

## Destination app — screenshots land in one place

Open **AIShot menu bar → Settings…**. Choose a preset such as Claude,
Antigravity, ChatGPT, Codex, Gemini, or Muse (Meta), or pick any installed `.app` with
**Choose Other…**. Once a destination is set, **regular and scrolling screenshots
and iPhone photos go there regardless of which app was frontmost**. The dedicated
**Copy Text from Screenshot…** mode always copies text to the clipboard.

### CLI agents in a terminal

The destination list has a second section for terminals — Ghostty, iTerm2,
Terminal, WezTerm, kitty, Warp. What you are really aiming at there is the
agent running inside: **Claude Code, Codex CLI and Gemini CLI all read an
image from a file path in the prompt**, which is exactly what path mode
pastes. Pin Ghostty and a shot taken in a browser, Figma or anywhere else
switches to Ghostty and drops the path on the agent's prompt line.

A CLI agent has no bundle ID of its own, so the terminal is the address. AIShot
does not pick the window, tab or split — activating the terminal restores the
surface you last worked in, and the paste lands there. With several agents
open at once, switch to the one you want first, or leave the destination on
**Automatic** and capture with that terminal in front.

By default the path is left on the prompt line with the cursor after it, so
you can type your question and send both together. To hand the shot over
immediately instead, turn on **Press Return after pasting a path into a
terminal** in Settings. It applies only to terminals in path mode — in an
editor like VS Code a Return would just be a newline in the file.

### Dropover shelf

[Dropover](https://dropoverapp.com) keeps files in floating shelves. It has no
composer to paste into, so AIShot hands it the capture **file** — in the
background, without bringing Dropover forward, so focus stays where it was.

- **Shelf only** — choose **Dropover shelf** under **Shelf** at the bottom of
  the destination list. Every capture goes into a shelf and nowhere else:
  nothing is pasted and **the clipboard is left alone**, so collecting a few
  shots to drag somewhere later does not cost you what you copied last.
- **Paste and shelve** — turn on **Also add each capture to a Dropover shelf**
  in Settings or the menu bar. The capture is pasted into the destination as
  usual, then the same file goes into a shelf too — also when the run ended
  with a clipboard copy instead of a paste.

Whether each capture opens a new shelf or joins one already on screen is
Dropover's call: **Settings → Shelf → Adding Files Behavior**. The default,
**Show in New Shelf**, opens one per capture; **Add to Visible Shelf** collects a
run of captures in one. Copy Text (<kbd>⌘⇧1</kbd>) is unaffected and still copies
only the text.

The same panel lets you choose:

- **Paste as**: **Automatic** picks a file path for known terminal/IDE apps
  and a PNG for other destinations; choose **PNG image** or **File path** to
  force that format, including while the destination is Automatic.
- **Open the destination app when it is not running**: on by default. AIShot
  launches the configured app, brings it forward, and pastes. If the app
  cannot be opened or activated, no ⌘V is sent and the capture remains on
  the clipboard (the PNG file is still saved).
- **Return to the previous app after pasting**: off by default, so focus stays
  in the destination and you can immediately type your prompt.
- **Automatic (frontmost app)** as the destination: keeps the
  original routing behavior. With Paste as **Automatic**, known
  terminals/IDEs receive a path, known AI apps/browsers receive the PNG, and
  unsupported apps get clipboard-only.

### Advanced: CLI and `defaults`

The menu bar is the normal way to configure AIShot. For scripts or dotfiles,
the settings panel and the same values remain available from the CLI:

```sh
# open the same settings panel without the menu
open -nb space.techjuicelab.aishot --args --settings

# select a destination
defaults write space.techjuicelab.aishot targetApp claude

# auto | image | path
defaults write space.techjuicelab.aishot targetPasteMode image

# optional: do not open a stopped destination; return after pasting
defaults write space.techjuicelab.aishot autoLaunchTarget -bool false
defaults write space.techjuicelab.aishot returnFocus -bool true

# optional: press Return after pasting a path into a terminal, so the CLI
# agent receives the shot without a second keystroke
defaults write space.techjuicelab.aishot pasteSubmit -bool true

# optional: after the paste, also put the capture file in a Dropover shelf
defaults write space.techjuicelab.aishot dropoverAlso -bool true

# a Dropover shelf only (no paste, clipboard untouched)
defaults write space.techjuicelab.aishot targetApp dropover

# restore Automatic destination routing
defaults delete space.techjuicelab.aishot targetApp
```

Destination aliases: `claude` · `codex` · `chatgpt` · `gemini` · `muse` ·
`antigravity` · `antigravity-ide` · `cursor` · `vscode` · `safari` ·
`chrome` · `ghostty` · `iterm` · `terminal` · `wezterm` · `kitty` · `warp` ·
`dropover`.
Any other app can be selected in the picker or specified by bundle ID
(`osascript -e 'id of app "SomeApp"'`).

You can also bind a hotkey that sends that run to one specific app regardless
of focus. `--target` beats the stored destination for that run:

```sh
open -gnb space.techjuicelab.aishot --args --target codex
```

For Muse, choose **Muse** in the destination menu or Settings, or use
`--target muse`. In Automatic mode, captures paste as PNG images when Muse is
frontmost. Muse ignores ⌘V unless its message box has focus, which it often
does not after you read a reply or switch chats, so before pasting AIShot
clicks the text line of Muse's message box (never the **+** or send buttons)
and puts the pointer back where it was.

Preview what your current setup would do with `--self-test`.

## Install

Requires macOS 14 or later (Apple Silicon or Intel).

**Download** — no toolchain, nothing to build:

1. Get [**AIShot.dmg**](https://github.com/techjuicelab/aishot/releases/latest/download/AIShot.dmg)
   from the latest release.
2. Drag `AIShot.app` into `/Applications`.
3. Open it once. AIShot installs its own menu bar LaunchAgent, confirms that it
   did, and the icon appears in the menu bar — there and after every login.

The app is **not notarized**, so a browser download arrives quarantined and the
first launch is refused. Approve it under System Settings → Privacy & Security
→ **Open Anyway** (on macOS 15 and later, right-click → Open no longer bypasses
this), or clear the flag before launching:

```sh
xattr -dr com.apple.quarantine /Applications/AIShot.app
```

**Build from source** (requires Xcode Command Line Tools):

```sh
git clone https://github.com/techjuicelab/aishot.git
cd aishot && ./build.sh   # builds, signs, installs, and starts the menu bar host
```

Both routes end in the same state, because they run the same installer:
`build.sh` compiles and signs the bundle and then calls `AIShot --install`,
which is exactly what a copy dragged out of the DMG runs on its own first
launch. That installer keeps a single registered copy in `/Applications`,
writes `~/Library/LaunchAgents/space.techjuicelab.aishot.menubar.plist`, and
starts the menu host immediately; captures remain separate one-shot processes.
`/Applications` is group-writable for admin users, so no sudo is involved. On a
managed Mac where it is locked down the installer falls back to
`~/Applications`, and the location can be set explicitly with
`AISHOT_INSTALL_DIR=~/Applications`. Either way a copy left at the other
location is removed — two bundles sharing a bundle ID make `open -a`, the TCC
identity and the menu bar item resolve ambiguously.

A copy started from anywhere else — the mounted DMG itself, `~/Downloads` —
moves itself into the install directory before doing anything else. A
LaunchAgent may only point at a bundle that will still be there once the volume
is ejected. The new copy is made next to the old one first and only then
swapped in, so a failed copy never leaves you without the app. A copy that
macOS runs from a temporary location (App Translocation) is recognized by its
real path instead of being installed over itself.

**Upgrading from an earlier install**: the bundle ID changed from
`com.techjuicelab.aishot` to `space.techjuicelab.aishot`. macOS can wedge a
bundle ID so its status item is created but never placed in the menu bar, and
that state survives reboots and LaunchServices re-registration. Saved settings
migrate to the new domain on first launch and the installer retires the old
LaunchAgent, but macOS sees a new app — **Screen Recording and Accessibility
have to be granted once more**.

## Automatic updates

From 1.4 AIShot updates itself through [Sparkle](https://sparkle-project.org).
The menu bar host checks once a day and offers the update when there is one; to
check on demand, use **Check for Updates…** in the menu bar.

A download is installed only after its EdDSA signature verifies, so a
compromised distribution path cannot get arbitrary code installed. The public
key used for that check ships inside the app bundle.

**If you had been building from source**, the first automatic update switches
the signing identity from your local ad-hoc signature to the distribution
certificate. macOS ties permissions to that identity, so you will have to grant
**Screen Recording and Accessibility once more**. The certificate is stable
afterwards, so later updates will not ask again.

To opt out:

```sh
defaults write space.techjuicelab.aishot SUEnableAutomaticChecks -bool false
```

## Keyboard shortcuts

AIShot provides its own global shortcuts while its menu bar host is running.
Karabiner and other launchers are optional.

| Action | Default shortcut |
|---|---|
| Screenshot | <kbd>⌘⇧2</kbd> |
| Scrolling screenshot | <kbd>⌘⇧8</kbd> |
| Copy screenshot text | <kbd>⌘⇧1</kbd> |
| Take a photo with iPhone | <kbd>⌘⇧9</kbd> |

Open the **menu bar → Settings… → Keyboard Shortcuts** tab, click an action's button,
and press the new combination. <kbd>Esc</kbd> cancels recording; <kbd>Delete</kbd>
without modifiers sets that action to **None**. **Restore Defaults** resets all
shortcuts. Changes apply only after **Save**; **Cancel** keeps the previous
settings. Duplicate combinations and conflicts with macOS or another app identify
the affected action and prevent saving.

The scrolling default is <kbd>⌘⇧8</kbd> to avoid macOS capture shortcuts in the
<kbd>⌘⇧3</kbd>–<kbd>⌘⇧7</kbd> range. When its built-in shortcuts can be registered,
the installer backs up the Karabiner settings file and disables AIShot’s old
default <kbd>⌘⇧1</kbd>/<kbd>⌘⇧2</kbd>/<kbd>⌘⇧6</kbd> rules to prevent duplicate
capture triggers. Backups are stored in
`~/Library/Application Support/AIShot/Backups/`. Rules for other apps and customized combinations
stay in place. If TextShot or another app uses <kbd>⌘⇧1</kbd>, change or disable
one of the competing shortcuts.

To keep using Alfred, Raycast, Shortcuts.app, or Karabiner, bind the command for
the action you want. Set the corresponding AIShot shortcut to **None** when an
external launcher uses the same combination.

```sh
open -gnb space.techjuicelab.aishot --args --capture
open -gnb space.techjuicelab.aishot --args --scroll
open -gnb space.techjuicelab.aishot --args --ocr
open -gnb space.techjuicelab.aishot --args --iphone-photo
```

Launching without arguments starts the menu bar host when it is not running
(opening the app from Finder or Spotlight, or the relaunch after macOS's
"Quit & Reopen" permission prompt) and otherwise starts a one-shot regular
capture, as before. The one exception is macOS opening AIShot as a login item
(System Settings → General → Login Items → Open at Login) while the host is
already running: that launch does nothing. The LaunchAgent already starts the
host at login, so AIShot does not need to be listed there.

## First-run permissions (one-time)

1. First screenshot hotkey press → **Screen Recording** prompt appears and the app exits
   (System Settings → Privacy & Security → Screen & System Audio Recording → allow AIShot).
2. Press again → capture UI appears. On save, a **Files and Folders** prompt
   may appear for your screenshot folder (iCloud Drive / Desktop) — allow it,
   or nothing can be saved.
3. After the first capture with automatic paste → **Accessibility** prompt (for the
   synthesized ⌘V). Until granted, AIShot still copies to the clipboard;
   once granted, pasting is automatic from the next shot on.

The dedicated `--ocr` mode does not need Accessibility permission because it
only copies text and never synthesizes <kbd>⌘V</kbd>.

**Signing and permission persistence**: `build.sh` automatically uses a valid
Keychain code-signing identity named `TechJuice Local Code Signing` when one
is available. Its stable designated requirement lets Screen Recording and
Accessibility grants survive later rebuilds; no script edit is needed.

Without that certificate, the build falls back to ad-hoc signing and an
update may require permission approval again. The installer compares the new
and previously installed designated requirements: it preserves TCC grants
when they match, and runs `tccutil reset All space.techjuicelab.aishot` only
when the signing identity changed so the next capture re-prompts cleanly.

## Flags

```sh
open -gnb space.techjuicelab.aishot --args --mode image
```

| Flag | Description | Default |
|---|---|---|
| `--capture` | run one interactive capture and exit (explicit alias for no arguments while the host is running) | no-argument behavior |
| `--ocr` | select an area, save the PNG, and copy recognized text only; ignores destination and auto-paste | — |
| `--scroll` | pick a window and capture it top to bottom as one image | — |
| `--iphone-photo` | take a photo on a nearby iPhone or iPad, save it as a JPEG, and deliver it to the configured destination | — |
| `--window ID` | scroll-capture this window, skipping the picker (for scripts) | — |
| `--list-windows` | print the window IDs `--window` accepts | — |
| `--scroll-debug DIR` | write every raw frame to DIR and trace the run | — |
| `--menubar` | run the singleton resident menu host until **Quit AIShot** | installed LaunchAgent uses this |
| `--mode auto\|path\|image` | force the paste format instead of auto-detecting | `auto` |
| `--target alias\|bundle-id` | send this run's shot to that app unconditionally (beats the stored destination) | — |
| `--out DIR` | destination folder (this run only) | see save-location order above |
| `--choose-dir` | open a folder picker and save the choice as the app's default | — |
| `--settings` | open destination, paste-format, auto-launch, focus, and shortcut settings | — |
| `--no-paste` | copy to clipboard only, never synthesize ⌘V | — |
| `--timeout SEC` | how long the selection UI may wait | `300` |
| `--self-test` | print folder / frontmost app / permission state and exit | — |
| `--install` | wire this copy up — install it, register the LaunchAgent, start the host — and exit | what `build.sh` and install scripts call |
| `--deliver PNG` | save, recognize and paste an existing capture without opening a capture UI | what the menu bar host calls after its own capture |
| `--warm-ocr` | compile the text recognizer's models (slow only after a macOS update) and exit | what the menu bar host calls at startup |
| `--captured-at UPTIME` | with `--deliver`: when the capture finished, as system uptime in seconds, so the wait before pasting is counted from then | passed by the menu bar host |
| `--ocr-standby` | load the text recognizer, then read `UPTIME<tab>PNG` from standard input and copy that capture's text; exit if the input closes first | what the menu bar host starts with the Copy Text shortcut |

## Customize

Add apps to these categories **without rebuilding** — AIShot reads three
`defaults` arrays at launch:

```sh
# find an app's bundle ID
osascript -e 'id of app "SomeTerm"'

defaults write space.techjuicelab.aishot extraPathApps  -array-add "com.example.someterm"
defaults write space.techjuicelab.aishot extraImageApps -array-add "com.example.chatapp"

# a terminal AIShot does not know, so that pasteSubmit's Return applies to it
defaults write space.techjuicelab.aishot extraTerminalApps -array-add "com.example.someterm"
```

Or edit `pathPasteIDs` / `imagePasteIDs` at the top of
[`main.swift`](main.swift) and re-run `./build.sh`.

## Uninstall

```sh
launchctl bootout "gui/$UID/space.techjuicelab.aishot.menubar" 2>/dev/null || true
rm -f ~/Library/LaunchAgents/space.techjuicelab.aishot.menubar.plist
rm -rf /Applications/AIShot.app
tccutil reset All space.techjuicelab.aishot
defaults delete space.techjuicelab.aishot 2>/dev/null
# if configured, also remove its shortcut from your launcher / Karabiner
```

Log: `/tmp/aishot.log`. A delivered capture's line ends with how long it took,
e.g. `sent path paste (⌘V) to Ghostty (0.52s after the capture)`.

## License

[MIT](LICENSE) © TechJuiceLab
