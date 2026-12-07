# Ghost Town

A multiplayer ghost-hunting MMO server and browser client written in [Valk](https://valk-lang.dev) for the [MMO Server Challenge](https://github.com/arjaythedev/mmo-server-challenge).

## Gameplay

- **South-to-North Haunted Frontier:** Start in one of 4 Southern Safe Havens hunting peaceful **Wisps**, then push North through **Shades**, **Banshees**, **Revenants**, and **Abyssal Lords**.
- **Safe Zones:** 7 Safe Zones across the frontier protect you from monsters, restore lost lives, and automatically bank your carried plasma into your Safe Vault (`+20%` bonus when banking a full tank).
- **3 Tiered Hell-Rifts:** South, Mid, and North Rifts rotate across the map, rewarding `3×` plasma with monsters scaled to each region.
- **Haunted Chests & Ecto-Radar:** 19 landmark chests award instant Vault Plasma; press `F` to ping the nearest unopened chest.
- **Northern Catacombs:** Unlock the **Crypt Cloak** to enter the *Sunken Ossuary* and *Brimstone Crypt* (`+100%` plasma).
- **World Boss — The Phantom Emperor:** A shared world boss at the Northern Crown Citadel with shared attacks across all players in the arena, a 3-minute respawn timer, `+5,000 P`, and a **golden Crown** above every player who helps defeat him.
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

## Build & Run

```bash
./build.sh
./run.sh --port 7000 --seed 42
```
