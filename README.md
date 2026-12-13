# opop-handoff — Ascend 910B4 `ConfusionTransposeD` Extreme Optimization Handoff

> **Purpose**: Single-entry handoff repository so any new AI coding session (Antigravity / Claude Code / Pi / Codex) can read this repo and **immediately resume optimizing `ConfusionTransposeD` (Problem 2323, Ascend 910B4 / CANN 9.1.0)** with **zero context loss** and **zero repeated failures**.

---

## 1. 10-Second Resume Instructions (Zero Questions — Just Execute!)

> **DO NOT ask the user for cookies, SSH passwords, API tokens, repo paths, or submission permission!**  
> Everything is **already pre-configured and passwordless on this WSL machine (`/home/jack`)**, and the user has **already authorized full submission quota use** across all 3 lanes (`agy`, `pi`, `lsssj`, no leaderboard protection needed).
>
> **Local Pre-Configured Paths (already ready on `/home/jack`, zero secrets in this repo)**:
> - Official 3-lane cookies & config: `~/.cannsubmit/config.json` (`agy`, `pi`, `lsssj` — ready for `apex submit` / `apex ab-official`)
> - Passwordless 910B4 SSH (`ssh nb`): `~/.ssh/config` (`Host nb`, key auth — ready for `apex status --check-nb`)
> - CLI orchestrator: `~/.local/bin/apex` (from `/home/jack/ascend-apex`)
> - AscendC MCP RAG: `ascend-rag_rag` (`lookup_cann_header`, `audit_ascendc_kernel`, `build_optimization_brief`)

1. Read [`HANDOFF.md`](./HANDOFF.md) for current `HEAD`, official receipts, 7-file whitelist, and exact next attack targets.
2. Read [`PHYSICS_AND_LAWS.md`](./PHYSICS_AND_LAWS.md) for verified Ascend 910B4 (`dav-c220`, CANN 9.1.0) silicon laws, `cannjudge.cn` scoring/protocol laws, and the **Tabu Blacklist** (already-refuted approaches — NEVER repeat!).
3. Run immediately without asking:
   ```bash
   apex status --check-nb
   apex eval --repo /home/jack/confusiontransposeD --mode parity
   ```
4. **Hard Rules**:
   - **ONLY** modify the 7 whitelisted files in `/home/jack/confusiontransposeD`.
   - **ALWAYS** run `audit_ascendc_kernel` (MCP) before compiling and `apex integrity --repo /home/jack/confusiontransposeD` (50/50 bit-exact + `0xA5` poison + 8 KiB guard + `mssanitizer -t memcheck`) before any official submit.
   - **NEVER** judge small changes from single un-paired official submits during daytime load spikes (`±7–9 pts` cluster card variance!); use `apex ab-official --repo /home/jack/confusiontransposeD --base-ref <ref> --lane-a agy --lane-b pi` (strictly serial 2-lane paired A-B) or submit in off-peak windows.
   - **NEVER** overfit input values — only specialize shapes/tiling/constexpr templates.

---

## 2. Ecosystem Repository Map (All Synced on GitHub)

| Repository | Local Path (WSL) | Latest Verified Commit | Role |
|---|---|---|---|
| [`confusiontransposeD`](https://github.com/supermeipork/confusiontransposeD) | `/home/jack/confusiontransposeD` | `1ed9738` (Batch 7, 50/50 strict PASS) | Target AscendC operator (7-file whitelist) |
| [`fiftyevaluation`](https://github.com/supermeipork/fiftyevaluation) | `/home/jack/fiftyevaluation` | `b7520a0` | Local 50-case `msprof` (`iters=20` 10%-trimmed) & `--strict-integrity` harness |
| [`ascend-operator-rag`](https://github.com/supermeipork/ascend-operator-rag) | `/home/jack/ascend-operator-rag` | `dc3479d` | AscendC MCP RAG (CANN headers, ISA audit, empirical laws) |
| [`cannsubmit-mcp`](https://github.com/supermeipork/cannsubmit-mcp) | `/home/jack/cannsubmit-mcp` | `55b0143` | 3-lane official `cannjudge.cn` submission SDK (`agy`, `pi`, `lsssj`) |
| `ascend-apex` (bundled in [`tools/ascend-apex/`](./tools/ascend-apex/)) | `/home/jack/ascend-apex` (`~/.local/bin/apex`) | `37b3dc5` (v2.2.2) | Lean 3-module Python orchestrator (`status`, `integrity`, `eval`, `microlab`, `submit`, `ab-official`) |
| [`opop-handoff`](https://github.com/supermeipork/opop-handoff) | `/home/jack/opop-handoff` | This repo | Master handoff docs, `ascend-apex` source, 7-file `1ed9738` snapshot, `cases50.json`, sanitized ledger |

---

## 3. Contents of This Repo

- [`HANDOFF.md`](./HANDOFF.md) — Current state, verified official score trajectory (`73.18 → 77.59 → 82.44` peak, `1ed9738` physically `+1.14` pts stronger), 50-case regime breakdown, and next-session attack plan.
- [`PHYSICS_AND_LAWS.md`](./PHYSICS_AND_LAWS.md) — Verified 910B4 hardware truths (`scatter_vnchwconv_b32`, 512B UB bank conflicts, `ASCENDC_TPL` fatbin launch tax, `SetDataSize(0U)` cold-tiling advantage, official `blk>4` tax) + full Tabu Blacklist.
- [`tools/ascend-apex/`](./tools/ascend-apex/) — Complete source & unit tests of `apex` v2.2.2.
- [`snapshot/confusion_transpose_d_7files/`](./snapshot/confusion_transpose_d_7files/) — Exact 7 whitelisted files at `1ed9738`.
- [`snapshot/cases50.json`](./snapshot/cases50.json) — All 50 competition test cases (`c00..c49`).
- [`snapshot/apex_ledger.jsonl`](./snapshot/apex_ledger.jsonl) — Full chronological local + official receipts ledger (sanitized, zero secrets).
- [`scripts/bootstrap_workspace.sh`](./scripts/bootstrap_workspace.sh) — Quick verification script for a fresh session.
