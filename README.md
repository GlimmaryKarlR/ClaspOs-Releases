# ClaspOS Official Standalone Releases

Public distribution repository for **ClaspOS** standalone workstation binaries and verified cryptographic checksums.

> **Source Code Notice**: ClaspOS source code is proprietary and private. This repository contains official release documentation, SHA-256 verification hashes, and direct download links to GitHub Release assets.

---

## Latest Release: v0.7.9


What it is?

ClaspOS is a local-first agentic operating layer for a workstation. It connects AI models to the software, local hardware, and files already on your machine — so work happens where your data already lives, not in a cloud chat window.
The idea comes from Asimov's Foundation: a "clasp" is two or more robots sharing one mind. ClaspOS brings that to a computer. It gathers your existing applications, network-connected devices, and AI models into one place, then coordinates them to produce real files and real outcomes — not just chat text.

The three core actions

CLASP — Prompt devices and apps directly in chat. The system discovers hardware on your local network and software already installed on your machine. Tag @device or @app in a conversation and ClaspOS speaks the manufacturer's native protocol to execute the work.

CLUSTER — Put AI, hardware, and humans in the same prompt. One click assembles a team from your tools, industry rules, and neighboring domain specialists. Agents plan, critique, and write verified files to real folders behind human approval gates.

MOBILE — Control the whole stack from your phone. Pair a mobile device to the workstation with zero cloud storage, trigger runs remotely, and communicate over encrypted links.
How it works
1. Discover — The workstation scans installed applications and local network devices, building a live map of what it can control.
2. Keep data internal — Use local open-weight models, custom endpoints, or Bring Your Own Cloud secured with your own identity provider. The On-Prem Data Lock blocks outbound traffic when enabled.
3. Dispatch — Describe the outcome you want. A coordinated agent team works across your tools, audits its own output, and saves finished artifacts to your project folders.
Nothing executes live without review. Emitters run in dry-run mode and write verified files behind configurable approval gates.
What's in the box
- 77 industries covering domain rules, standards, file formats, and protocols
- 1,340+ mapped devices and applications with native software hooks and local hardware protocols
- 42 baseline hubs — ready-to-run starter stacks
- 70+ emitter stacks — each with 20 tested targets and companion audit manifests
- 10+ model providers — local open models or your own cloud endpoints
- An Industry Atlas — a visual map of every device-to-application clasp

What's new — Clasp Native, ClaspLLM, and kernel access in chat

ClaspOS now ships with Clasp Native, a small native foundation that runs beside the workstation app rather than replacing it. It is a two-policy kernel: REGULATED is private, non-egress, and audited; UNREGULATED is shareable over an encrypted agent mesh. Each layer carries 39 industries, 78 in total, selected at runtime with `INDUSTRY <id>`. An industry cannot cross layers.

Inside the kernel is ClaspLLM — a tiny transformer written from scratch in pure Rust, with no downloaded weights and no dependencies. Its fixed 127-token vocabulary produces bounded, in-domain control tokens only. It is policy-aware (it cannot emit another layer's industry token), routes CLASP intents such as design, health, lending, and education, and runs on the same deterministic core from the desktop to WASI edge runtimes. Today a hand-written prior biases the logits; training replaces that later.

The root of trust is now the canonical pure-Rust port of the quantum hash from `quantumhasher2.py`, with a byte-identical Python reference. Boot identity, capability seals, and workload identity use that digest. REGULATED processes additionally carry HMAC-SHA256 attestations with the signing key held in the local macOS Keychain — never in git or in the browser — plus a hash-chained `AUDIT` / `VERIFY` trail. A research-only airlock diode is available: it passes typed, allowlisted aggregate summaries one way from REGULATED to UNREGULATED, never raw records or capabilities, and is off by default.

The kernel is reachable directly from the main ClaspOS chat bar. Type `@ClaspKernel` (or `@app:ClaspKernel`) and the input becomes a kernel command line; replies appear inline with a small `<shell>` badge. Commands include `MODE R|U`, `INDUSTRY [id]`, `CLASP`, `PS`, `CAPS`, `TICK`, `IRQ`, `MEM`, `AUDIT`, `VERIFY`, and `LLM`. Type `@ClaspKernel exit` to return to normal ClaspOS. A bare-metal UEFI build and a VM serial-console path are the next step in the same interface, so the chat experience does not change when the transport does.

Releases are now one command for both products: `npm run ship` for ClaspOS desktop installers and `make ship` for the Clasp Native kernel. Both build every platform, publish binaries as GitHub Release assets, keep only current-version documentation on the public releases repo main page, and prune stale assets.

Architecture

ClaspOS is a local web application. A React interface runs in a window; a Node server on localhost:3000 does the real work — device discovery, application control, file writes, and agent orchestration. The browser only renders. All privilege stays in the local server and main process.

Two kinds of work
Unregulated workflows handle data without special obligations — design, engineering, creative, manufacturing, and other general work. Every new installation starts with 15 free runs. After that, the user chooses to continue with low-cost run packs or move to a regulated seat.

Regulated workflows handle protected data — health records, financial records, legal privilege, government systems, safety-critical operations. The regulated seat unlocks every industry, data control with zero-knowledge redaction, vector caching, immutable audit trails, and decisions records. Runs are purchased in fixed packs, so capability never scales past an approval boundary without a deliberate choice. Regulated industries appear locked until that seat is active.

Data control and on-prem
When enabled:
- Cloud model calls are blocked at the client, with no environment-key fallback
- Analytics and telemetry are killed before initialization
- Web automation goes offline
- External webhooks are blocked
- Learning debriefs skip cloud distillation and stay deterministic
- Local lessons and vector memory never leave the machine

Learning — the Company LLM Hat
ClaspOS learns from the work done on a machine. Every lesson records the seat that taught it, and lessons are merged into an industry master so knowledge is shared across a company while provenance is preserved. Rules are tagged by software and terminology so they can be found and filtered inside large industries. Learned rules outrank static presets, so the system reflects what people actually do.
The Company LLM Hat is a small local model overlay trained only on that machine's workflow, lesson, and vault signals. It can be inspected, exported, retrained, reconfigured, or reset — and each of those actions writes a decision record.
Decision records and governance
For material AI-influenced actions, ClaspOS records:
- authority — what the system was allowed to do (extract, recommend, decide, act)
- decision owner and accountable owner
- policy limits enforced outside the model
- approval requirements
- evidence retained
- control restoration — when and how authority was restored after an incident
These records are frozen, append-only, and attached to emitter output, model training events, and learned lessons. The enterprise governance layer adds roles, tenants, team scoping, and least-privilege checks.

Security
- Loopback-only binding by default — the workstation is not reachable from the LAN unless you explicitly opt in
- Sandboxed renderer with context isolation and no Node integration in page content
- Native protocols and app launches are performed by the main process, never by page JavaScript
- Post-quantum session layer based on ML-KEM-768 key exchange, SHAKE256 key derivation, and ChaCha20-Poly1305 records, with replay protection
- All emitted work includes a companion audit map with provenance, safety policy, and source hash
- Emitters produce verified, synthetic dry-run artifacts — they do not drive live EHR systems, adjudicate real claims, or write to production databases
- Data Control redaction and vector caching are implemented locally; they are not a substitute for a reviewed compliance program
- The post-quantum layer is construction-compatible and audited in-repo, but has not passed formal FIPS validation or external cryptanalysis
- Regulated-seat governance is in the software; legal and regulatory sign-off remains with the institution
ClaspOS is a control system for local AI work. It gives an institution the evidence to show what it authorized, what limits it set, who stayed accountable, and how control would be restored — but accountability itself remains with the people and the organization.

# ClaspShell

What it is

A native application window that acts as a working environment rather than a browser with tabs and an address bar.

The core idea
A normal browser page is a guest in a sandbox. Local applications are host processes with your full user privileges. The browser deliberately keeps them apart — otherwise any website could read your files and run your software.

ClaspShell inverts that boundary. The window is the host environment. Your local applications run through it, with Clasp capabilities available inside it. You log in once; that login is the trust boundary. Everything after inherits it, with no per-app install prompts or "Run anyway" dialogs.

- Login once — authentication establishes the session; no downstream action re-prompts
- Local apps run through it — device discovery, file writes, and application control are native capabilities, not page permissions
- Everything encrypted — hybrid ML-KEM-768 + X25519 sessions, SHAKE256 keys, ChaCha20-Poly1305 records; ML-DSA/SLH-DSA for long-lived identity
- On-prem and regulated seats — the same policies as the rest of ClaspOS, enforced server-side

What it is not
- Not a browser
- Not a way to auto-approve OS security prompts — the environment is trusted instead
- Not a hosted web app — it needs to be on the machine to control the machine

# Quick Start
Install

One-line install (no dependencies):
# macOS / Linux
curl -fsSL https://raw.githubusercontent.com/GlimmaryKarlR/ClaspOs-Releases/main/install.sh | bash

# Windows (PowerShell)

irm https://raw.githubusercontent.com/GlimmaryKarlR/ClaspOs-Releases/main/install.ps1 | iex

Or download a native installer: macOS (Apple Silicon / Intel), Windows, or Linux from the latest release.


# First task

in the sidebar - click initiate clasp.

1. Describe an outcome, not a chat question — "Draft a 3-page report from the Q3 CSVs on my Desktop."
2. Tag what you want used — @excel, @indesign, or a discovered device.
3. Pick a Clasp (one app) or Cluster (a team of agents).
4. Review the output in the artifact folder. Nothing writes live until you approve.


First-run checklist
- Local apps and devices appear in the Devices panel
- A model provider is configured (local Ollama or your own key)
- On-Prem Data is set the way you want (Settings → Shield)
- Free-run counter shows 15
- One test task completes and writes a file you can open
