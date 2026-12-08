# HandleVault · Advance Wheel (10)

![HandleVault · Advance Wheel](./assets/advance-wheel-banner.svg)

**Live View:** [handlevault-official.github.io/ops-advance-wheel](https://handlevault-official.github.io/ops-advance-wheel/)

> Next-level double-wheel pacing and workflow system from **HandleVault** — built for deeper lead times, buffer windows, and structured operational checkpoints.

---

## Overview

**Advance Wheel** (`ops-advance-wheel`) is a local-first operational pacing tool featuring an interactive **outer rotating workflow dial**, an **inner checkpoint & date ring**, a **Safety Buffer Shift** slider (`-7d` to `+14d` / `15m` steps for time-based modes), and an instant copyable **Handoff & Status Brief**.

All state (active mode, anchor date/time, dial step rotation, sub-profile, safety buffer, surface theme, and sound toggle) is persisted automatically in `localStorage`.

---

## Included Advance Wheels (10 Modes)

| # | Mode | Anchor Input | Profiles / Sub-Options |
|---|------|--------------|------------------------|
| 01 | **Supply & Lead-Time Pacer** | Target Stock-Ready Date | `14d Standard`, `28d Extended` |
| 02 | **Client Retainer & Milestone Gate** | Target Handover Date | `14d Sprint`, `30d Retainer` |
| 03 | **Cash Runway & Payroll Window** | Target Settlement / Payout Date | `15d Cycle`, `30d Cycle` |
| 04 | **Operations & Rollout Gate** | Target Rollout / Go-Live Date | `21d Rollout`, `45d Major` |
| 05 | **Same-Day Dispatch & Cutoff Pacer** | Target Dispatch / Handoff Time | `60m Cutoff`, `30m Express` |
| 06 | **FIFO Stock & Shelf-Life Pacer** | Stock Receive / Batch Date | `7d Short-Shelf`, `30d Cycle` |
| 07 | **Event & Launch Reverse-Pacer** | Target Launch / Event Date | `21d Launch`, `35d Campaign` |
| 08 | **Renewal & Compliance Pacer** | Renewal / Expiry Date | `30d Renewal`, `60d Compliance` |
| 09 | **Sprint / Deep-Work Pacer** | Deep-Work Block Start Time | `50m Block`, `90m Block` |
| 10 | **Invoice & Collection Pacer** | Invoice Issue Date | `Net 15`, `Net 30` |

---

## Features

- **Double-Wheel Interactive Dial**: Drag the outer dial to step anchor dates/times (`15°` per step), drag the inner checkpoint ring to shift the safety buffer, or tap the center hub for `+1` step.
- **Keyboard & Button Controls**: Step backward/forward with buttons or arrow keys, pick exact date/time anchors, and reset to each mode's default anchor.
- **Safety Buffer Shift**: Shift all calculated checkpoints between `-7` and `+14` steps in real time.
- **5 Surface Palette Themes**: `Slate Teal`, `Navy Ops`, `Amber Ledger`, `Indigo Studio`, and `Forest Field`.
- **Synthesized Soft Tick Audio**: Web Audio API tactile dial feedback with mute toggle.
- **Handoff & Status Brief**: One-click copyable summary of the active mode, anchor, buffer, and all four calculated checkpoints.

---

## Project Structure

```text
.
├── .github/
│   └── FUNDING.yml        # GitHub sponsorship configuration
├── scripts/
│   ├── start.sh           # Install dependencies (if needed) & start server
│   └── check.sh           # Run syntax/lint/build & file integrity checks
├── .editorconfig          # Consistent editor indentation & line endings
├── .env.example           # Environment variable template (PORT, HOST)
├── .gitignore             # Git ignore rules for Node.js, env, OS, and IDE files
├── index.html             # Self-contained frontend application (HTML/CSS/JS)
├── LICENSE                # MIT License
├── metadata.json          # App metadata
├── package.json           # Node.js scripts and Express dependency
├── README.md              # Project documentation
└── server.js              # Express static server bound to 0.0.0.0:3000
```

---

## Getting Started

### Prerequisites

- **Node.js** `>= 18` (tested on Node.js 22)
- **npm**

### Quick Start (npm)

```bash
npm install
npm run dev
```

Open `http://localhost:3000` in your browser.

### Quick Start (Bash Script)

```bash
bash scripts/start.sh
```

### Verification & Checks

```bash
npm run lint
npm run build
# or run the full check script:
bash scripts/check.sh
```

---

## Environment Variables

Copy `.env.example` to `.env` if you need to customize the server port or bind host:

```env
PORT=3000
HOST=0.0.0.0
```

---

## License

Licensed under the [MIT License](./LICENSE).
