# Disable Job Heat

SuperBLT mod for PAYDAY 2 by [Javgarag](https://modworkshop.net/user/56979), with a small patch
of mine. Turns off job heat: the XP bonus a heist gets when nobody has played it for a while,
and the penalty when it's played too often.

The original was on ModWorkshop and is no longer listed there. This repo keeps it available.
The first commit is Javgarag's 1.1.0, unmodified; the second is my patch.

## Install

Copy the `Disable Job Heat` folder into `PAYDAY 2/mods/`. Requires
[SuperBLT](https://superblt.znix.xyz/). Local only: it changes your own XP and what you see,
nothing is sent.

## What it overrides

All in `JobManager` (`core.lua`):

| Function | Returns | From |
|---|---|---|
| `get_job_heat_multipliers` | `1` | original |
| `get_heat_color` | neutral heat color | original |
| `current_job_heat_color` | neutral heat color | original |
| `get_job_heat` | `0` (every job at neutral heat) | patch |
| `heat_to_experience_multiplier` | `1` | patch |
| `get_job_heat_color` | neutral heat color | patch |

The original only neutralized the multiplier and two color lookups. The patch also forces the
heat value itself to 0 and the heat-to-XP multiplier to 1, so CrimeNet, the Contract Broker
and the XP calculation all see neutral heat whichever path they take, and covers the per-job
color lookup.

## Credits and license

Made by Javgarag. The original came without a license; it's shared here with credit. If
Javgarag wants it taken down, it will be.
