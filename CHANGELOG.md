# Changelog

## 0.3.0
- Built-in alerts for every class, not only shamans. Each class gets its own list, grouped into
  attacks and procs, alerts on the target, buffs and reminders, and cooldowns:
  - Warrior: Overpower, Revenge, Execute, Victory Rush, Bloodthirst, Mortal Strike, Shield Slam,
    Battle Shout, Pummel and Shield Bash against casts, Enrage, Bloodthrill, Bloodrage, Sweeping
    Strikes, Death Wish
  - Paladin: seal, aura and blessing missing, Righteous Fury, Judgement, Hammer of Wrath,
    Exorcism, Holy Shock, Consecration, Infusion of Light, Unsealed Wrath, Hammer of Justice
    against casts
  - Hunter: aspect missing, Hunter's Mark, Serpent Sting, Mongoose Bite, Counterattack, Aimed
    Shot, Multi-Shot, Rapid Fire, Bestial Wrath, Trueshot Aura, Rapid Killing, pet missing
  - Rogue: poison missing on the weapons, Slice and Dice, Riposte, Shank, Kick, Cold Blood,
    Adrenaline Rush, Blade Flurry, Rupture, Remorseless Attacks, Cutthroat
  - Priest: Fortitude, Inner Fire, Shadowform, Shadow Word: Pain, Vampiric Embrace, Mind Blast,
    Penance, Inner Focus, Silence, Focused Casting, Holy Purpose, Spirit Tap
  - Mage: armor and Arcane Intellect missing, Counterspell, Clearcasting, Fingers of Frost,
    Heating Up, Missile Barrage, Wit's End, Evocation at low mana, Ice Barrier, Arcane Power,
    Presence of Mind, Combustion
  - Warlock: armor, curse, Corruption and Immolate missing, Shadow Trance, Decimation, Life Tap
    at low mana, Conflagrate, Shadowburn, Death Coil, Soul Link, demon missing
  - Druid: Mark of the Wild, Thorns, Clearcasting, Eclipse, Nature's Grace, Nature's Swiftness,
    Innervate at low mana, Moonfire, Insect Swarm, Faerie Fire, Feral Charge against casts,
    Tiger's Fury
- The titles of these alerts come from the game, so they are right in every language
- Own graphics for these alerts in all three styles (WoW style, painted, simple), made with
  Codex. The picture browser shows the pictures of your own class first
- New kind of alert "pet missing" for hunters and warlocks: warns while no pet is there or it
  is dead
- Alerts can be limited to the talent trees of every class, not only the shaman's
- The cooldown bar of each class starts with the important cooldowns of that class
- New supplies: reagents of your class (runes and Arcane Powder, candles, Symbols of Kings,
  seeds and Wild Thornroot, Flash Powder and Blinding Powder) and the warlock's Healthstone
  in dungeons, raids and battlegrounds
- Blood Fury, Berserking and the buffs from others (Innervate, Power Infusion, Blessing of
  Protection, Blessing of Freedom) now work for every class
- Every button that cycles through choices now has a small arrow that opens all choices as a
  list: display, expected weapon enchant, counting radius, priority, kind, unit and type of an
  own alert, font outline, display of the totem bar
- Only the alerts of your own class are loaded; the settings of the others stay untouched
- A button at the top left of the options window picks the class whose alerts and supplies
  the window shows. That way every class can be set up from any character; the alerts of
  another class only appear on a character of that class, here you see their preview
- The picture browser also offers the pictures of the other classes, behind your own and the
  general ones
- Hovering a picture in the picture browser shows it large beside the thumbnail
- Own icon and banner for ClassAlerts
- Settings from ShamanAlerts can be taken over: with both addons switched on, the button "Import
  from ShamanAlerts" on the Profiles page (or `/cla import shamanalerts`) brings alerts, own
  alerts, totem bar, font, supplies, general settings and saved profiles across in one go.
  Without ShamanAlerts loaded, paste its export text (`/sha export`) and click "Import". Sounds
  and pictures from the ShamanAlerts folder then point to the same files of ClassAlerts, and
  on another class the shaman settings are stored for your shaman instead of being applied
- New shaman defaults, taken from the author's own setup: Lightning Shield and weapon enchant
  higher above the character, Fire Nova right below it, Maelstrom Weapon behind the shocks in
  the layer order, Earth Shock as an icon without a border, the totem bar a little lower,
  locked, and with Nature's Swiftness in its cooldown row in every language
- Supply warnings are silent by default and a sound, once switched on, plays once instead of
  again and again; weapon stones are only asked of Elemental and Enhancement shamans

## 0.2.2
- New condition "Own mana at least" for spell-ready and missing alerts on yourself: the alert only
  appears while your mana is at or above this share. It works together with "Own mana at most"
  and in combat, because the game evaluates the secret mana itself. Also by command:
  /cla set <alert> minmana <0-100>

## 0.2.1
- A right-click on an alert in the list on the left switches it on or off, without leaving the
  page you are on. The tooltip of each alert says so

## 0.2.0
- The core works for every class:
  - Own alerts belong to the class they were made on and are only listed and shown there.
    A checkbox "Only for <class>" on the Conditions tab lets one work for every class
  - Classes without totems get the bar as a pure cooldown bar, with its own spells per class
    (empty at first). Totem slots, totem settings and the side of the row are hidden there
  - Supplies for every class; water and mana potions only for classes with mana, ankh and
    totems only for shamans, weapon stones for shamans, warriors and paladins
  - New supplies: Soul Shards for warlocks (warns from 3) and ammunition for hunters (the
    equipped kind, warns from 200)
  - The shaman specializations no longer restrict alerts or supplies of other classes
- The built-in alerts are still shaman alerts and stay hidden on other classes

## 0.1.0
- ClassAlerts starts as a copy of ShamanAlerts 2.73.0, under its own name, settings
  (`ClassAlertsDB`) and commands (`/cla`, `/classalerts`), so both addons can be installed side
  by side
