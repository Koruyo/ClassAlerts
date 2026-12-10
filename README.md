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
- **Per alert**: place, size, color, glow, pulse, rotation, layer, sound and conditions (in
  combat, mana, range, target casting, enemies nearby, target health, players only,
  specialization).
- **Every class from one character**: the class picker in the options window shows the alerts,
  supplies and cooldown bar of any class, so you can set them up without logging over.
- **Profiles and sharing**: save setups as profiles, export them as a short text, import the
  shaman alerts and totem bar from ShamanAlerts with one button or with `/cla import shamanalerts`.
  Both ask first and leave other classes, classless alerts, shared settings and supplies alone.
  You can also paste a ShamanAlerts export. Importing never runs code.
- **10 languages**: English, Deutsch, Français, Español, Italiano, Português, Русский, 한국어,
  简体中文, 繁體中文.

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
