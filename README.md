# Nullgate's Hunter Aspects - Forever

> **Status: beta** (1.0.0-beta.1). Looking for hunters to test it. See [CHANGELOG.md](CHANGELOG.md).

**Nullgate's Hunter Aspects** is a hunter addon for **World of Warcraft: Forever**. It shares Trueshot Aura between the hunters in your group and keeps your aspect on. It's also a module of [Nullgate's Buffs](https://github.com/nullgatestudios/NullgatesBuffs-Forever).

## How It Works

1. **Data:** `tools/generate_buff_data.py` reads every rank, level and duration from the newest Forever build on wago.tools (product `wowf`) into `Data/Buffs.lua`.
2. **Engine (`Engine.lua`, pure):** the hunters in your group who know a buff and switched it on share it, rotated by name, so every copy computes the same plan from the same hello messages.
3. **Plan (`Plan.lua`):** these buffs reach your whole party (only your own group in a raid), so each of yours is one row with the least time left on anyone in your group who's in range, cast on yourself.
4. **Bar, smart macro, plan window, settings and `/naspect check`** use the shared toolkit `NullgateBuffKit.lua` (see the suite's AI_GUIDE.md).

## Tests

```
lua tests/run.lua      # data, ranks, sharing, messages
lua tests/smoke.lua    # the whole addon with stand-in game API (Buffs runs it against its module too)
lua tests/locales.lua  # every string in all 10 languages
```

`package.ps1` runs them and builds the zip.
