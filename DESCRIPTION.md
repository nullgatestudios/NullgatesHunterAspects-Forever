**Nullgate's Hunter Aspects** is a hunter addon for **World of Warcraft: Forever**. It keeps **Trueshot Aura** up on your group, shared with every other hunter in your group running the addon, and reminds you when no **aspect** is on.

> **Beta:** this is an early test version and we're looking for hunters to try it. If something doesn't work, run `/naspect check`, then send us the results with a short description.

---

## Features

- **Trueshot Aura** at your highest rank. In Forever it's a 30-minute group buff, with new lower ranks from level 25.
- **Shared between hunters:** in a group with two hunters, one keeps Trueshot Aura up, with no setup.
- **Your aspect:** a button appears whenever no aspect is on. By default it's the best one you know (Hawk first), or pick any aspect in the settings, including Forever's new **Aspect of the Viper**.
- **A bar** with Trueshot Aura's time left on your group. Click to cast.
- **Top Up** and a **smart macro** (`/naspect macro`) that puts on your aspect when none is on, and otherwise keeps up Trueshot Aura.
- **Plan window** with an **Announce** button, and **settings** in their own window or inside Nullgate's Addon Config.

---

## How It Works

1. **Join a group.** The addon finds the other hunters in your group running it.
2. **Trueshot Aura goes to one hunter per group.**
3. **Your bar shows it,** plus your aspect when none is on. It hides while everything is fresh.

---

## Slash Commands

| Command | Action |
| :--- | :--- |
| `/naspect` | Show or hide the plan. |
| `/naspect announce` | Post the plan to group chat. |
| `/naspect config` | Open the settings. |
| `/naspect lock` / `/naspect unlock` | Lock or unlock the bar. |
| `/naspect reset` | Reset the bar's position. |
| `/naspect macro` | Make the smart macro and put it on your cursor. |
| `/naspect check` | Test the addon in your game client and open a bug report to copy. |

Key bindings for **Top Up your buffs** and **Put on your aspect** are under Key Bindings > AddOns.

---

## Supported Languages

All 10 languages the game client runs in:

- English
- Deutsch (German)
- Español (Spanish)
- Français (French)
- Italiano (Italian)
- Português do Brasil (Brazilian Portuguese)
- Русский (Russian)
- 한국어 (Korean)
- 简体中文 (Simplified Chinese)
- 繁體中文 (Traditional Chinese)

The addon uses your game's language automatically. You can switch at any time in the settings; it applies after a `/reload`. The translations were made with machine assistance, so some wording may not be quite right. Corrections are welcome: send a message here on CurseForge or [report on our website](https://nullgatestudios.com/report?addon=hunter-aspects).

---

## Installation

1. Download the latest release.
2. Extract the `NullgatesHunterAspects-Forever` folder into the `Interface\AddOns` folder of your World of Warcraft: Forever installation.
3. Log in on a hunter and type `/naspect config`.

---

## Good to Know

- **Also in Nullgate's Buffs:** Hunter Aspects is part of the all-in-one **Nullgate's Buffs**. If you have both, Hunter Aspects runs and they share your settings.
- **Aspects last until you change them,** so the aspect button only appears when none is on.
- **Spells can't be changed during combat.** Your bar updates as soon as combat ends.
