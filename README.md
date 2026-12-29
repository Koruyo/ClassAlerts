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

## Finding settings

Select an alert and open **Overview**. Search across the alert and addon settings or select **Addon and bars** for shared options. For Maelstrom Weapon, use **When to show** to set the threshold and **Stacks and effects** for the fill order, glow, count and timer. Choose **Graphics → One icon per stack** for an arc of icons. Click **Back to graphic** to leave that preset. **Previous graphic** restores the look from before your first selection in the current session or draft. **Default graphic** restores the built-in artwork and layout. **Undo** restores your last change in the **Effects** tab. In Advanced, open **Graphics → Effects** and apply your changes to the draft before saving. Adjust placement under **Position**.

## Choosing artwork

Open `/cla styles` to compare eight styles for each spell. Select an arc thumbnail to preview 16 shapes in six colors. Choose individual spells or apply a column to the filtered list. Use **Review selection** to see just the spells you selected. Click the X beside a spell to leave its artwork unchanged. Classic keeps the original simple artwork available.

## Advanced alerts

The quick tour opens once after the update. Try changing the example stack count, switching between a bar and an icon, or recoloring a picture. Examples leave your alerts untouched. Replay it under **Help & diagnostics** or select **All pages** for the full tour.

Choose **+ New alert**, enter a spell name, ID or link and choose when to display it. **Create alert** makes a normal alert. **Edit in Advanced** opens a draft with the same trigger. If the spell is already tracked, you can open the existing alert instead. Both appear in the same list. Click an alert to edit it or right-click to enable or disable it. An **A** marks advanced alerts (**E** in German). Search by name, spell ID, item ID or “advanced”.

Click **Advanced** on a regular alert to keep its original settings, including class filters, timers, sounds and placement. Additional AND filters restrict visibility. Edits that switch to independent evaluation require explicit confirmation. **Normal** shows fewer controls while keeping all rules in effect. **Original** restores the saved classic settings after confirmation.

Under **Display**, **Match normal** uses the original artwork, including mirrored sides and stack graphics. **Use original layout** also restores size and position. Conditional effects can still override the appearance.

Use the top-right **Normal** and **Advanced** buttons to switch editors. In Advanced, open **Graphics** to browse the same pictures and layouts as in Normal. **Apply** returns to the draft. **Cancel** discards the gallery edits.

In both editors, **None** keeps the original picture colors. Pick a swatch or click **+** for a custom color. The tint preserves shading, including on multicolored pictures. For artwork, **Auto** keeps the original blend setting, **Normal** preserves dark details, and **Additive** makes the picture glow against the game world. A star beside **Advanced** marks a pending draft for this alert.

For Maelstrom Weapon, choose **Graphics → One icon per stack**. Each stack adds a spell icon to the arc above your character, up to five. In Advanced, open **Graphics**, choose the preset, then apply and save.

For one icon that changes color, choose **Advanced → Maelstrom · colors**. New templates start at three stacks in gold, turn orange at four and green at five. Existing alerts keep their settings. For an older template, set the stack trigger to **At least 3**. The client can display the color stages when stack counts are hidden in combat. Sound and chat reactions still require readable counts.

New **Fire Nova** templates work against a single enemy. They require combat, a ready spell and an active fire totem. Existing templates retain their enemy and mana conditions.

In combat, supported templates use the game's aura display for buffs, debuffs and stacks, including missing buffs and effects you can dispel. Direct spell buttons can supply range, usability and cooldown information. When the game only allows a visual threshold, the alert stays silent. Unknown conditions such as an unavailable enemy count cannot trigger a notification.

For a single picture that builds up in stages, open **Graphics → Stacks**. A **5×** badge means five parts in one picture. Hover over the thumbnail to watch the parts appear. For separate spell icons, choose **One icon per stack** instead.

In **Stacks and effects → Fill order**, select Original, Left to right, Right to left, Outside in or Center out. Vertical layouts automatically use Top to bottom and Bottom to top. The numbers show when each piece appears. Use **Final stack** to make the last piece glow or pulse. For five copies, turn on **One more copy per stack**. For one picture made of five parts, place it once and let the parts fill. Original order and no highlight are the defaults.

Open **Position** and choose **Place with mouse** for an unobstructed view. Drag a picture to move it or scroll over it to resize. **Individual** changes one copy or layer, **Group** changes the whole alert, and **Next** brings overlapping pictures within reach. **Done** returns to the editor. In Advanced, apply picture changes and save the draft. Quick layouts replace custom copy offsets.

**Grid** uses 8, 16, 32 or 64 UI units per square. **Snap** aligns a picture center or the group anchor to the grid. Hold Shift to bypass snapping. **Dimensions** shows width × height and the center coordinates of each element, relative to the center of the screen. These guides are only visible during mouse placement.

Use the two menus under **Blend** to combine a blend mode with a picture effect. **Multiply** darkens the scene, **Cutout** makes edges sharp, and **Opaque** ignores transparency. Multiply and Opaque can reveal the rectangular image background. **Glow** follows the picture tint, **Shadow** adds a dark offset and **Neon** adds cyan and pink edges. Choose **No effect** to remove the extra layers without changing the blend mode.

Under **Display**, select **Icon** and enable **Cooldown ring**, or choose **Bar**. Adjust the colors, border, icon and text in the live preview. Drag its lower-right handle to resize. Use **+ Layer** to add up to three more displays, such as text below an icon. Each layer has its own X and Y offset from the main alert and shares its triggers. Save the alert to keep the draft.

1. Choose a template or start with a blank alert. The templates include low health, interrupts and a trinket. Shamans also have Maelstrom, Maelstrom spell selection and Fire Nova. A star indicates a template for the active specialization.
2. On **Triggers**, choose the type, unit, operator and threshold. Drop a spell or item onto its ID field. Positive and negative checks use 1 and 0. Cooldowns use seconds. Use `= 0` for an item that is ready and `> 0` for a running timer. For buffs use the actual aura ID. A missing aura has zero remaining time. To test only an existing aura nearing expiry, also require it to be present.
3. Add up to twelve triggers. AND binds more tightly than OR. **Value only** provides data to a reaction or display without affecting visibility. **Display source** chooses which trigger supplies the icon and text. Unreadable values stay unknown.
4. **Reactions** change color, size, spell icon, animation or sound. The last matching reaction wins. The display can be an icon, a bar, a ring, text or artwork. Text supports `{name}`, `{value}`, `{time}`, `{stacks}`, `{unit}`, `{id}` and `{percent}`.
5. Drag the preview on **Position**. Alerts of the same class and group share position, layout, gap and scale. Row and column close gaps automatically. **Highest priority** shows one alert. Ties use list order.
6. Use **Filters** to limit the alert by environment, exact zone, learned spell or equipped item. Set the specialization at the top of the editor. **Sound & chat** controls sound and local notifications. Group chat must be authorized explicitly for one saved alert. It is limited to once a minute outside combat. Saving another alert, reloading or loading a profile clears authorization.
7. Test with sliders before enabling and saving. Test values never run actions. The live line shows load restrictions, the first failed comparison, possible conflicts and average evaluation time for active rules when profiling is available. You can undo or redo up to 15 advanced edits per session. Loading a profile clears this history.
8. Use a full profile to preserve all native settings and class-specific triggers. **Share** exports one independent alert as `AL1:` text. Imports open as disabled drafts without chat or group membership. Full profiles include up to 80 advanced alerts. Older profiles without advanced settings leave existing advanced alerts alone.

Blizzard's Cooldown Manager entries are available when the client provides them. A CDM cooldown with `> 0` can display a native countdown ring even if only its active state and a duration object are available. Protected values cannot be used for arbitrary comparisons. A question mark means the value could not be read. The advanced editor uses German or English.

## Creating an alert from a spell

Open `/cla` and click **New from spell** at the bottom of an alert page. Enter a spell name
or ID, or drag a spell from the spellbook onto **+ New alert**. Outside combat, **Choose an active aura**
lets you pick a readable effect on yourself or your target. Pick a trigger and click **Create alert**.
The new alert belongs to the class you are editing. Sound and combat-only visibility are optional.

For example, choose **On cooldown** to show the icon and remaining time until a spell is ready.
Enable sound for a cue when it becomes ready. **At a stack count** lets you choose a threshold
from 1 to 10. For an effect with a different ID from the spell that applies it, pick the actual
effect from **Choose an active aura**. On **Spell**, you can paste multiple IDs separated by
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
