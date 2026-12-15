![ClassAlerts](https://raw.githubusercontent.com/Koruyo/ClassAlerts/main/assets/banner.png)

## Keep your eyes on the fight

ClassAlerts shows large, glowing symbols next to your character at the moment something
needs your attention: a proc is up, a buff or debuff is missing, a spell is ready, a supply
runs low. You keep your eyes on the fight instead of on the action bars. It works for all nine
classes of WoW Forever and grows out of ShamanAlerts.

### New in 0.11.0

All 27 specializations have their own rotation priorities.
The preview follows your learned spells and enabled alerts. Custom priorities still apply.

### New in 0.10.0

- **Rotation** shows up to three current spell suggestions in combat with a hostile target.
  It starts off. Choose the number, size and position of icons, then test the layout outside
  combat. Gold marks the first choice. Other icons are alternatives available now.
- **New from spell** supports spellbook drops, readable auras and ten templates.
  In **Spell & aura**, duplicate your own alerts or add several IDs together.
  A duplicate starts disabled. Find alerts by spell name or ID and search pictures by name.
- **Cooldown icons** can be reordered in either direction. Right-click moves an icon
  forward and Shift + right-click moves it back. Undo remembers ten changes.
- **Raid shopping** can show only missing items. An empty shopping list leaves your
  existing Auctionator list intact.
- **Undo** on the profile page reverses the last save, deletion, load or import
  until you reload the UI. You can also use `/cla profile undo`. Restoring a setup
  replaces subsequent edits. Imported saved profiles stay in your library.

### Around 225 built-in alerts

Each alert belongs to its class and to the talent trees it matters for, so you only see what
fits your character.

- **Warrior**: Overpower, Revenge, Execute, Victory Rush, Bloodthirst, Mortal Strike, Shield
  Slam, Whirlwind, Battle Shout missing, Rend missing, Pummel and Shield Bash against casts,
  Enrage, Bloodthrill, and the cooldowns
- **Paladin**: seal, aura, blessing and Righteous Fury missing, Judgement, Hammer of Wrath,
  Exorcism, Holy Shock, Consecration, Holy Shield, Hammer of Justice against casts, Infusion
  of Light
- **Hunter**: aspect, Hunter's Mark, Serpent Sting and Trueshot Aura missing, pet missing,
  Mongoose Bite, Counterattack, Aimed Shot, Multi-Shot, Rapid Fire, Bestial Wrath
- **Rogue**: combo points that build up next to your character, poison missing, Slice and
  Dice and Rupture missing, Riposte, Kick against casts, Cold Blood, Adrenaline Rush, Blade
  Flurry, Remorseless Attacks
- **Priest**: Fortitude, Inner Fire, Shadowform, Shadow Word: Pain and Vampiric Embrace
  missing, Mind Blast, Penance, Inner Focus, Silence against casts, Spirit Tap
- **Shaman**: Maelstrom Weapon, Flame Shock and Frost Shock missing, shock ready, Interrupt,
  Stormstrike, Fire Nova, Lightning Shield and Water Shield missing, weapon enchants per
  hand, Purge, out of totem range, Riptide, Mana Tide Totem, Nature's Swiftness, and on
  request Lightning Mastery, Chain Lightning, Grounding Totem against casts, poison or
  disease on you, a missing totem per element
- **Mage**: armor and Arcane Intellect missing, Ice Barrier missing, Clearcasting, Hot
  Streak, Fingers of Frost by charge, Winter's Chill stack by stack, Missile Barrage, Counterspell against casts, Evocation, Arcane
  Power, Presence of Mind, Combustion
- **Warlock**: armor, curse, Corruption, Immolate and Siphon Life missing, pet missing, Soul
  Link missing, Shadow Trance, Decimation, Life Tap, Conflagrate, Shadowburn, Death Coil,
  a counter for Soul Shards and the time of the soulstone
- **Druid**: Mark of the Wild and Thorns missing, Moonfire, Insect Swarm and Faerie Fire
  missing, Clearcasting, Eclipse charge by charge, combo points in cat form, Nature's Grace, Nature's Swiftness, Innervate, Feral Charge
  against casts, Tiger's Fury, Swiftmend
- **New WoW Forever talents** such as Spearing Strike, Sniper Shot, Death Mark, Prayer of
  Mending, Arcane Wrath, Bane of Havoc or Wild Growth
- **Racial abilities**: Blood Fury, Berserking, War Stomp against casts, Will of the
  Forsaken, Stoneform, Escape Artist
- **Buffs from others**: Innervate, Power Infusion, Blessing of Protection and Blessing of
  Freedom received, each with a timer and a sound when it arrives

### Everything around the alerts

- **Supplies**: a big warning with its own picture and sound when something runs low that you should buy:
  water, food, healing and mana potions, bandages, ammunition, soul shards, healthstone,
  reagents, ankh, totems, weapon buffs (stones and oils), hearthstone, repair and bag space, plus up to six
  supplies of your own. Drinks, potions and food count what suits your level. Per supply:
  threshold, how often the sound comes, in or out of combat, in or out of instances,
  specialization. The
  built-in warnings start switched off: you switch on the ones you want.
- **Options window** in a flat, modern look that matches the EllesmereUI settings (accent
  colour and font are taken over when EllesmereUI is loaded; the classic look stays
  available). Scale it, collapse it to a small bar, choose its font, and let a guided tour
  walk you through every page.
- **Cooldown bar** with the cooldowns of your class and race, freely chosen, plus your
  trinkets, the best healing and mana potion in your bags with their number and the
  healthstone. Warlocks also get the soulstone and the Soul Shard count there. Shamans also
  get the totem bar with their active totems.
  The bar starts empty: pick what it shows, or let the Preset button fill in the suggestion
  of your class.
- **Every class from one character**: the class picker in the options window shows the alerts,
  supplies and cooldown bar of any class, so you can set them up without logging over.
- **1245 graphics** made for this addon: 377 painted ones, 525 in the style of WoW ability
  icons (two different pictures for every class spell), 267 plain ones and 76 pictures in parts that build up piece by piece with every
  stack or combo point (Maelstrom Weapon, Winter's Chill, Eclipse, Unsealed Wrath). Every alert has a painted, a WoW-style and a plain picture to choose from, and
  can use the pictures of other classes too. Hover a picture in the browser to see it large.
  Place every alert in the center, as an arc, on both sides or all around your character, and
  set size, color, glow, pulse, rotation and mirroring per alert.
- **Layers**: drag the alerts into the order in which they overlap, and choose whether they lie
  behind or in front of unit frames and bars.
- **47 sounds** computed for the addon, many of them made for one class (blade slash, holy
  choir, arrow shot, shadow whisper ...). Per alert, with your LibSharedMedia sounds if you
  have them.
- **Hotkeys**, optional: the key of the spell under the alert and on the cooldown icons.
- **Fade out**: after combat or without a target the graphics fade out instead of vanishing.
- **Conditions** per alert: in combat only, enough mana, own mana below a threshold, in range,
  target is casting, number of enemies nearby, target health, only against players or never
  against players, only with a target in attack range, only in certain talent trees of your
  class. Optionally an alert grows fainter step by step the farther away the target is.
- **Your own alerts** for any buff, debuff or spell: "is active", "is missing", "from X stacks"
  or "spell ready".
- **Profiles and sharing**: save your setup as a profile, or export it as a short text and send
  it to a friend. Importing never runs code.
- **Coming from ShamanAlerts?** Both addons can be installed side by side, and one button on
  the profile page takes over shaman alerts and the totem bar without changing other classes or supplies.
- **Minimap button**, **Addon Compartment** entry and an entry under **Options > AddOns**.
  Broker displays (LibDataBroker) such as Titan Panel or ChocolateBar show the addon as a launcher.
- **10 languages**: English, Deutsch, Français, Español, Italiano, Português, Русский, 한국어, 简体中文, 繁體中文

### Status

The shaman alerts have been played in the game for a long time. The alerts of the other eight
classes are built from the spell data of Classic and WoW Forever and are still young. If an
alert reacts to the wrong spell or misses a proc, please report it with your class and the
spell. Alerts for new WoW Forever talents whose exact effect is not known yet start switched
off.

### Languages

German and English were written by the author. The other languages were translated by machine, and spell names may differ from the game client in places. Corrections are welcome as an issue or pull request; each language is one file in `Locales/`.

### Commands

| Command | Action |
|---|---|
| `/cla` | Open / close the options |
| `/cla test <alert>` | Preview an alert for three seconds, with its sound |
| `/cla status` | Write the state of every alert into the chat |
| `/cla set <alert> <field> <value>` | Change a setting by command |
| `/cla new [title]` | Create your own alert |
| `/cla supplies` | Supply warnings: state, `test`, `move` |
| `/cla spec` | Show which talent tree the addon reads |
| `/cla strata <strata>` | Put all alerts behind or in front of the rest of the interface: background, low, medium, high |
| `/cla fade <seconds>` | Fade out after combat (0 = off) |
| `/cla profile` | Profiles and sharing |
| `/cla minimap` | Show / hide the minimap button |
| `/cla help` | All commands and fields |

### Using your own pictures

You can use any picture as an alert, your own or one that another addon brings along.

1. Save the picture as **TGA** (32 bit, with alpha channel) or **BLP**. Width and height must
   be powers of two, for example 256 x 256 or 512 x 512.
2. Put it into a folder of its own inside `Interface\AddOns`, for example
   `Interface\AddOns\MyPictures\bolt.tga`. Do not put it into the ClassAlerts folder: an update
   of the addon replaces that folder.
3. Restart the game completely. The game only notices new files when it starts; `/reload` is
   not enough.
4. Open `/cla`, pick the alert, go to the graphics tab and type the path into the field
   "Custom path", for example `Interface\AddOns\MyPictures\bolt.tga`. Press Enter.

Pictures that other addons offer through LibSharedMedia (backgrounds and status bars) are listed
in the picture browser under "Other addons" and are chosen with one click. Any other picture of
another addon works by its path: type the path of the file inside that addon's
folder, for example `Interface\AddOns\OtherAddon\Media\ring.tga`. Icons of the game work too,
for example `Interface\Icons\Spell_Nature_Lightning`.

Pictures added this way are not listed in the picture browser; they are chosen by their path.
The path is part of your profile and of an export, but the file itself is not: whoever imports
your export needs the same file in the same place.

### Using your own sounds

Save the sound as **OGG** or **MP3** in a folder of its own inside `Interface\AddOns`, for
example `Interface\AddOns\MySounds\ding.ogg` (not in the ClassAlerts folder: an update replaces
it), and restart the game completely. Then type the path into the field "Custom sound" on the
sound tab of an alert or on the supplies page and press Enter. The sound plays right away; if
you hear nothing, the game did not find the file. A file ID of the game works as well, and
sounds that other addons offer through LibSharedMedia are in the sound list.

### If something does not show

Type `/cla status` for the state of every alert. For a closer look, get into the situation
where it fails, type `/cla debug`, wait for the chat message that the diagnostics are done and
type `/reload`. The recording is then stored with your settings.

### Credits

The graphics were made for ClassAlerts with the image generation of ChatGPT (Codex). All sounds
were computed for ClassAlerts.

---

## Deutsch

- Im Reiter **Rotation** kannst du bis zu drei aktuelle Zaubervorschläge einschalten.
  Test und Kampf berücksichtigen Spezialisierung, gelernte Zauber und aktivierte Alarme.
  Gold markiert die erste Wahl. Größe und Position lassen sich außerhalb des Kampfes testen.
- Zieh einen Zauber aus dem Zauberbuch auf **+ Neuer Alarm** oder dupliziere einen
  eigenen Alarm unter **Zauber & Aura**. Die Kopie ist zunächst ausgeschaltet.
- **Rückgängig** unter **Profile & Austausch** macht bis zum Neuladen das letzte
  Speichern, Löschen, Laden oder Importieren rückgängig. Das geht auch mit `/cla profile undo`.

**Alarme rund um den Charakter für jede Klasse.** ClassAlerts zeigt große, leuchtende Symbole
neben deinem Charakter, sobald etwas deine Aufmerksamkeit braucht: Ein Proc ist da, ein Buff
oder Debuff fehlt, ein Zauber ist bereit, ein Vorrat geht zur Neige.

- `/cla` öffnet die Optionen, `/cla help` listet alle Befehle.
- Rund 225 eingebaute Alarme für Krieger, Paladin, Jäger, Schurke, Priester, Schamane, Magier,
  Hexenmeister und Druide, je nach Talentbaum; dazu Rassenfähigkeiten und Buffs von anderen
  (Anregen, Seele der Macht, Segen des Schutzes, Segen der Freiheit).
- Eigene Alarme für beliebige Buffs, Debuffs und Zauber.
- Abklingzeit-Leiste mit den Abklingzeiten deiner Klasse und deines Volks, dazu Schmuckstücke,
  Tränke und Gesundheitsstein, für Hexenmeister Seelenstein und Splitterzahl, für Schamanen
  auch die Totem-Leiste.
  Ab Werk ist die Leiste leer: Man wählt, was sie zeigt, oder lässt den Knopf „Voreinstellung“
  den Vorschlag der Klasse eintragen.
- Vorräte: eine große Warnung mit eigenem Klang, wenn Wasser, Essen, Tränke, Munition,
  Seelensplitter, Reagenzien, Ankh, Totems, Wetzsteine oder die Haltbarkeit knapp werden, dazu
  bis zu sechs eigene Vorräte. Die
  eingebauten Warnungen sind ab Werk aus: Man schaltet ein, was man haben will.
- Optionsfenster im flachen, modernen Aussehen, passend zu den EllesmereUI-Einstellungen
  (Akzentfarbe und Schrift werden übernommen, wenn EllesmereUI geladen ist; das klassische
  Aussehen bleibt wählbar). Skalierbar, einklappbar zu einer kleinen Leiste, mit wählbarer
  Schrift; eine geführte Tour erklärt jede Seite.
- Jede Klasse von einem Charakter aus einstellen: Oben links im Optionsfenster die Klasse
  wählen.
- Ebenen: die Reihenfolge der Alarme per Ziehen festlegen und wählen, ob sie hinter oder vor
  Einheitenfenstern liegen.
- 1245 eigene Grafiken: gemalt, im Stil der WoW-Symbole (je Klassenzauber zwei verschiedene Motive)
  und schlicht, dazu Bilder in Teilen, die
  sich Stapel für Stapel aufbauen (Waffe des Mahlstroms, Winterkälte, Finsternis, Combopunkte).
  47 eigene Klänge.
- Hexenmeister: Zähler für Seelensplitter und die Zeit des Seelensteins.
- Profile speichern und laden, Einstellungen als kurzen Text exportieren und importieren.
  Schamanen-Alarme und die Totem-Leiste lassen sich mit einem Knopf übernehmen. Andere Klassen und Vorräte bleiben unverändert.
- Eigene Bilder: TGA oder BLP in einen eigenen Ordner unter `Interface\AddOns` legen, das Spiel
  neu starten und den Pfad im Reiter „Grafik" bei „Eigener Pfad" eintragen.
- Optionen: **Esc → Optionen → AddOns → ClassAlerts** oder der Knopf an der Minimap.


---

Bugs & ideas: please open an issue on [GitHub](https://github.com/Koruyo/ClassAlerts/issues) or leave a comment on this page.
