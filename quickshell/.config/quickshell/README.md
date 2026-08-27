# bar-standalone

The Omarchy Quickshell bar and notification daemon, extracted into a
self-contained folder for personal dotfiles. No Omarchy shell, no launcher,
no settings app — just the bar, its widgets/panels, and notifications.
Fully de-branded: no code path references `omarchy-*` commands; all helper
scripts are vendored in `bin/`.

## What's included

| Piece | Where |
|---|---|
| Bar engine (drag-reorder, popups, vertical mode, transparency) | `shell/plugins/bar/Bar.qml` |
| Workspaces, tray, keyboard layout, active window, mic, spacer | `shell/plugins/bar/widgets/` |
| Notification daemon + toast UI (history + IPC) | `shell/plugins/notifications/` |
| Clock, audio, bluetooth, network, power widgets+panels | `shell/plugins/panels/` |
| On-screen volume/brightness OSD | `shell/plugins/osd/` |
| Theme/layout singletons and UI kit | `shell/Commons/`, `shell/Ui/` |
| Helper scripts called by the panels | `bin/` |

## What was removed vs upstream Omarchy

- Launcher menu (`omarchy.menu`), weather, system-update, agents indicator,
  media widget/service, tailscale/dropbox
- The whole indicators slot (DND, recording, dictation, reminder, night
  light, stay awake) and the monitor/brightness panel — re-add by copying
  `widgets/Indicators*`, `indicators/` or `panels/monitor/` from upstream
- App library / launcher, image picker, lock screen, polkit, background,
  clipboard, emojis and most panel-style plugins
- Clock middle-click timezone menu (`omarchy-menu-timezone`) — right-click
  still cycles time format, left-click opens the clock panel
- Double-click on empty bar space toggling transparency — use the IPC
  `shell toggleBarTransparency` instead
- Notification click-to-focus via `omarchy-hyprland-focus-app` — clicking a
  toast only runs the notification's own actions now
- Transparent-bar text contrast helper (`omarchy-bar-text-color`) — in
  transparent mode the bar keeps the theme foreground color
- DNS "Custom" provider option — only DHCP / Cloudflare / Google remain;
  set anything else with plain `nmcli`

Easy add-backs (copy the folder from upstream `shell/plugins/`, then rename
its id `omarchy.X` → `bar.X`): `wifiqr` and `speedtest` buttons in the
network panel already try to summon them.

## Running

```bash
./run.sh            # quickshell -n -p shell/
```

Add to Hyprland autostart instead of the Omarchy shell:

```
exec-once = ~/path/to/bar-standalone/run.sh
```

Note: if the Omarchy shell is also running, both claim
`org.freedesktop.Notifications` and duplicate every IPC handler — run one or
the other.

## Audio input/output switching

Switching devices calls `bin/bar-audio-*-set-default`, which sets the
WirePlumber default via `wpctl` + `pactl` and moves running streams over.
After switching it verifies the device actually became active: WirePlumber
refuses to activate hardware whose port jack-detects as "not available"
(e.g. the analog headset mic with nothing plugged in), so that case gets a
desktop notification instead of silently doing nothing.

Unlike upstream, the panel does not pin `Pipewire.preferredDefaultAudio*`.
A pinned preference re-asserts itself forever and makes later switches look
stuck; without it, WirePlumber is the single source of truth.

## The bin/ helpers

Panels invoke these by absolute path (`Quickshell.shellDir/../bin`), so the
folder must stay next to `shell/`. Adapted from Omarchy's CLI with branding
removed:

| Script | Used by | Notes |
|---|---|---|
| `bar-audio-output-set-default` | audio + bluetooth panels | wpctl/pactl switch, moves streams (keeps EasyEffects put), verifies |
| `bar-audio-input-set-default` | audio panel | same for sources, verifies |
| `bar-audio-output-sink` | audio panel | resolves default output through any DSP chain to the physical sink |
| `bar-audio-sink-availability` | audio panel | marks sinks whose ports are unavailable |
| `bar-bluetooth-device` | bluetooth panel | pair/connect/disconnect/forget sequencing |
| `bar-bluetooth-power` | bluetooth panel | rfkill-backed power toggle that survives reboots |
| `bar-battery-status` | power panel | upower + sysfs telemetry |
| `bar-powerprofiles-list` / `bar-powerprofiles-set` | power panel | `powerprofilesctl` wrappers |
| `bar-system-stats` | power panel | cpu/memory/load from `/proc` |
| `bar-network-status` | network panel | ip/nmcli/iw connection details + ping samples |
| `bar-network-band` | network panel | show/pin Wi-Fi band (2.4/5/6/auto) |
| `bar-dns` | network panel | per-connection DNS via nmcli (DHCP/Cloudflare/Google); "Custom" prints an nmcli hint |

External tools they wrap: `wpctl`, `pactl`, `bluetoothctl`, `rfkill`,
`upower`, `powerprofilesctl`, `nmcli`, `iw`, `ip`, `jq`, `ping`. Everything
degrades gracefully if a tool is missing.

## Config

- Bundled defaults: `config/shell.json`
- User overrides: `~/.config/bar-standalone/shell.json` (created on first
  change; drag-reordering modules in edit mode writes here)

Layout entries reference plugin ids: `bar.workspaces`, `bar.clock`,
`bar.keyboard-layout`, `bar.tray`, `bar.bluetooth`, `bar.network`,
`bar.audio`, `bar.power`, plus `bar.active-window`, `bar.microphone`,
`bar.spacer` which ship but are not placed by default. The built-in bar
engine itself is id `bar.engine`.

## Theming

Colors are read from `~/.local/state/bar/current/theme/{colors.toml,shell.toml}`
(same format as Omarchy theme files) with a user override at
`~/.config/bar-standalone/shell.toml`. Copy an existing theme's TOMLs there to
get started; otherwise a built-in fallback palette is used. To keep following
`omarchy-theme-set` switches on an Omarchy system, symlink:

```bash
mkdir -p ~/.local/state/bar/current
ln -s ~/.local/state/omarchy/current/theme ~/.local/state/bar/current/theme
```

Notification hints `bar-glyph` / `bar-exec` (set via notify-send hints) enable
glyph icons and click-to-run actions; internal action toasts identify as
app name `bar-action`.

The hidden-bar flag lives at `~/.local/state/bar/toggles/bar-off`
(create/remove the file to hide/show).

## IPC

The shell registers a `shell` IPC target (via any quickshell IPC caller):

```bash
quickshell -p shell/ ipc call shell toggle bar.audio
quickshell -p shell/ ipc call shell listShellConfig
```

Notifications register their own `notifications` target (`toggleDnd`,
`showHistory`, `dismissAll`, ...). Send test toasts with any standard
`notify-send`.

## Updating from upstream Omarchy

Files under `Commons/`, `Ui/`, `services/`, `plugins/` are verbatim copies
except:
- plugin ids renamed `omarchy.*` → `bar.*` (and `omarchy.bar` → `bar.engine`)
  across manifests and code
- paths moved to `~/.config/bar-standalone/` and `~/.local/state/bar/`
- manifest `author`/`omarchy` metadata keys stripped
- helper invocations point at `bin/` instead of `omarchy-*` on `$PATH`
- `Microphone.qml` middle-click routes through the host instead of the
  omarchy-shell CLI
- audio panel drops preference-pinning and reports failed switches
- clock widget has no middle-click timezone menu
- bar has no double-click transparency toggle or adaptive text contrast

To pull an upstream fix, copy the file again and re-apply those spots.
