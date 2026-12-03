# Claude Usage Monitor

A lightweight Windows desktop widget that tracks your Claude.ai session and weekly usage limits in real time — with toast alerts, a usage history graph, and system tray support.

> **Not affiliated with or endorsed by Anthropic, PBC. "Claude" is a trademark of Anthropic, PBC.**

---

## Download

[![Downloads](https://img.shields.io/github/downloads/theLonesmith/claude-usage-monitor/total?color=c97248&label=downloads)](../../releases/latest)

👉 **[Download the latest installer from Releases](../../releases/latest)**

Just download the `.exe` installer and run it. No Node.js, no terminal, nothing else required.

---

## Features

- **Session usage bar** — 5-hour window showing % used and time until reset
- **Weekly usage bar** — 7-day window showing % used and time until reset
- **Fable usage bar** — separate 7-day window for the Fable model, when your plan reports one *(new in 1.0.3)*
- **Tracked-window toggles** — show only the usage windows you care about; the widget resizes to fit *(new in 1.0.3)*
- **Multiple accounts** — add several Claude.ai logins, name them, and switch in one click from the widget header, tray menu, or Settings *(new in 1.0.3)*
- **Usage history graph** — an 8-hour timeline plus a daily breakdown of your week, with markers showing where Claude reset your limits, kept per account
- **Tray tooltip** — hover the tray icon to see your current session and weekly usage at a glance
- **Toast notifications** — configurable alerts at warning and critical thresholds
- **Always on top** — stays visible above other windows (toggle in Settings)
- **System tray** — minimize out of the way, always accessible
- **Launch on startup** — auto-starts with Windows, optionally minimized to tray
- **Draggable** — drag the title bar to position the widget anywhere on screen
- **Extra usage bar** — shows your pay-per-use spend when that's enabled on your account
- **One-click login** — logs in to Claude.ai directly inside the app
- **Automatic update alerts** — lets you know when a new version is available (toggle in Settings)
- **Rides out network blips** — a slow or dropped connection is retried automatically, and your last usage numbers stay on screen instead of going blank *(new in 1.0.4)*

---

## Installation

1. Download the installer (`.exe`) from the [Releases page](../../releases/latest)
2. Double-click the installer and follow the prompts (no admin rights required)
3. Launch **Claude Usage Monitor** from your Start Menu or Desktop shortcut
4. Click **Login with Claude** and log in to your Claude.ai account
5. The widget begins showing your live usage immediately

---

## Usage

**System tray:**
- **Left-click** the tray icon → show / hide the widget
- **Hover** the tray icon → see your current session & weekly usage in the tooltip
- **Right-click** the tray icon → Refresh, Check for Updates, Settings, or Quit

**Settings** (gear icon in the widget):

| Setting | Description |
|---|---|
| Accounts | Add, rename, switch, log in/out, or remove Claude.ai accounts |
| Tracked Usage Windows | Choose which bars the widget shows: Session, Weekly, Fable, Extra Usage |
| Allow Notifications | Master on/off toggle for Windows toast alerts |
| Session warning % | Amber bar threshold (default 75%) |
| Session critical % | Red bar + toast threshold (default 95%) |
| Weekly warning % | Same thresholds for the 7-day bar |
| Weekly critical % | |
| Always on Top | Keep widget above all other windows |
| Launch on Startup | Auto-start with Windows |
| Start Minimized | Start hidden to tray (only applies when Launch on Startup is on) |
| Refresh Interval | How often to poll Claude.ai (default: 1 minute) |
| Check for Updates | Checks GitHub for a newer version on launch and once a day |

---

## Troubleshooting

**Installer doesn't seem to do anything when double-clicked**
→ Because the installer is not code-signed, Windows Defender scans the file before allowing it to run. This can take 10-30 seconds on the first launch with no visible indication. **Double-click once and wait** — don't click multiple times or you'll queue up multiple instances. If a "Windows protected your PC" dialog appears, click **More info → Run anyway**. This is a one-time delay; subsequent launches are instant.

**Widget shows "—" after logging in**
→ The app uses Claude.ai's internal browser API. If the format has changed, check the console (right-click widget → Inspect, then Console tab) and [open a bug report](../../issues).

**"Not logged in" right after logging in**
→ The login window may not have caught the session. Close it and try again, making sure to complete the full login and reach the Claude.ai main page.

**"Connection timed out — retrying…"**
→ Claude.ai took too long to answer (a busy server, a Wi-Fi hiccup, or your PC just woke from sleep). Nothing is wrong with the app: it retries on its own, keeps showing your last numbers in the meantime, and the message clears once a check goes through. Versions before 1.0.4 showed this as *"The operation was aborted due to timeout"* and blanked the bars.

**Session expired message**
→ Claude.ai sessions expire periodically. Click Login — it takes a few seconds.

**App doesn't start after install**
→ Try launching from the Start Menu. If nothing happens, check Windows Event Viewer or [open a bug report](../../issues).

---

## Privacy

- All data is stored **locally** on your machine (`%AppData%\claude-usage-monitor\`)
- Nothing is sent to any third-party server — this app talks only to `claude.ai`
- Your Claude.ai session cookie is stored in an isolated Electron session partition
- Uninstalling removes the program files and all app data (settings, usage history, and your Claude.ai login), so a reinstall starts fresh and you'll need to log in again

---

## Building from Source

If you'd prefer to build the installer yourself:

**Prerequisites:** [Node.js LTS](https://nodejs.org) (v18 or later)

```
1. Clone or download this repository
2. Double-click setup.bat   (installs dependencies — ~200 MB, one time only)
3. Double-click build.bat   (compiles the installer — accept the UAC prompt)
4. Find your installer in the dist\ folder
```

For development / running without building:
```
Double-click run.bat
```

---

## Disclaimer

This is an **unofficial, community-built tool**. It is not affiliated with, endorsed by, or sponsored by Anthropic, PBC. "Claude" is a registered trademark of Anthropic, PBC. This app connects to Claude.ai using the same browser-based session API your web browser uses — it is not an official Anthropic product and does not use the Anthropic developer API.

---

## License

MIT — free to use, modify, and distribute.

---

*Built by [Lonesmith](https://buymeacoffee.com/lonesmith)*
