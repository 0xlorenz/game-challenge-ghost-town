# Ghost Town

A multiplayer ghost-hunting MMO server and browser client written in [Valk](https://valk-lang.dev) (`0.10.9`) for the [MMO Server Challenge](https://github.com/arjaythedev/mmo-server-challenge).

## Gameplay

- **South-to-North Haunted Frontier:** Start in one of 4 Southern Safe Havens hunting peaceful **Wisps**, then push North through **Shades**, **Banshees**, **Revenants**, and **Abyssal Lords**.
- **Safe Zones:** 7 Safe Zones across the frontier protect you from monsters, restore lost lives, and automatically bank your carried ectoplasm into your Safe Vault (`+20%` bonus when banking a full tank).
- **3 Tiered Hell-Rifts:** South, Mid, and North Rifts rotate across the map, rewarding `3×` ectoplasm with monsters scaled to each region.
- **Haunted Chests & Ecto-Radar:** 19 landmark chests award instant Vault Plasma; press `F` to ping the nearest unopened chest.
- **Northern Catacombs:** Unlock the **Crypt Cloak** to enter the *Sunken Ossuary* and *Brimstone Crypt* (Layer 1, `+100%` plasma).
- **World Boss — The Phantom Emperor:** A shared world boss at the Northern Crown Citadel with shared attacks across all players in the arena, a 3-minute respawn timer, `+5,000 P`, and a **golden Crown** above every player who helps defeat him.
- **Knockout Recovery:** Losing all hearts drops unbanked ectoplasm and enters a 20-second spectral recovery state (no teleport, cannot attack).
- **Upgrades (`B`):** Buy upgrades anywhere — Proton Stream, Beam Distance, Cryo-Cooler, Ecto Tank, Ecto-Armor, Electro-Trap, Crypt Cloak, and Life Regen.

## Controls

| Key | Action |
|---|---|
| `WASD` / Arrows | Move & dodge |
| `Left Click` | Aim Proton Beam / damage Boss |
| `Space` | Drop Electro-Trap |
| `E` | Open nearby Haunted Chest |
| `B` | Open Upgrades |
| `F` | Ecto-Radar (ping nearest chest) |
| `Q` | Enter/exit Catacomb on a Crypt Gate |
| `Enter` | Proximity chat |

## Stack & Server Optimizations

- **Language:** [Valk](https://valk-lang.dev) `0.10.9` (native static LLVM-compiled binary with `core.RwLock[T]`, `UdpSendBatch`/`UdpRecvBatch`, and Linux UDP GSO).
- **Zero-Contention 16-Port Worker Fan-Out:** 16 UDP sockets (`PORT..PORT+15`) partitioned exclusively across worker threads (`sendmmsg` / `recvmmsg` batching via `UdpSendBatch` and `UdpRecvBatch`), avoiding cross-thread socket contention.
- **Flat Cache-Friendly Snapshots & AOI:**
  - `25×25` spatial hash grid with row-span interior fast-paths (skipping per-entity distance checks for interior cells) and L1-sized `u16` visibility stamp arrays.
  - Dual-radius staggered AOI (`50u` at 20 Hz, `50–155u` at 5 Hz across 4 tick buckets) with 5-tick delayed slot reuse.
  - Flat 16-byte `SlotHot` records + run-length bulk `S_STATE` `memcpy` directly into datagram buffers.
  - Shared read-only `core.RwLock[T]` world snapshots so fan-out workers read concurrently with zero atomic overhead.
- **O(1) Session Dispatch:** Array-indexed session lookup (`conn_id` -> slot), cached `last_ack`, and stack-allocated `ClientMsg` decoding.
- **Browser Client:** Vanilla HTML5 Canvas + WebSocket client in `web/`, served through `tide-bridge` with persistent server-side accounts (`C_AUTH`/`S_AUTH`, SHA-256 hashed tokens).

## Build & Run

```bash
./install.sh
./build.sh
HOTSPOT_SEED=42 PORT=7000 ./run.sh
```
