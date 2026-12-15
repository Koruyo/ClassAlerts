![ClassAlerts](assets/banner.png)

# ClassAlerts

**Alerts around your character for every class.** World of Warcraft · WoW Forever

ClassAlerts shows large, glowing symbols next to your character at the moment something needs
your attention: a proc is up, a buff or debuff is missing, a spell is ready, a supply runs low.
You keep your eyes on the fight instead of on the action bars.

It grows out of [ShamanAlerts](https://github.com/Koruyo/ShamanAlerts) and brings the same idea
to all nine classes. Both addons can be installed side by side (`/cla` instead of `/sha`, own
settings), and ClassAlerts can take over your ShamanAlerts setup.

## What it does

- **Around 225 built-in alerts** for Warrior, Paladin, Hunter, Rogue, Priest, Shaman, Mage,
  Warlock and Druid, each tied to the talent trees it belongs to:
  - **Procs and openings**: Overpower, Revenge, Riposte, Counterattack, Maelstrom Weapon,
    Hot Streak, Fingers of Frost, Missile Barrage, Shadow Trance, Eclipse, Clearcasting ...
  - **Stacks and points** that build up piece by piece: Maelstrom Weapon, Winter's Chill,
    Eclipse, Unsealed Wrath, Fingers of Frost, and the combo points of rogues and druids
  - **Warlock counters**: Soul Shards in the bags and the time of the soulstone
  - **Missing on you**: seal, aura, blessing, aspect, armor, shield, weapon enchant, poison,
    Battle Shout, Inner Fire, Shadowform, Moonkin Form, a missing pet ...
  - **Missing on the target**: Flame Shock, Rend, Serpent Sting, Hunter's Mark, Rupture,
    Shadow Word: Pain, Corruption, Immolate, curse, Moonfire, Insect Swarm, Faerie Fire ...
  - **Spells ready**: Execute, Hammer of Wrath, Stormstrike, Mind Blast, Conflagrate, and the
    big cooldowns of every class
  - **Interrupts** when your target casts something you can stop: Pummel, Shield Bash, Kick,
    Counterspell, Earth Shock, Silence, Hammer of Justice, Feral Charge, War Stomp
  - **Racial abilities**: Blood Fury, Berserking, War Stomp, Will of the Forsaken, Stoneform,
    Escape Artist
  - **Buffs from others**: Innervate, Power Infusion, Blessing of Protection, Blessing of Freedom
- **Your own alerts** for any buff, debuff or spell: "is active", "is missing", "from X stacks"
  or "spell ready".
- **Cooldown bar** with the cooldowns of your class and race, your trinkets, potions and
  healthstone, for warlocks the soulstone and the Soul Shard count; for shamans also the
  totem bar with the active totems.
  The bar starts empty: pick what it shows, or let the Preset button fill in the suggestion
  of your class.
- **Supply warnings** with their own sounds: water, food, potions, bandages, ammunition, soul
  shards, healthstone, reagents, ankh, totems, weapon buffs (stones and oils), hearthstone, repair, bag space,
  and up to six supplies of your own. The
  built-in warnings start switched off: you switch on the ones you want.
- **Options window** in a flat, modern look that matches the EllesmereUI settings (accent
  colour and font are taken over when EllesmereUI is loaded; the classic look stays
  available). Scale it, collapse it to a small bar, choose its font, and let a guided tour
  walk you through every page.
- **1245 graphics made for this addon** in three styles (painted, WoW ability icon style with
  two different pictures for every class spell, plain), plus pictures in parts that build up with every stack or combo point. Every alert can use
  any picture, also the ones of other classes, your own files or pictures from LibSharedMedia.
- **47 sounds** computed for the addon, per alert, with your LibSharedMedia sounds on top.
- **Rotation preview** (off by default). Open **Rotation** to choose one to three icons,
  set their size and position, or test the layout for five seconds outside combat.
  Priorities follow your specialization and learned spells. The test respects disabled alerts.
  With a hostile target in combat, gold marks the highest priority and smaller icons
  show current alternatives. The list updates after each action. It cannot predict
  hidden procs or future resources. Profiles and text exports include these settings.
- **Rotation rules**. An orange exclamation mark flags circular priorities,
  a spell in both cooldown lists, or a missing alert. Hover to see the affected
  spells and use the dropdown to remove individual entries.
- **Per alert**: place, size, color, glow, pulse, rotation, layer, sound and conditions (in
  combat, mana, range, target casting, enemies nearby, target health, players only,
  specialization).
- **Every class from one character**: the class picker in the options window shows the alerts,
  supplies and cooldown bar of any class, so you can set them up without logging over.
- **Profiles and sharing**: save setups as profiles, export them as a short text, import the
  shaman alerts and totem bar from ShamanAlerts with one button or with `/cla import shamanalerts`.
  Both ask first and leave other classes, classless alerts, shared settings and supplies alone.
  You can also paste a ShamanAlerts export. Importing never runs code.
  Text imports support up to 40 custom alerts. For larger setups, save a local profile.
- **10 languages**: English, Deutsch, Français, Español, Italiano, Português, Русский, 한국어,
  简体中文, 繁體中文.

- **Undo** on the profile page reverses the last save, deletion, load or import
  until you reload the UI. You can also use `/cla profile undo`. Restoring a setup
  replaces subsequent edits. Imported saved profiles stay in your library.

## Creating an alert from a spell

Open `/cla` and click **New from spell** at the bottom of an alert page. Enter a spell name
or ID, or drag a spell from the spellbook onto **+ New alert**. Outside combat, **Current auras**
lets you pick a readable effect on yourself or your target. Pick a template and click **+ New alert**.
The new alert belongs to the class you are editing. Sound and combat-only visibility are optional.

For example, choose **On cooldown** to show the icon and remaining time until a spell is ready.
Enable sound for a cue when it becomes ready. **From X stacks** lets you choose a threshold
from 1 to 10. For an effect with a different ID from the spell that applies it, pick the actual
effect from **Current auras**. On **Spell & aura**, you can paste multiple IDs separated by
commas or spaces.

To reuse a custom alert, open **Spell & aura** and click **Duplicate alert**. The copy
starts disabled and keeps the original spell IDs, conditions, appearance and sound.
Its position is independent. Rename it, adjust the settings and enable it when ready.

On **Graphics**, type part of a picture or file name to narrow the current style. Press Escape
to return to the selected picture. You can also add a short label to a graphic or spell icon.

## Editing the cooldown bar

Drag a spell into the spell field or enter its name or ID. Right-click a selected icon to move it
forward, or Shift + right-click to move it back. **Undo** restores up to ten changes to the list
per class until reload. Loading a profile or resetting the bar clears its history.

## Finding an alert

Open `/cla`, choose a class and type a name or spell ID in **Find alert**. Press Enter to open
the first match. The menu next to **+ New alert** filters by enabled or disabled alerts.
Escape in the search field or the × button clears both filters. Right-click a result to
toggle it. On the Graphics tab, use the mouse wheel over a thumbnail to browse pictures.

In **Raid shopping**, select **Only missing items** to hide anything you already have enough of.
This leaves the raid plan and supply warnings unchanged.

## Install

Download `ClassAlerts-vX.Y.Z-forever.zip` from the
[latest release](https://github.com/Koruyo/ClassAlerts/releases/latest), unpack it into
`World of Warcraft\_forever_\Interface\AddOns` and restart the game. `/cla` opens the options,
`/cla help` lists all commands.

## Status

The shaman alerts have been played in the game for a long time. The alerts of the other eight
classes are built from the spell data of Classic and WoW Forever and are still young: some may
react to the wrong spell rank or miss a proc. Alerts for the new WoW Forever talents whose
exact effect is not known yet start switched off.

If something does not show, `/cla status` writes the state of every alert into the chat. Bug
reports and corrections are welcome as an
[issue](https://github.com/Koruyo/ClassAlerts/issues); please name your class and the spell.

## Languages

German and English were written by the author. The other languages were translated by machine;
spell names come from the game client where possible. Each language is one file in `Locales/`.

## Credits

The graphics were made for ClassAlerts with the image generation of ChatGPT (Codex). All sounds
were computed for ClassAlerts. See [Media/CREDITS.txt](Media/CREDITS.txt).

## License

[MIT](LICENSE)
