# Ghost Town

A 100% pure safe **Valk** (`0` `@` tokens, `0` `extern fn`, automatic GC) MMO server and browser client built for the [MMO Server Challenge (v1)](https://github.com/arjaythedev/mmo-server-challenge).

## Gameplay

- **South-to-North Haunted Frontier (`10,000 × 10,000`):** Start in one of 4 Southern Safe Havens hunting peaceful **Wisps**, then push North through **Shades**, **Banshees**, **Revenants**, and **Abyssal Lords**.
- **Safe Zones (Auto-Bank & Heal):** 7 Safe Zones (4 starter towns + 3 forward camps) protect you from monsters, recharge lost Shield Lives, and **automatically bank** your carried ectoplasm into your Safe Vault (`+20%` bonus at a full tank).
- **3 Tiered 3× Hell-Rifts:** South Rift (Wisps & Shades), Mid Rift (up to Revenants), and North Rift (Banshees, Revenants & Abyssal Lords) rotate across the central corridor, rewarding `3×` plasma.
- **19 Landmark Haunted Chests + Ecto-Radar (`[F]`):** Ping the nearest unopened chest for a directional cyan compass arrow and instant Vault Plasma rewards.
- **2 Northern Cursed Catacombs (Layer 1):** Unlock the **Crypt Cloak** (`[Q]` on a Crypt Gate) to enter the *Sunken Ossuary* (NW) and *Brimstone Crypt* (NE) for `+100%` plasma.
- **Shared World Boss — The Phantom Emperor (`5050, 950`):** A shared `15,000 HP` non-regenerating World Boss at the Northern Crown Citadel with shared arena attacks, a 3-minute respawn timer, `+5,000 P` Vault Plasma, and a **golden Crown** floating above every contributor (visible to all other players).
- **8 Buy-Anywhere Upgrades (`[B]`):** Proton Stream, Beam Distance, Cryo-Cooler, Ecto Tank (`300 → 30,000 P`), Ecto-Armor (`3 → 8 ♥`), Electro-Trap (`[Space]`), Crypt Cloak, and endgame **Life Regen** (`1 ♥ / 20s → 10s → 5s`).

## Controls

| Key | Action |
|---|---|
| `WASD` / Arrows | Move & dodge |
| `Left Click` | Aim Proton Tether / damage Boss |
| `Space` | Drop Electro-Trap (stuns ghosts, `2×` pull speed, `+25%` plasma) |
| `E` | Open nearby Landmark Haunted Chest |
| `B` | Open Upgrades Forge (anywhere) |
| `F` | Ecto-Radar (pings nearest unopened chest) |
| `Q` | Enter/exit Layer 1 Catacomb on a Crypt Gate |
| `Enter` | Proximity chat |

## Server Architecture

- **100% Safe Valk (`0` `@` tokens):** No `@unsafe`, no raw pointers, no `extern fn`.
- **16-Port Parallel UDP I/O (`src/udp.valk`):** `SO_REUSEPORT` sockets with `UdpRecvBatch` (`recvmmsg`) and `UdpSendBatch` (`sendmmsg` + Linux UDP GSO).
- **Zero-Atomic Parallel AOI Fan-Out (`src/fanout.valk`):** Shares the tick snapshot across worker threads via Valk's `core.RwLock[FanSnapshot]` (`lock mut` during simulation, concurrent non-atomic `lock` reads + hoisted loop bounds checks + grid-ordered `S_STATE` streaming during fan-out).
- **Server-Authoritative Anti-Cheat (`src/world.valk`):** Tether progress, Pack Heat/Overheat, monster aggro, bullets, curse rings, Boss HP/attacks, chests, upgrades, and banking are all validated and stepped server-side at 20 Hz.

## Build & Run

```bash
./build.sh
./run.sh --port 7000 --seed 42
```

For playtesting without losing plasma on death:

```bash
./ghost-town-server --no-death
# or: NO_DEATH=1 ./run.sh
```
