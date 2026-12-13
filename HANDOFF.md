# HANDOFF — Exact Project State & Next-Session Attack Plan

**Last Updated**: 2026-12-13  
**Target**: `ConfusionTransposeD` (Problem `2323`, `pid = 6ad9878b3ff2fef7e8fe31c1`, `cannjudge.cn`, Ascend 910B4 / CANN 9.1.0)  
**Leaderboard Reference**: National #1 `phdexe = 85.76` (759 teams; `vis_avg ≈ 84.4`, `hid_avg ≈ 85.9`, visible times `[3.8902, 3.5767, 3.6167, 3.4133, 3.4702]`).  
**Our Verified Official Peak**: **`82.44`** (`5152767`, `sid=6b1e71b385ad43bbe062867f`, `vis=84.29`, `hid=82.23`, beating `phdexe` on `c0, c1, c2`!).  
**Current `HEAD`**: **`1ed9738`** (Batch 7, 50/50 `--strict-integrity` + `mssanitizer memcheck_errors=0`, physically **`+1.14` local-proxy points stronger** than `5152767`!).

---

## 1. Official 7-File Whitelist (`/home/jack/confusiontransposeD`)

**ONLY** these 7 files are packaged and graded by `cannjudge.cn`:
1. `op_host/confusion_transpose_d_def.cpp`
2. `op_host/confusion_transpose_d_infershape.cpp`
3. `op_host/confusion_transpose_d_tiling.cpp`
4. `op_kernel/confusion_transpose_d.cpp`
5. `op_kernel/confusion_transpose_d.h`
6. `op_kernel/confusion_transpose_d_tiling_data.h`
7. `op_kernel/confusion_transpose_d_tiling_key.h`

---

## 2. Verified Commit & Official Receipt Trajectory

| Batch | Commit | Key Changes | Local `proxy_total` | Official `sid` (Lane) | Official Score (`vis` / `hid`) | Notes |
|---|---|---|---:|---|---|---|
| Base | `511965b` | `c49/c26 blk=4`, `c33 blk=32` | `75.2` | `6b1e6479` / `6b1e6a8b` (`agy`) | `75.18` / `73.18` | Paired base |
| **Batch 1** | `c93308e` | `c33` inpad+3stage, `c16` contig+2D pad, `c30` nobank, `c28 blk=2`, `c31` 3stage, `c26` aligned `DataCopy` | `77.25` | `6b1e6b5c` (`pi`) | **`77.59`** (`81.82` / `77.12`) | **Paired `+4.41` pts** (`hid +4.58`) |
| **Batch 2** | `5152767` | `c33` flipped-axis `rs=0..3, rep=16` 64KB (`7.88→5.72us`), `c32 blk=16`, `c31 blk=32` | `77.44` | `6b1e71b3` (`pi`) | **`82.44`** (`84.29` / `82.23`) | **Paired `+5.22` pts** (`hid +5.36`); also hit `vis=86.35` on `6b1e79c7` |
| Batch 3 | `c3e0b3d` | `c03/c07` `Cast→Gather→Cast` (`SetDataSize(512U)`) | `77.54` | `6b1e73f1` (`pi`) | `74.74` (`77.46` / `74.44`) | Reverted later: `512B` cold GM tiling hurt `c03` on official |
| Batch 4 | `3873f25` | `c31` (`blk=16`) & `c29` native `TransDataTo5HD<uint32_t>`, 16-slot `ASCENDC_TPL` | `78.94` | `6b1e7a9b` (`pi`) | `74.15` (`81.56` / `73.33`) | Proved 16-slot TPL adds `+0.165us` (`-5.04` pts) globally! |
| **Batch 6** | `9509df9` | Clean `5152767` (6-slot TPL + `c03/c07` SWAR) + native `Vnchw32` on `c31(blk=16), c29, c16` | `78.08` | `6b1e80fd` (`agy`) | `73.88` (`78.83` / `73.33`) | Peak-hour cluster contention (`+0.20us` on unchanged `c1..c4`) |
| **Batch 7 (HEAD)** | **`1ed9738`** | Batch 6 + **`SetDataSize(0U)` zero-GM-tiling** UB transpose on 7 tiny cases (`c2,c4,c5,c8,c9,c10,c12`) | **`78.58`** | `6b1e853a` (`agy`) | `73.78` (`79.87` / `73.10`) | `+1.04` `vis_avg` over `9509df9` in same busy window; physically strongest binary (`+1.14` local pts over `82.44` `5152767`) |

---

## 3. Current 50-Case Physical Efficiency (`1ed9738`, `apex eval --mode parity`)

| Regime | Count (Weight) | Avg Eff vs PureCopy Floor | Remaining Top Headroom Cases |
|---|---:|---:|---|
| **`A_tiny` (`<= 4 KiB`)** | 42 (84%) | **`97.6%`** | `c28` (`1.28us`, 91%), `c18` (`1.23us`, 94%), `c20` (`1.23us`, 94%) |
| **`B_mid` (`8–64 KiB`)** | 5 (10%) | **`90.2%`** | `c30` (`1.83us`, 86%), `c16` (`1.47us`, 89%), `c29/c26/c49` (>90%) |
| **`C_large` (`>= 1 MiB`)** | 3 (6%) | **`80.9%`** | **`c33`** (`5.74us`, 63%, `cs=46.1`), `c32` (`5.26us`, 80%, `cs=63.8`), `c31` (~98–100 pts!) |

---

## 4. Environment & Credentials Layout (Local WSL — NOT stored in this repo!)

- **Remote 910B4 (`ssh nb`)**: Ephemeral 2-hour AtomGit pod behind Cloudflare Tunnel (`ssh.zhongmengdong.tech:2222`), auto-restarted by remote `cann_infinite` supervisor.
  - CANN 9.1.0 env on `nb`: `source /opt/atomgit/ascend/env_910.sh`
  - Auto-recovery & cold reinstall of CANN 9.1.0: `apex status --check-nb` (~8s warm, ~175s cold reinstall).
- **Official Submission Lanes**: `~/.cannsubmit/config.json` (3 lanes: `agy`, `pi`, `lsssj`; 50 submits/day/lane = 150/day total; `guard_score=False`).
- **Fast 20-Second `microlab` Compilation on `nb`**:
  ```bash
  source /opt/atomgit/ascend/env_910.sh
  bisheng --cce-aicore-arch=dav-c220 -x asc -O3 -std=c++17 /tmp/probe.cpp \
    -I$ASCEND_HOME_PATH/include -I$ASCEND_HOME_PATH/include/ascendc/basic_api/impl \
    -I$ASCEND_HOME_PATH/include/ascendc/basic_api/interface -I$ASCEND_HOME_PATH/include/ascendc/high_level_api \
    -L$ASCEND_HOME_PATH/lib64 -lascendcl -lruntime -o /tmp/probe
  msprof --application="/tmp/probe" --output=/tmp/prof --ai-core=on --aic-metrics=PipeUtilization
  ```

---

## 5. Immediate Next-Session Attack Plan (Prioritized)

1. **Off-Peak Official Peak Check (0 code risk)**:
   - Submit `1ed9738` during an off-peak window (late night / early morning Beijing time) via `apex submit --repo /home/jack/confusiontransposeD --lane agy` to measure its true quiet-card official score (expected **`84–86+`**, challenging National #1 `phdexe = 85.76`!).
2. **Shrink `ASCENDC_TPL` from `6` slots → `3` or `4` slots? (High-leverage hypothesis!)**:
   - We proved `16 slots → 6 slots` saved **`-0.165 us` (`+5.04` official points!)** across ALL 50 cases!
   - Test whether `6 slots → 4 slots` (or `2 slots` on non-fp32 / unified `3–4` slots) shaves another `-0.05 to -0.15 us` across all 42 tiny cases (`84%` weight)! Verify via `apex ab-official`.
3. **Extend `SetDataSize(0U)` Zero-GM-Tiling to Remaining `<= 128B` Tiny Cases**:
   - `c39/c44` (`96B fp32` in `CTD_M1`, 2 cases), `c45` (`128B fp16` in `CTD_M1`), `c23` (`24B fp32`), `c25/c48` (`48B fp32`), `c24` (`112B fp32`), `c21/c27` (`128B fp32`) — test in `microlab` first and verify via `apex ab-official`.
4. **Attack `c33` (`int8 128×16384`, `5.74 us`, `blk=32`, ONLY case `< 63` pts!)**:
   - Currently `vnchwconv.b8` takes `2.77 us` (`vec_ratio=0.612`) because `dstHighHalf=false/true` does RMW on 32B blocks.
   - Explore: (a) `blk=24` or `blk=20` vs `blk=32` official launch-tax tradeoff; (b) `TransDataTo5HD<uint16_t>` + fast vector byte de-interleave (`vunzip` / `Gather` / `TransData` 2-stage) to bypass `vnchwconv.b8` RMW bottleneck!
5. **Attack `c30` (`fp16 256×128`, `1.83 us`, `blk=4`) & `c18/c20/c15/c17` (`fp32 1.22–1.25 us`)**:
   - Check if `c30` `blk=4` can overlap `2×8KB` with `+32B` nobank padding, or if `c15/c17` can use `TransDataTo5HD<uint32_t>`.
