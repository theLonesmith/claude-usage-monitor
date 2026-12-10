# Claude Usage Monitor

A lightweight Windows desktop widget that tracks your Claude.ai session and weekly usage limits in real time — with toast alerts, a usage history graph, and system tray support.

> **Not affiliated with or endorsed by Anthropic, PBC. "Claude" is a trademark of Anthropic, PBC.**

---

## Download

[![Downloads](https://img.shields.io/github/downloads/theLonesmith/claude-usage-monitor/total?color=c97248&label=downloads)](../../releases/latest)

👉 **[Download the latest installer from Releases](../../releases/latest)**

Just download the `.exe` installer and run it. No Node.js, no terminal, nothing else required.

> Windows may show a SmartScreen warning. Click "More info" → "Run anyway".

---

## Screenshots / Demo Video

<table>
  <tr>
    <td align="center" width="50%">
      <img src="screenshots/2-usage-bars.png" alt="Usage Bars"/><br/>
      <sub><b>Live session, weekly, Fable & extra usage bars</b></sub>
    </td>
    <td align="center" width="50%">
      <img src="screenshots/8-account-switcher.png" alt="Account Switcher"/><br/>
      <sub><b>Switch between Claude.ai accounts in one click</b></sub>
    </td>
  </tr>
  <tr>
    <td align="center" width="50%">
      <img src="screenshots/3-history-8hrs.png" alt="History Chart"/><br/>
      <sub><b>Usage history — past 8 hours</b></sub>
    </td>
    <td align="center" width="50%">
      <img src="screenshots/4-weekly-breakdown.png" alt="Weekly Breakdown"/><br/>
      <sub><b>Weekly usage breakdown by day</b></sub>
    </td>
  </tr>
  <tr>
    <td align="center" width="50%">
      <img src="screenshots/5-settings.png" alt="Settings: accounts and tracked windows"/><br/>
      <sub><b>Settings — accounts & tracked usage windows</b></sub>
    </td>
    <td align="center" width="50%">
      <img src="screenshots/7-settings-alerts.png" alt="Settings: alerts and preferences"/><br/>
      <sub><b>Settings — alert thresholds & preferences</b></sub>
    </td>
  </tr>
  <tr>
    <td align="center" colspan="2">
      <img src="screenshots/6-login-screen.png" alt="Login Screen"/><br/>
      <sub><b>Login screen</b></sub>
    </td>
  </tr>
  <tr>
    <td align="center" colspan="2">
      <video src="https://github.com/user-attachments/assets/7840cdb9-2952-483d-abe6-4211fc4fc04a" controls width="100%"></video><br/>
      <sub><b>Claude Usage Monitor in action</b></sub>
    </td>
  </tr>
</table>

---

## Features

- **Session usage bar** — 5-hour window showing % used and time until reset
- **Weekly usage bar** — 7-day window showing % used and time until reset
- **Fable usage bar** — separate 7-day window for the Fable model, when your plan reports one *(new in 1.0.3)*
- **Tracked-window toggles** — show only the usage windows you care about; the widget resizes to fit *(new in 1.0.3)*
- **Multiple accounts** — add several Claude.ai logins, name them, and switch in one click from the widget header, tray menu, or Settings *(new in 1.0.3)*
- **Usage history graph** — an 8-hour timeline plus a daily breakdown of your week, with markers showing where Claude reset your limits, kept per account
- **Tray tooltip** — hover the tray icon to see your current session and weekly usage at a glance
- **Toast notifications** — configurable alerts at warning and critical thresholds; if usage jumps past both at once, you get one alert for the higher one, not two *(1.0.7)*
- **Always on top** — stays visible above other windows (toggle in Settings)
- **System tray** — minimize out of the way, always accessible
- **Launch on startup** — auto-starts with Windows, optionally minimized to tray
- **Draggable** — drag the title bar to position the widget anywhere on screen
- **Extra usage bar** — shows your pay-per-use spend when that's enabled on your account
- **One-click login** — logs in to Claude.ai directly inside the app
- **Automatic update alerts** — a quiet banner at the top of the widget with a Download link when a new version is out; close it and it stays away until the next version (toggle in Settings) *(banner new in 1.0.7)*
- **Rides out network blips** — a slow or dropped connection is retried automatically, and your last usage numbers stay on screen instead of going blank *(new in 1.0.4)*
- **Limit resets** — see the free limit resets your account holds (weekly or Fable), how many you have, and when they expire, right under the usage bars; an expiry date within 7 days shows in orange *(new in 1.0.6, orange dates in 1.0.7)*
- **Reset alerts** — a banner at the top of the widget when a new reset arrives or an unused one has 3 days left; dismiss it with ✕ and it's gone for good. The widget grows and shrinks from the top, so its bottom edge stays where you put it *(new in 1.0.6)*
- **Stays logged in** — switching between accounts, or a brief hiccup on Claude.ai's side, no longer signs an account out *(fixed in 1.0.7)*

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
| Limit Reset Alerts | Banner in the widget when a new limit reset arrives or an unused one has 3 days left |
| Always on Top | Keep widget above all other windows |
| Launch on Startup | Auto-start with Windows |
| Start Minimized | Start hidden to tray (only applies when Launch on Startup is on) |
| Refresh Interval | How often to poll Claude.ai (default: 1 minute) |
| Check for Updates | Checks GitHub for a newer version on launch and once a day |

---

## Requirements

- Windows 10 or 11
- An active Claude.ai account

---

## How It Works

Runs an embedded browser session logged into Claude.ai and reads your usage data directly from the page — no API keys, no third-party servers.

---

## Troubleshooting

**Installer doesn't seem to do anything when double-clicked**
→ Because the installer is not code-signed, Windows Defender scans the file before allowing it to run. This can take 10-30 seconds on the first launch with no visible indication. **Double-click once and wait** — don't click multiple times or you'll queue up multiple instances. If a "Windows protected your PC" dialog appears, click **More info → Run anyway**. This is a one-time delay; subsequent launches are instant.

**Widget shows "—" after logging in**
→ The app uses Claude.ai's internal browser API. If the format has changed, check the console (right-click widget → Inspect, then Console tab) and [open a bug report](../../issues).

**"Not logged in" right after logging in**
→ The login window may not have caught the session. Close it and try again, making sure to complete the full login and reach the Claude.ai main page.

**"Claude.ai is busy — retrying…"
→ Cloudflare, which sits in front of Claude.ai, briefly showed the app its "checking your browser" page instead of your usage. It passes on its own: the app keeps your last numbers on screen and your login, and the message clears once a check goes through.

**"Connection timed out — retrying…"**
→ Claude.ai took too long to answer (a busy server, a Wi-Fi hiccup, or your PC just woke from sleep). Nothing is wrong with the app: it retries on its own, keeps showing your last numbers in the meantime, and the message clears once a check goes through. Versions before 1.0.4 showed this as *"The operation was aborted due to timeout"* and blanked the bars.

**"Session expired — please log in again"**
→ Claude.ai has signed this account out (sessions expire now and then). Open Settings and click **Log in** next to the account; it takes a few seconds. The app keeps checking in the meantime, so if it was only a brief hiccup on Claude.ai's side, the message clears by itself. Versions before 1.0.7 threw the login away on any such hiccup, which could sign an account out when you switched accounts.

**App doesn't start after install**
→ Try launching from the Start Menu. If nothing happens, check Windows Event Viewer or [open a bug report](../../issues).

---

## Privacy & Security

- **Your data never leaves your machine.** The app only communicates directly with `claude.ai` — no third-party servers, no analytics, no telemetry.
- **No API keys required.** The app uses the same browser session you'd use normally — it reads your usage data directly from the page.
- **Your login is stored locally.** Your Claude.ai session is stored in an isolated Electron session on your own PC, the same way a browser stores a cookie.
- All data is stored locally on your machine (`%AppData%\claude-usage-monitor\`)
- Updating to a new version keeps your settings, usage history, and logins
- Uninstalling removes the program files and all app data (settings, usage history, and your Claude.ai login), so a reinstall starts fresh and you'll need to log in again
- **SHA256 hash available** on the [releases page](../../releases/latest) if you'd like to verify your download hasn't been tampered with.

> If you have specific security questions, feel free to [email me](mailto:hello@lonesmith.com).

---

## Found a Bug?

[Email Me](mailto:hello@lonesmith.com?subject=Bug%20Report%20%E2%80%94%20Claude%20Usage%20Monitor&body=App%20Version%3A%20v1.0.7%0AWindows%20Version%3A%20%0A%0ASteps%20to%20reproduce%3A%0A1.%20%0A2.%20%0A%0AExpected%20behavior%3A%0A%0A%0AWhat%20actually%20happened%3A%0A%0A%0A(Attach%20a%20screenshot%20if%20helpful)) with your Windows version and a description of what happened.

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

☕ If this saves you from hitting the limit mid-conversation, consider [buying me a coffee](https://buymeacoffee.com/lonesmith)!

*Built by [Lonesmith](https://buymeacoffee.com/lonesmith)*
