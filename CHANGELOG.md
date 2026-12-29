# Changelog

## 0.18.5
- Advanced templates can now use native displays for player and target auras, missing buffs, dispels and stacks when combat hides aura data.
- Improved spell rank, cooldown, range, usability, item and totem checks. Visual health, mana and cooldown thresholds can work when the game hides raw values. Sound and chat still require readable values.
- Maelstrom spell selection now supports hidden stack counts. New Fire Nova templates work against single targets. Existing alerts and profiles keep their settings.

## 0.18.4
- The Maelstrom · colors template now uses the game's native stack display when combat hides stack counts. Sound and chat reactions still require readable counts.
- New copies show a single gold icon at three stacks, orange at four and green at five. Existing alerts keep their settings. To start at three, set the stack trigger to At least 3.

## 0.18.3
- Improved Maelstrom Weapon visibility in combat by handling opacity outside the game's aura container.
- If the stack graphic fails to initialize, the addon now tries to show the spell icon and stack count. It retries the graphic once outside combat.
- Use `/cla maelstrom` during combat to check the display mode, threshold and opacity without reading protected stack counts.

## 0.18.2
- Preview graphic presets before selecting them. The icon arc shows one spell icon per stack.
- Find multipart pictures under Graphics → Stacks. A 5× badge means five parts in one picture. Hover to watch it fill.
- Drag the bottom right corner of the turquoise frame to resize an individual picture or a group in both Normal and Advanced. The mouse wheel still works.

## 0.18.1
- Find soft arcs, one icon per stack and Copy look under Graphics. Use Effects for fill order, glow, counters and timers.
- Click Back to graphic to leave the stack icon preset. Previous graphic restores the earlier layout in the current session or draft. Default graphic restores the built-in artwork and layout.
- Grouped spell priority controls under Priority. In Advanced, Reactions now describes changes to color, size or sound. Updated search, tooltips and help in both editors.

## 0.18.0
- Larger text, clearer spacing and a wider alert list. Search now finds more settings, including class buff requests and blessing priorities.
- Added contextual help in both editors and a clickable stack preview in Overview. Compare the last two stacks without changing your alert.
- Editing another alert no longer interrupts active event timers or breaks fallback displays in combat. Advanced alerts with custom artwork follow updated normal trigger settings.
- Improved hotkey detection for spell ranks, macros and trinkets. Reduced repeated updates and improved duplicate totem warnings.

## 0.17.7
- The totem bar now marks your active totem in red with an exclamation point when it detects the same totem from another shaman in your party or raid subgroup. Grounding, Earthbind and Tremor are excluded.
- Other shamans' totem durations are estimated. The warning can persist if a totem is destroyed early. To turn it off, uncheck “Mark duplicates in red” in the totem bar settings.

## 0.17.6
- Reduced repeated range, resource and aura checks in combat. Advanced alerts now respond to matching casts on the next frame and group rapid aura updates.
- Fixed stale stack previews, cooldown checks and dimming after moving or resizing individual graphics. The buff bar retries unavailable spell names.
- Prevented false Stormstrike reset flashes after unreadable cooldowns. Improved recovery when the game temporarily blocks a display update.
- A failed Advanced display no longer stops other alerts. The editor distinguishes display errors from group priority. Existing alerts and profiles are preserved.

## 0.17.5
- Ready alerts now use the same learned spell rank for usability, range, cooldown and conversion to Advanced. A conflicting spell name no longer overrides a clear result for the spell ID.
- Default rotation priorities no longer hide Mongoose Bite, Strider Kick, Execute or Hammer of Wrath. Manual priorities still apply.
- Improved fire totem checks when only the spellbook reports a learned spell. Existing alerts and profiles are preserved.

## 0.17.4
- Added an optional Shield Block missing alert for Protection Warriors. It warns in combat whenever the buff is missing, even while Shield Block is on cooldown. It is off by default. To use it by itself, enable Shield Block missing and disable Shield Block ready.

## 0.17.3
- Revenge now checks the highest learned rank for usability, range and cooldown. Other attacks no longer dim the alert by default. Manual priority rules are preserved.
- Fire Nova now works on a single target by default. The separate boss toggle has been removed. The fire totem reminder can appear while Fire Nova is on cooldown.
- Dragonbreath Chili has its own buff bar slot and timer alongside Well Fed.
- Improved settings search and reduced repeated totem checks. Use `/cla nova` to check Fire Nova status.

## 0.17.2
- In the Fire Nova overview, enable the new single-boss option to show Fire Nova and its fire totem reminder even below your minimum enemy count. Other targets keep their usual limits. The option is off by default.

## 0.17.1
- Fix overlapping controls when opening Advanced for the first time. Edit stacks, effects and arc shapes directly in the Effects tab in both editors.

## 0.17.0
- Create alerts from a spell name, link or active aura on one page. Open existing alerts, undo a change in the stack preview and review artwork selections before applying them.
- Find alert and addon settings from a searchable overview. Group stack effects, counters and timers with the preview. Keep equipment and help separate from display settings.

## 0.16.0
- Compare spell artwork during setup. Add 96 soft arcs and 208 geometric designs while retaining existing artwork and profiles.
- Preview stack stages, customize the final stack, and create alerts from equipment and enchantment spells.
- Use native aura displays for eligible advanced player buffs and stacks when counts are unavailable in combat.

## 0.15.4
- Keep Maelstrom Weapon visible at half opacity in combat when the target is missing or out of range. Retry native stack display after login and support clients with aura slots but no aura groups.
- Choose a fill direction for stacked copies and multipart artwork. Direction follows the layout automatically. The last piece can glow or pulse. Existing alerts retain their original sequence and effects.

## 0.15.3
- Add One icon per stack under Position for Maelstrom Weapon. The fallback display now also reveals one icon per stack when stack counts are readable.

## 0.15.2
- Add a centered placement grid with optional snapping and live dimensions for each picture. Hold Shift to drag freely.
- Move and resize individual pictures or a complete alert directly on screen. Quick layouts, a temporary hide-editor mode and cycling through overlapping pictures are available in both editors.
- Combine Multiply, Cutout or Opaque blending with optional Glow, Shadow or Neon effects in both artwork editors. Existing alerts keep their appearance.

## 0.15.1
- Choose Auto, Normal or Additive blending for artwork in both editors, including pictures with a preset blend mode.
- Offer both Firewater items on the Juju Might slot for melee and track their shared buff timer.
- Introduce Advanced with a six-step interactive tour on the next options visit. Try stacks, colors and layered displays without changing any saved alerts. The full tour remains available under All pages.
- Simplify the editor by hiding irrelevant controls, labeling comparisons and moving custom image paths behind a button.
- Return to the same alert with Normal and keep pending advanced edits marked with an asterisk. Hide the redundant Back to alerts link inside the editor.
- Use the same seven color presets and custom picker in Normal and Advanced. Artwork keeps its original colors by default. Choose None to remove a tint.
- Update layer offsets while typing. Show trigger names for meters and correct ready-state percentages.

## 0.15.0
- Combine up to four display layers on one alert. Add a cooldown ring to an icon, place text over artwork or add a segmented bar.
- Customize colors, borders, icon shape and placement. Drag the preview handle to resize a bar or ring.
- Use the same artwork gallery and layout controls in both editors. Preview animations while editing and choose pulse, fade or bounce in Normal.
- Hide the options background image by default. Existing preferences are preserved.
- Match the original artwork, tint, mirrored positions and per-stack graphics when editing classic alerts in the advanced editor.
- Share one searchable list across Normal and Advanced views. Switch views without losing rules and restore the original after conversion.
- Add an Advanced view alongside Normal. Combine triggers, conditional styles, dynamic text, group layouts, item and cooldown checks, load filters and actions.
- Add a draggable preview, test sliders, live diagnostics, undo and redo, templates and single-alert sharing. Advanced alerts are stored separately and included in profiles.
- Preserve Fire Nova thresholds and fire totem positioning when exporting settings.

## 0.14.0
- Choose blessing priority and individual class buffs per specialization. Automatic chat requests for a newly received unwanted blessing are off by default, stored separately from profiles and limited to once per minute outside combat.
- Show missing class buffs on the buff bar when providers are present. Click a question mark outside combat to ask in group chat. Enhancement prefers Kings, Might, then Wisdom.
- Reset reused cooldown icons when the spell or item changes and refresh newly learned spells. Keep legacy totem bars counting down between events.
- Bring expired buffs back to the missing-only bar and keep choices open when auras change without moving buttons.
- Highlight remaining time below five minutes in gold and below one minute in red. Keep main-hand and off-hand enchant checks separate on older clients.
- Share the food check with the buff scan and skip repeated idle scans when the bar is disabled.
- Compare raid consumables by the cost of the missing quantity. Count equivalent elixirs and firewater together and reuse price lookups within each refresh.
- Show stock in a dedicated column, add a missing-item count and show the cost of each missing quantity on hover.
- Drop items or spells into the alert search, paste links, or combine names and IDs. Use Tab and Shift + Tab to browse results.
- Match German umlauts and their ae, oe and ue spellings. Reuse picture search terms while typing.
- Cancel layer drops below the last row of a short column.

## 0.13.0
- Keep long layer lists inside the window with pages. Double-click to edit, or Shift-click an arrow to move an alert to the front or back.
- Enter exact alert sizes (16–1000 px) and opacity (5–100%). Adjust size, opacity and coordinates with the wheel or hold Shift for steps of ten.
- Undo the last position change per alert, including dragging and centering. Hover over Undo to see the previous coordinates.
- Stop sound previews when switching pages or playing another sample. Use Stop on supported clients. Live warnings keep playing.
- Restart the three-second timer on repeated alert tests. Scan shared sounds only for the open sound or supplies page.
- Use the built-in modern dropdowns for sounds, layout and fonts even without the game menu API.
- Keep focused edits through refreshes and restore saved values with Escape. Clear unfinished input when switching alerts or supplies.
- Update color previews without refreshing all options. Ignore stale color and drag callbacks after changing settings.
- Stop resizing when the window closes during a drag.
- Jump to matching picture styles from an empty search without retyping the query.
- Ask before exporting over pasted text. Limit profile names to 32 characters and disable Save for blank names.
- Remember the selected alert per class and the last settings page during a session. Return directly to the alert or clear an empty search.
- Keep long alert descriptions clear of the tabs. Hover over the heading or Details for the full text and alert status.
- Fit dropdowns to their labels and open them upwards near the bottom of the screen. Disable import when the exchange field is blank.
- Keep checking enabled food and weapon buffs while the warning is hidden. Skip disabled supply checks and avoid overlapping sounds during tests.
- Share aura scans across alerts and update layers once at login and on full profile loads.
- Refresh only the picture grid when paging through artwork.
- Right-clicking an alert now updates the clicked alert even when another one is selected.
- Search alerts by item ID or several words. Scroll three rows at a time or hold Shift to scroll a page.
- See result counts in the picture browser. Search by filename and press Enter to use a single match.
- Skip idle cooldown animations and reuse the alert layer order between changes.
- Reject malformed text profiles before replacing existing alerts.
- Reduced the addon size with lossless PNG compression. All artwork retains its original resolution, colors and transparency.

## 0.12.2
- New installations start with the author's current layout. Stored settings stay as they are.
  - Maelstrom Weapon and Fire Nova no longer pulse; Fire Nova is a little smaller.
  - Maelstrom Weapon lies in front, right behind "Fire totem missing"; the alerts added later have their place in
    the order of layers.
  - "Fire totem missing" shows the plain fire totem. Chain Lightning starts with its second picture.
  - Lightning Mastery, Elemental Devastation and the earth, water and air totem alerts stand in the middle below the
    character; mana potion and rune high above it; Clearcasting at the place of Stormstrike.
  - The totem bar is a little smaller and sits slightly lower.
  - Lightning Shield and Clearcasting start switched on again. Water Shield starts for Enhancement and Restoration,
    Flametongue for Elemental, Fire Nova for Elemental and Enhancement and without a mana threshold. The Grounding
    Totem alert, still off, is set to combat only, when castable, with priority while the target casts.
- "Mana potion: drink now" and "Rune: use now" exist for every class with mana. They start switched on for shamans
  and druids, where the sim's lists take them, and switched off for the other classes.

## 0.12.1
- "Mana potion: drink now" and "Rune: use now" go away again when you pass them over for ten seconds. The time
  starts when your mana falls below the threshold; the alert returns when your mana has been above it in between
  or the potion or rune is ready again after use. Change or switch off the time under Conditions ("Show for at
  most"). Where the game keeps your mana secret, the alert stays up, because the moment cannot be told.
- A display time no longer runs out while a mana threshold keeps the picture invisible.

## 0.12.0
- Two new alerts for boss fights: "Mana potion: drink now" and "Rune: use now". For every class with mana. They show once your mana is low
  enough, as in the sim: the potion below 75 % mana, the rune below 70 %. Elemental shamans and Balance druids below 80 %. Only while a mana potion or a
  Demonic or Dark Rune is in your bags and not cooling down. Change the percentage under Conditions.
- With "Show key bindings" the alerts show the key of the potion or rune on your action bars.

## 0.11.3
- "Flame Shock: switch target" asks for the third enemy too. Back on a target that already carried Flame Shock the
  hint went silent, so it stopped after two targets; now it stays while another enemy nearby is without it.
- An alert no longer fades behind a picture that may not be visible at all.

## 0.11.2
- "Flame Shock: switch target" no longer looks transparent: Earth Shock and Frost Shock at the same place now give
  way entirely while the hint is up, instead of staying pale on top of it.

## 0.11.1
- The buff bar has a place for each weapon hand: the oil or stone the sim takes for your specialization. It shows
  whether one is on the weapon and for how long; a click applies it to that weapon. Can be switched off in the
  bar's settings.
- The rogue's poisons of the sim are on the raid shopping list.
- Raid consumables follow the sim's current presets again: Flask of Natural Aggression for warriors, rogues
  and cat druids, Flask of Natural Precision for tanks, Major Spellblasting Potion for Elemental.
- The Flasks of Natural Accuracy, Aggression and Swiftness can be ticked by casters and healers too: hit, crit and
  haste count for spells as well. The buff bar tells the four flasks apart.
- New to tick: Juju Flurry, Caustic Smog Potion, Potion of Elemental Purging, Potion of Beast Slaying, Restored
  Healing and Mana Potion. The combat potions count twice per try in the raid shopping.

## 0.11.0
- Select rotation priorities for all 27 specializations.
  Recheck learned spells when talents or the spellbook change. Keep custom priority rules.
- Test the rotation with enabled spells learned by your character, even outside combat.
  Show fewer icons when fewer spells qualify. Other classes use examples.

## 0.10.0
- Undo the last profile save, overwrite, deletion, load or import until reload.
  The options window asks before overwriting a profile. Failed operations keep
  the undo step. Reject empty, truncated or structurally damaged imports.
- Duplicate a custom alert from Spell & aura. Copies start disabled and can
  be positioned independently. Editing a title now survives UI refreshes.
- Refuse ambiguous reset and delete commands. An unknown alert key can no
  longer reset all settings.
- Restore all custom alerts in local profiles. Reject text imports with over
  40 custom alerts before changing settings. Keep multibyte names intact.
- Flag priority loops and overlapping cooldown rules in the editor. Hover for
  details and remove missing alerts individually from rotation lists.
- Count repeated priority entries once. Deleting an alert clears its links.
  New alerts skip IDs still referenced in older profiles. ShamanAlerts imports
  remap cooldown, pause and Auto Shot rules alongside priority and placement.
- Add an optional combat rotation preview with up to three ranked spell icons, hotkeys and adjustable size and position.
  Test the layout outside combat and save it in profiles or text exports.
- Group ranks of the same spell in the preview and check health and mana
  thresholds when the game exposes their results.
- Keep separate debuff refresh timers when switching between identifiable targets.
  Priority and cooldown previews now respect the chosen early refresh window.
- Release priority when a timed alert expires. Inverted cooldowns no longer affect
  interrupt priority or dim other alerts during their lead time.
- Check spell readiness once per spell per rotation update. Show all selected spells
  in rotation tooltips and let each list be cleared or restored to its preset.
- Create an alert from a spellbook drag, name, ID or readable aura. Ten templates cover
  cooldowns, readiness, stack thresholds, buffs and debuffs. Sound and combat-only mode are optional.
- Add short labels to pictures and icons. Search within the current picture style and jump
  back to the selected image.
- Paste several spell IDs together. Page through long ID lists and remove any individual ID.
  Switching alerts clears unfinished ID input.
- The cooldown picker supports long lists, spellbook drops, moving icons in either direction
  and ten levels of undo per class. Resetting the whole bar asks for confirmation.
- Search alerts by name or spell ID and filter by enabled or disabled. Enter opens the first
  match and Escape clears the filters. The sidebar now shows your scroll position.
- Use the mouse wheel over a picture to flip through pages and update the enlarged preview.
- The guided tour now covers the buff bar and raid shopping.
- Raid shopping follows class changes while open. Hide items you have enough of with
  “Only missing items”. Missing prices only count for items you still need.
- Keep the existing Auctionator list when there is nothing to buy or an item cannot be exported.

## 0.9.13
New: a window tells what is new
- The first time you open the options after an update that brings something new, a small window
  names it in a few sentences, with a button that opens it. This time: the raid shopping, the buff
  bar and the question about a mixed build
- It shows once per update. `/cla news`, or the button "What's new?" on the Help page, opens it
  again. Whoever opens the options for the very first time gets the guided tour instead

The buff bar and the raid shopping are easier to find:
- Both have an entry of their own in the menu on the left of the options, right under the totem
  bar. The page holds the settings of the bar, or the shopping window itself. `/cla buffs
  options` and `/cla shopping` still open them as windows of their own
- The buff bar names the specialization whose list it follows, in its settings and on its handle.
  With a mixed build the list can be another one than you expect: `/cla spec ask` sets it

Supplies, raid shopping:
- What goes on the weapon is on the list now, as the sim sets it for each specialization: Shadow
  Oil for an Enhancement shaman (it works beside Windfury Weapon), Wizard Oil for Elemental,
  Lesser Mana Oil for Restoration, stones for warriors and rogues, and so on. Whoever chose kinds
  for the weapon stock by hand gets those instead
- Items that need a profession, such as the Goblin Sapper Charge, are left out when the character
  does not have it. The bag warning no longer misses them either
- What you tick yourself in the item list under Supplies, Raid consumables, now counts for the
  shopping list and the buff bar even without "Only what I ticked". Rum can be ticked by every role
- The sliders for the raid night reach further: up to 20 bosses and up to 100 wipes

## 0.9.12
Supplies, the window "Raid shopping", now with quantities for a raid night:
- Three sliders at the bottom set the night: hours (4 from the start), bosses (10) and wipes (4).
  From these every row tells how many you need and how many you carry, such as 2/28, and the
  price column how many are still to buy times the price. The sum is what the whole night costs
- Buffs count by how long they last, plus one for each wipe, because death takes them; a flask
  survives death. What is used in the fight counts per try, bosses plus wipes: potions and runes
  two (their cooldowns are separate, so both work in one fight), bombs and dynamite three,
  everything else one
- The durations are those of Classic until the addon has seen a buff on you: from then on its real
  duration counts. The tooltip of a row says how its number comes about and whether the duration
  is still assumed
- "Send to Auctionator" passes the quantities along and leaves out what you carry enough of. The
  cheapest cover of elixirs now compares what the whole night costs, not one piece

Supplies, raid consumables:
- The window "Raid shopping" shows the specializations of your class as buttons under the title.
  A click shows what another specialization needs, for when you respec for a boss, and "Send to
  Auctionator" sends that list. Nothing else changes: alerts, the bag warning and the buff bar
  keep following what you play. `/cla shopping ele` opens the window on a specialization
- The Dark Rune now stands in for the Demonic Rune throughout: with a known price it is the row
  to buy, without one the Demonic Rune still names it and it goes to Auctionator all the same.
  Until now it only showed when Auctionator already knew its price
- The bag warning "Raid consumables missing" counts an equal item for the one on the list: Dark
  Runes for the Demonic Rune, a meal with the same buff for the one the sim takes
- New button "Back to the sim's list" next to the item list under Supplies, Raid consumables: it
  undoes every tick set or removed there

## 0.9.11
New: the buff bar (off from the start; `/cla buffs`, or the button "Buff bar" at the top of the
Supplies page):
- A row of icons, one for each kind of raid consumable the sim takes for your specialization:
  flask, food, the Blasted Lands group and one per group of elixirs, scrolls and Jujus. Red: the
  buff is missing. Green: it is on you, with the time left. Grey: missing and none in your bags.
  Each icon shows how many you carry
- A click takes what is missing. While the buff is on you only shift-click takes another one, so
  nothing is wasted by accident; in its last five minutes a plain click does again
- Under the mouse an icon unfolds what else fits its place: other elixirs of the same group you
  carry, and what suits your role. Another elixir of the same group on you fills the place, and
  so do other buffs that give at least as much
- Settings (right-click the blue handle, or `/cla buffs options`): always visible, only while
  something is missing, or only under the mouse; only what is missing; hide what you do not
  carry; hide in combat; row or column; icon size; lock. Drag the bar by its handle
- The bar follows the same list as the raid shopping, the ticks under Supplies included when
  "Only what I ticked" is set there. In combat the game keeps buffs secret and locks the buttons:
  the bar then shows the state from before and catches up after the fight

New: with a mixed build a window asks what you play
- When a second talent tree holds at least half the points of the strongest, the points do not
  tell for sure what you play. After a talent change, and once after logging in, a window then
  asks for the specialization. Alerts, supplies, the raid shopping and the buff bar follow it
- The answer is remembered for that build: switching back to it applies it without asking, a
  clear build goes by the talents again. `/cla spec ask` opens the window any time. What you set
  by hand on a clear build stays untouched

Supplies, the window "Raid shopping":
- The list no longer waits for you to tick anything: it takes by itself what the sim uses for
  your specialization, and the title names that specialization. Until now it took the ticks of
  the bag warning under Supplies, Raid consumables, and stayed empty for whoever had unticked
  those
- New checkbox "Only what I ticked" in the window for the old way: then the items ticked under
  Supplies count, extras included
- The button "Raid shopping" now stands at the top of the Supplies page, always visible, no
  longer only with the raid consumables chosen

Shaman, totem pictures:
- New pictures of a plain fire totem in the WoW style (two) and in the simple style, to choose
  for "Fire totem missing" in place of the Magma Totem
- All totem pictures are a little narrower: fire, earth, water and air in every style

## 0.9.10
Supplies, raid consumables:
- New window "Raid shopping" in place of the chat lines: the button under Supplies, Raid
  consumables, or `/cla shopping`, opens it. One row per item with its icon, its name, what you
  already carry and the price. On top what to buy at the auction house, below what to farm or
  fetch, each with what the auction house has in its place; at the bottom what the cheaper cover
  makes unnecessary and the sum for one of each
- The tooltip of a row shows the item as the game does, then why it stands there: its price, what
  it stands in for, or where to get it (Juju, R.O.I.D.S. and the like)
- The button "Send to Auctionator" creates the shopping list there. The window follows your bags
  and works without Auctionator too, then without prices
- `/cla shopping chat` still creates the list at once and tells everything in the chat

## 0.9.9
Supplies, the Auctionator shopping list for raid consumables:
- Elixirs, scrolls and Jujus are no longer listed one by one but chosen so that every stat they
  give is covered for the least gold. The rule is the one of the sim: of each stat only the
  strongest elixir counts, the 2 % crit only once, and of each group only one works. With Elixir
  of the Mongoose for the crit, Strength then only needs a plain Strength elixir and no Grizzly;
  if another crit elixir plus a plain Agility elixir costs less than the Mongoose, those two go on
  the list. The chat says what covers the same for less and which ticked items are no longer needed
- Bound items the sim takes stay: Juju Power and Juju Might give more than anything sold. Beside
  the hint where to get them the chat now names the best the auction house has in their place
  (25 instead of 30 Strength and so on), and puts it on the list. For Demonic Rune that is the
  Dark Rune, for Rumsey Rum and Gordok Green Grog the Black Label
- Flasks, food, the buffs from the Blasted Lands and items that do more than their numbers say
  (Gift of Arthas, Bogling Root) stay as ticked; of meals with the same buff still the cheapest
- The values and stacking groups of about a hundred consumables come from the database of the sim

## 0.9.8
Shaman, after the priority list of the sim for Elemental:
- "Chain Lightning ready" stays silent for 15 seconds after you used Lightning Mastery while you
  fight a single enemy: the sim does not cast Chain Lightning then, and since Lightning Mastery
  takes its cooldown away, the alert used to stand there the whole time. From two enemies within
  20 yards it shows as before. The addon goes by its own clock of your casts; with enemy
  nameplates switched off it assumes a single enemy
- The condition behind it is new on the Rotation tab of every "spell ready" alert: "Pause after"
  (a list of spells), "Pause for" (seconds) and "No pause from" (enemies)

Supplies, raid consumables:
- New: a shopping list for Auctionator. The button "Auctionator shopping list" next to the item
  list, or `/cla shopping`, creates the list "ClassAlerts Raid" in Auctionator with every consumable that
  counts for your character. Of equal ones (two meals with the same buff, two elixirs with the
  same effect) it takes the cheapest by Auctionator's last scan. The chat shows each price, what
  you already carry and the sum for one of each
- What the auction house does not sell stays off the list and gets a hint where to get it
  instead: Juju Power and Juju Might (E'ko in Winterspring), R.O.I.D.S. and the other four from
  the Blasted Lands with the parts each one takes, Demonic Rune, Rumsey Rum, Gordok Green Grog.
  Bogling Root, Winterfall Firewater and Dark Rune get their hint when no price is known

## 0.9.7
Hunter:
- Two new alerts for the max melee weave, as in the Wowhead rotation and the "clean weave" of the
  sim: "Max melee weave: walk in" shows after every Auto Shot until you stand in melee range,
  "Max melee weave: walk out" as soon as you used a melee spell since that shot (Raptor Strike,
  Mongoose Bite, Immolation Trap, Wing Clip or Strider Kick). The game does not tell the addon
  about the weapon swing itself, so the melee spells count instead. Both are off from the factory,
  for Survival; switch them on in place of the two plain weave alerts, which stay the steadier
  "chill" weave
- Two new conditions behind them, on the Rotation tab of every "spell ready" alert of the hunter:
  "Only with a shot since" and "Only used since the shot", each with a list of spells. What
  happened before the fight does not count

All classes, after comparing every rotation at Wowhead with the alerts (where the two differ, the
conditions follow the priority lists of the sim):
- Nine new alerts, all off from the factory, each with pictures in the three styles and a second
  one in the WoW style: "Slam ready" (Arms) and "Retaliation ready" (from two enemies) for the
  warrior, "Holy Wrath ready" (only against undead and demons) and "Judgement on the target
  missing" for the paladin, "Backstab ready" for the rogue, "Fireball ready" (Fire), "Arcane
  Explosion ready" and "Blizzard ready" (both from three enemies) for the mage, "Swipe ready" (bear
  form, from two enemies) for the druid

Shaman:
- "Flame Shock: switch target" and the limit of three targets now also work when the game does not
  tell the addon who an enemy is (no name behind target and nameplates, as in combat): the addon
  then counts your target changes instead. Each change counts as a new target, so after switching
  back to an enemy the hint waits for your next Flame Shock there. Enemy nameplates are still needed
- "Earth totem missing", "Water totem missing" and "Air totem missing" have pictures of their own
  in the WoW style (two each) and in the simple style; until now there was only the painted one.
  Stored settings that still show the old painted picture get the new one once

## 0.9.6
Shaman, after the priority lists of the sim:
- New alert "Flame Shock: switch target": while your target already carries your Flame Shock and
  another enemy within 20 yards does not, it asks you to switch and put Flame Shock there too. It
  goes by the addon's own clock of your casts and needs enemy nameplates. On from the factory for
  Elemental and Enhancement
- Flame Shock is kept on at most three enemies at a time, as in the lists of the sim: with three
  others carrying it, "Flame Shock missing" and the hint stay silent. New setting "On at most N
  targets" on "missing" alerts on the target, 0 means no limit
- The hint stands at the place of the shocks and goes first there: while it asks to switch, Earth
  Shock and Frost Shock stand back. Interrupting still comes before everything
- "Earth Shock ready" no longer shows for Elemental, who only uses Flame Shock
- "Elemental Mastery ready" and "Chain Lightning ready" are on from the factory for Elemental
- "Fire totem missing" only shows with an enemy within 10 yards (the reach of Fire Nova): whoever
  fights at range does not need the reminder. As Elemental an enemy within 20 yards is enough,
  the reach of Searing Totem, which the sim places against a single enemy. The radius can be
  changed or the condition switched off on the Conditions tab; the other totem alerts have the
  condition too, switched off
- As Elemental Fire Nova only shows from two enemies in range, as in the list of the sim. New
  condition for this on the shaman's spell-ready alerts: "As Elemental only from N enemies"
- Fire Nova no longer stands back behind Stormstrike and the shocks from two enemies in range: in
  the lists of the sim it moves to the front against a group. Against one enemy it stays last. New
  condition for this on spell-ready alerts: "No standing back from N enemies"
- Stored settings follow where they still stand on the old default

## 0.9.5
- The discolored healing potions of WoW Forever count as healing potions: Lesser, plain,
  Greater, Superior and Major Discolored Healing Potion, for the supply warning and for the
  healing potion on the cooldown bar. The major one needs level 60
- New: reversed display, for every "missing", "is active" and "spell ready" alert, built-in or
  your own (checkbox "Reversed display" on the Conditions tab, or /cla set <alert> invert on).
  A "missing" alert then shows while the aura is there, with the time it has left under the
  graphic: a rogue sees their Garrote on the target only while it is on it. An "is active"
  alert shows while the aura is missing. A "spell ready" alert shows while the spell is cooling
  down, with the time left of the cooldown
- Reversed, an alert only tells what is running: enough mana, energy or rage, combo points, the
  health of the target, the number of enemies, lead time, early refresh and the priority among
  the alerts do not apply, and no key is shown on the graphic
- "Time left below the graphic" on the Graphics tab switches the number off again

## 0.9.4
- New condition "Against a boss only from N enemies" on the Rotation tab: while the target is a
  boss, the alert only shows with at least that many enemies in range, the boss included
- Fire Nova uses it from the factory with three enemies: on a boss alone it stays away and the
  mana goes to the shocks and Stormstrike. Stored settings get it only where the mana minimum
  still stands at the factory's 50 %

## 0.9.3
- New condition "No mana minimum from N enemies" next to "Own mana at least": from that many
  enemies in range the mana minimum no longer applies, because against a group the spell is
  worth its mana sooner. The slider shows once a mana minimum is set; 0 switches it off
- Fire Nova uses it from the factory: against one or two enemies it shows from 50 % mana,
  against three or more whenever the mana is enough for it. From three enemies it deals as much
  damage per mana as the shocks. Stored settings get the exemption only where the mana minimum
  still stood at 50 % or was off; a minimum you set yourself stays as it is

## 0.9.2
- The weapon buff supply now counts shadow oil without ticking it: shadow oil goes on every
  weapon, so whoever carries more of it than of the stones or oil that suit the weapon is
  taken to use it. Before, an axe with shadow oil in the bags still asked for sharpening stones
- "Weapon stone supply" is now called "Weapon buff supply". With nothing suitable in the bags
  its warning says "Buy weapon buffs!"; with some left it names the kind that runs low
- The "Weapon buff" warning always says "Apply a weapon buff!". Its picture still shows what
  suits the weapon or the kind you picked

## 0.9.1
- "Water Shield missing" (the blue orbs above your character) only appears when you have taken
  the Water Shield talent, and then instead of Lightning Shield. Before, the addon also took a
  Water Shield it only found by name for learned, so Enhancement shamans without the talent saw
  the orbs all the time. To switch the alert off completely: open the options and right-click
  "Water Shield missing" in the list on the left, or untick "Enabled" on its page

## 0.9.0
- New supply warning "Food buff": in raids it reminds you to eat while no buff from food is on
  you. Every buff food counts, nothing to choose: the shared
  "Well Fed" buffs of WoW Forever, the older ones and the holiday foods. Rum and Dragonbreath
  Chili do not count, they work beside food. In combat the game hides your buffs, so the
  warning waits until the fight is over. Off from the start
- Raid consumables: besides what the sim takes, the list offers many more consumables from the
  sim's database that suit the role of your specialization, for example Elixir of the Grizzly,
  Elixir of the Whale, the flasks of the Titans and of Chromatic Resistance, Spirit of Zanza,
  buff food, protection potions and explosives. They count only once ticked; the sim's own
  choices are marked "(Sim)" in the list and count from the start
- The supply "Weapon stone supply" can count chosen kinds: a button next to the threshold opens
  the list of sharpening stones, weightstones, wizard oil, mana oil and, new, shadow oil. With
  kinds ticked it counts those whatever weapon you carry and warns about the scarcest; without
  a choice it keeps counting what suits your weapon, class and specialization. Shadow oil has
  no picture of its own yet and shows the icon of the item
- The supply warning "Weapon stones" is now called "Weapon buff" and warns only in raids, no
  longer in dungeons and battlegrounds: while a weapon carries no stone or oil at all; which one
  does not matter. A shaman's weapon enchant still
  does not count. With kinds chosen for the weapon stone supply, the text names the first

## 0.8.11
- "Fire totem missing" is now an alert of its own that works together with Fire Nova. In a new
  installation it is switched on and stands at the place of Fire Nova: without a fire totem it
  shows a Magma Totem, with one standing Fire Nova takes over. It does not depend on the
  conditions of Fire Nova (mana threshold, enemy count, cooldown) and is not faded behind
  Stormstrike and the shocks, because the sim places the totems before everything else
- The alert only shows for a character who has placed a fire totem before, and with "Show only
  with enough mana" only while your mana is enough for the Magma Totem (or the Searing Totem)
- New picture: the Magma Totem, in three styles and a second WoW-style variant. The totem hint of the Fire Nova alert shows it too
- In a new installation the Fire Nova alert only shows while you have at least 50 % mana. Per
  point of mana Fire Nova is the most expensive spell of the list; when mana runs short it takes
  it from the shocks and Stormstrike. Runs in the sim (wowsims Forever, 9 December 2026): with
  the threshold Fire Nova never loses more than 2 % against the better of "always" and "never"
- Settings you already have stay as they are: the totem hint inside the Fire Nova alert, "Fire
  totem missing" at its own place and switched as you left it, Fire Nova at any mana. To switch
  over, untick "Without a fire totem show a totem instead" in the Fire Nova alert and press
  "Reset" in "Fire totem missing". The mana slider is "Own mana at least" on the Conditions tab

## 0.8.10
- Fire Nova and its fire totem hint only show with enough mana. "Only with enough mana" now
  also asks whether your mana is enough for the totem the hint wants you to place: the highest
  Magma Totem you have learned, otherwise the Searing Totem
- The fire totem hint only shows for a character who has placed a fire totem before. A shaman
  who never uses fire totems no longer sees a totem picture in every fight
- With these two limits Fire Nova is offered on a single enemy again in a new installation, as
  the sim list casts it. Settings you already have keep their enemy count

## 0.8.9
- Fixed: a fire totem picture stood on screen in every fight and ignored what you set. It was
  the fire totem hint of the Fire Nova alert, not an alert of its own, so switching off or
  moving another alert changed nothing. 0.8.6 had switched off the enemy count of Fire Nova to
  follow the sim list, which casts it on a single target too; with that, the hint showed
  whenever no fire totem stood. Fire Nova asks for several enemies again (four by default), and
  whoever had the count switched off by that version gets it back with the number they had

## 0.8.8
- Filler spells: fifteen new alerts for the basic spell a list falls back on when nothing else is
  ready. They stand at the end of the order, so they step back while a spell in front of them
  is ready and show in full when none is. Off by default.
  Shaman: Lightning Bolt (Elemental). Rogue: Mutilate and Sinister Strike below five combo
  points. Priest: Mind Flay (Shadow). Mage: Arcane Blast (Arcane), Scorch (Fire), Frostbolt
  (Frost), Frostfire Bolt. Warlock: Incinerate (Destruction), Shadow Bolt, Searing Pain
  (Demonology). Druid: Wrath (Balance), Shred with Shredding Attacks and Claw without it in Cat
  Form, Maul in Bear Form. With graphics in all three styles and a second picture in WoW style

## 0.8.7
- Two more conditions on the "Rotation" tab, found by counting every kind of condition the sim
  lists use: "Only if one of these is learned" and "Only if none of these is learned" (spells
  or talents, by name or spell ID), and "Only against these kinds of enemy". Used by default as
  in the lists: Heroic Strike not with Improved Slam, Slice and Dice not with Death Mark, Rupture
  only with Blood Splatter or Hemorrhage
- A script now checks every cast line of every sim list (549 lines) against the alerts and their
  defaults. It found two more: Berserker Rage only with Improved Berserker Rage, Stoneform at
  50 % health

## 0.8.6
All priority lists of the sim were checked line by line against the alerts. Where a list states a
condition the addon can check, the alert now has it as a default; settings you never changed
get the new value once.
- Warrior: Spearing Strike only in Battle Stance, Bloodrage only below 90 rage, Last Stand at
  40 % health, Rend not in the execute phase (below 20 %, bosses included). New, off by default:
  Cleave (two targets, 40 rage), Berserker Rage, Thunder Clap missing, Demoralizing Shout missing
- Paladin: Consecration and Exorcism from 10 % mana, Swift Judgement while Judgement is on
  cooldown
- Hunter: new, off by default: Explosive Trap (two targets), Volley (five targets), Immolation
  Trap, Wing Clip while no other melee spell is ready. "Melee weave: walk out" also waits for
  the Immolation Trap, as the sim does
- Rogue: Shank up to 80 energy, Adrenaline Rush up to 50 energy, Premeditation up to 3 combo
  points, Death Mark and Rupture from 4, Slice and Dice from 1, Cold Blood at 5, Ghostly Strike
  below 5, Preparation while Ghostly Strike, Premeditation and Cold Blood are on cooldown
- Priest: Inner Focus while Mind Blast is on cooldown; new, off by default: Dark Sacrifice at
  low mana
- Mage: new, off by default: Cone of Cold (Frost); Cold Snap while Cone of Cold is on cooldown
- Warlock: Bane of Havoc from two targets; new, off by default: Hellfire from three targets
- Druid: Barkskin at 60 % health, Shifting Power up to 53 energy; new, off by default: Hurricane
  from five targets (Balance), Demoralizing Roar missing in Bear Form
- The thirteen new alerts come with graphics in all three styles and a second picture in WoW
  style
- New tab "Rotation" next to "Conditions": everything that ties an alert to other spells. The
  order ("Steps back behind"), "Only while not ready" and "Only while ready" are chosen from a
  list of the class's alerts instead of typed as a command
- New conditions, so that every kind of condition the sim lists use can be set by hand:
  "Target has at most" (and both health thresholds of the target for "spell ready" alerts too),
  "Enemies at most" (1 = a single target), "In combat for at least", "Only while ready".
  Used by default: Divine Favor only while Holy Shock is ready, Presence of Mind only while
  Arcane Wrath is ready, Rapid Fire five seconds into the fight
- Shaman, as in the sim: Fire Nova also on a single target (it is the last spell of the list
  there; the enemy count is switched off once, also where you had set one), Mana Tide Totem for
  Elemental too and from 50 % mana

## 0.8.5
- Hunter: the melee weave follows the sim's "Melee Weave (Normal)" list now, and every rule of
  it is a condition you can see and change on the Conditions tab.
  "Melee weave: walk in" shows while the target is out of melee range, Aimed Shot and Arcane
  Shot are both on cooldown ("Only while none of these spells is ready") and an Auto Shot went
  off within the last second ("Only this long after an Auto Shot"). It no longer waits for
  Raptor Strike ("Also while the spell is on cooldown").
  New: "Melee weave: walk out" shows in melee range while Raptor Strike, Strider Kick and
  Mongoose Bite are all not ready. Both are off by default and preset to Survival, the only
  weave build of the sim
- For the sim's "max weave", which walks in after every Auto Shot: `/cla set hun_weave
  whilecooling none`, set the time after the Auto Shot to off and tick "Only after an Auto Shot"

## 0.8.4
- The rules of the hunter's "Melee weave: walk in" are ordinary conditions now and show on the
  Conditions tab: "Only out of range" (the target is too far away for the spell, the moment to
  walk in) and "Only after an Auto Shot" (an Auto Shot went off since you last used the spell).
  Both can be switched off or used on other "spell ready" alerts; "Only out of range" exists for
  every class
- The Conditions tab tells a rule that is built into an alert: the Lightning Shield alert stays
  silent while you have learned Water Shield

## 0.8.3
- Order: an alert already fades while the alert in front of it is in its lead time, the second
  before its spell is ready and its graphic already shows. Until now it only faded once that
  spell was really ready, so for a moment both stood at full strength side by side

## 0.8.2
- Order (Shaman): Flame Shock now stands in front of Stormstrike, Earth Shock and Fire Nova, as
  in the sim's list. Until now the order only knew the three "spell ready" alerts, so with Flame
  Shock or Maelstrom Weapon on screen nothing stepped back. Flame Shock takes precedence while
  it is missing and the shocks are ready; with a health threshold on its alert only on a boss,
  because in combat the addon cannot read the health of an ordinary enemy
- The fading is graded: for every alert in front of it, an alert becomes fainter by the set share
  once more, with 50 % that is 50, 25 and 12 %, never below 10 %. The default is 50 % now
  (30 % before); a value you set yourself stays
- An alert whose spell is still on cooldown no longer takes precedence over others

## 0.8.1
- Graphics for the twenty alerts that came with 0.8.0, each in all three styles and with a
  second, different picture in WoW style: Sunder Armor, Recklessness, Shield Block, Shield Wall,
  Heroic Strike, Holy Strike, Raptor Strike, Arcane Shot, the melee weave, Garrote, Hemorrhage,
  Shadow Word: Death, Arcane Blast, Fire Vulnerability, bane, Demonic Brand, Rip, Rake, Lacerate
  and Frenzied Regeneration. Until now they showed the spell icon; who never changed that gets
  the new picture once

## 0.8.0
The built-in alerts now follow the priority lists of the WoW Forever sim (wowsims.com/forever).
- Order: among the "spell ready" alerts of a rotation the next spell stands out. If a spell
  further up in the sim's list is ready, the ones behind it step back, for example Stormstrike
  before Earth Shock before Fire Nova, or Overpower, Whirlwind, Mortal Strike, Execute,
  Bloodthirst, Heroic Strike. Procs and stacks are drawn by the game and show on top as before.
  An order you never changed moves to the sim's once; one you set yourself stays
- An alert that steps back in the order is no longer hidden but shown faintly (30 %), so you
  already see which spell comes next. The slider "Opacity while it steps back" on the Conditions
  tab sets it for all alerts; 0 hides them completely as before
- Shaman: "Water Shield missing" now applies in every specialization as soon as you have learned
  Water Shield, and the Lightning Shield alert stays silent for a character who has learned it.
  With a mixed build the Water Shield alert no longer stays away
- New alerts: Warrior: Sunder Armor up to five stacks, Recklessness, Shield Block (Protection),
  Shield Wall at low health, Heroic Strike from 90 rage. Paladin: Holy Strike. Hunter: Raptor
  Strike, Arcane Shot. Rogue: Garrote and Hemorrhage missing. Priest: Shadow Word: Death. Mage:
  Arcane Blast stacks, Fire Vulnerability stacks from Scorch. Warlock: bane missing, Demonic
  Brand missing. Druid: Rip (at five combo points) and Rake missing in Cat Form, Lacerate stacks,
  Frenzied Regeneration at low health. They show the spell icon until they get their own graphics
- Supplies: new warning "Raid consumables missing!" (off by default, like every supply). In a
  raid group or raid it lists what the sim takes for your class and specialization and is not in
  your bags: flask, food, elixirs, juju, Dragonbreath Chili and the like, potions, runes,
  explosives. On the Supplies page a button opens the list; a click on an item decides whether it
  counts. Oils and weapon stones stay with the weapon stone supply
- Hunter: "Melee weave: walk in" (off by default). A hunter cannot shoot in melee range, so the
  weave means walking in for a Raptor Strike and out again. The alert shows while Raptor Strike
  is ready or about to be (two seconds of lead), the target is out of melee range, and an Auto
  Shot went off since your last Raptor Strike
- Warlock: a curse and a bane (Agony, Doom, Havoc) lie on a target at the same time, so "Curse
  missing" no longer counts Agony and Doom; they belong to the new bane alert
- Mage: the Heating Up alert counts the stacks and shows at three, when Pyroblast is instant.
  Before, it showed with the first stack
- Priest: Devouring Plague is an "is missing on the target" alert for Shadow instead of "ready"
- Paladin: Consecration shows on a single target too
- Thresholds as in the sim: Evocation from 10 % mana, Life Tap from 35 %, Innervate from 40 %
- Off by default from now on, because no priority list contains them: Lightning Shield and
  Clearcasting (Shaman), Victory Rush and Bloodthrill (Warrior), Counterattack and Rapid Killing
  (Hunter), Riposte, Remorseless Attacks and Cutthroat (Rogue), Spirit Tap (Priest), Clearcasting
  and Wit's End (Mage), Nature's Grace (Druid). Interrupts, buff reminders and the alerts of the
  healing specializations, for which the sim has no lists, stay as they were. Settings you
  already have keep their switches; "Reset" brings the new defaults

## 0.7.9
- New on the Conditions tab: "Your specialization". It shows which specialization the addon
  reads from your talents (the tree with the most points) and lets you set it yourself. With a
  mixed build an alert that is limited to one specialization could stay away without a visible
  reason, for example "Water Shield missing", which is preset to Restoration. The choice
  applies to all alerts and supplies and is the same as `/cla spec`
- The Conditions tab is tidier: conditions that belong together ("at least" and "at most",
  "from" and "up to") stand side by side, and class and specialization moved to the right column.
  For druids the right column had grown past the bottom of the tab

## 0.7.8
- Supplies: oil warnings for the caster classes. "Apply wizard oil!" or "Apply mana oil!" in
  dungeons, raids and battlegrounds while the main-hand weapon carries none, and the matching
  supply warning ("Buy wizard oil!", "Buy mana oil!"). Mages and warlocks use wizard oil,
  priests mana oil (wizard oil as Shadow), druids wizard oil as Balance and mana oil as
  Restoration; feral druids get no warning. Both are off by default, like every supply
- The weapon-stone warning no longer counts a weapon that takes nothing, such as the off hand
  of a shaman who uses oil

## 0.7.7
- New condition on the Conditions tab: "Own health at least", the counterpart of "Own health at
  most", for spell-ready and missing alerts. Both together give a range. By command:
  `/cla set <alert> minownhealth <percent>`
- "Only against players (PvP)" and "Not against players (PvP)" can now be set on every alert
  the addon switches itself, not just on missing alerts for the target
- The Conditions tab shows only what fits the class: the two mana conditions are gone for
  warriors and rogues, and "Show only with enough mana" is called "… rage" for warriors,
  "… energy" for rogues and "… mana, rage or energy" for druids
- Supplies: the weapon-stone warnings name what fits the equipped weapon and specialization
  everywhere (sharpening stone, weightstone, wizard oil or mana oil): in the list of the
  options window and in the test too, not just when a stone is really missing. Holy paladins
  are asked for mana oil instead of a stone

## 0.7.6
- New on the Conditions tab: "Show for at most". The graphic disappears after the set number
  of seconds, even while its reason still holds, and comes back the next time the alert
  triggers, for example when the cooldown has run out again. It exists for the alerts the
  addon switches itself (spell ready, weapon, pet, totem, counters); 0 leaves the graphic up
  as before. By command: `/cla set <alert> showfor <seconds>`

## 0.7.5
- New conditions for spell-ready and missing alerts, on the Conditions tab: "From combo
  points" and "Up to combo points" (rogue, druid), "From energy" and "Up to energy" (rogue,
  druid), "From rage" and "Up to rage" (warrior, druid). The alert only appears inside the
  range you set, for example Eviscerate from five combo points or a rage dump from 60 rage.
  By command: `/cla set <alert> mincombo|maxcombo|minenergy|maxenergy|minrage|maxrage <number>`
- Where the game keeps these numbers secret in combat, it switches the graphic itself. Then
  only one of several such conditions can work at a time: combo points before energy before
  rage
- More conditions on the Conditions tab: "Own health at most" (for emergency spells), "Stance or
  form" (warrior stances, bear, cat, moonkin, travel form, stealth), "Where" (in a group or
  raid, in a raid, in an instance, alone), "Only against bosses", and for warlocks "From soul
  shards" and "Up to soul shards". By command: `/cla set <alert> maxownhealth|form|where|needboss|minshards|maxshards <value>`
- Two finisher alerts that use it, switched off until you want them: Eviscerate (rogue) and
  Ferocious Bite (druid), both from five combo points, with pictures of their own in all
  three styles
- A second picture for every class spell: 155 new graphics in the WoW style, each a different
  motif for the same spell (an owl instead of the hawk's head for the hunter's aspect, a
  cobra instead of the wolf for Intimidation ...). In the picture browser the second one
  stands right behind the first, named like the spell with a 2

## 0.7.4
- The modern options window has a painted background: a dark plate with the addon's emblem
  engraved faintly, and a soft glow in the accent colour at the top. It can be switched off
  on the General page ("Background picture") for a plain dark window
- Modern look: every selection is now drawn as a dropdown, one box with the value on the left
  and an arrow on the right, and a click anywhere on it opens the list. This includes the
  lists for font, sound, layout and profile, which looked like plain buttons before. In the
  classic look a click still steps to the next value and the arrow opens the list
- Modern look: the tabs are plain text with a line under the open one, and the input fields
  use the same font size as the rest of the window
- Fixed: the test of the supply warnings showed nothing when the options window covered the
  top of the screen, which the larger window now often does. While testing or placing, the
  warning lies above the window. The test shows every switched-on warning, also while one
  of them is really due (before, only that one stayed). With no warning switched on, it
  shows the supply chosen in the list, with its sound
- Collapsing the window keeps the preview of the chosen alert on screen, so you can look at
  it and drag it even where the window was in the way

## 0.7.3
- Guided tour: walks you through the options window in 16 steps, frames what it is talking
  about and explains it in a box with Next and Back. It changes no setting. It introduces
  itself once when the window is opened for the first time; after that it starts from the
  page Help & diagnostics or with `/cla tour`
- New modern look for the options window, now the default: flat and dark with white text and
  one accent colour, in the style of the EllesmereUI settings. With EllesmereUI loaded the
  window takes over its accent colour and its font, so both windows match. The classic look
  with the window frames of the game can be chosen on the General page (applies after a
  reload)
- In the modern look the dropdowns are one box with an arrow, and the arrow opens a flat list
  under it; long lists scroll with the mouse wheel
- The font of the options window can be chosen on the General page: automatic (EllesmereUI's
  font when it is loaded, otherwise the game's), the game's font, or any font other addons
  have registered. It applies at once
- The options window can be scaled from 50 to 150 %: with the slider at its top right, the
  slider on the General page or by dragging the grip at its bottom right corner. A right
  click on the grip goes back to 100 %
- Collapse: the button at the top right hides the window behind a small bar with the addon's
  icon, so you can see the game; a click on the bar brings the window back
- Supply warnings: every built-in warning now starts switched off, at every level; switch on
  the ones you want on the supplies page. This replaces the rule of 0.7.2 (on from level
  60). Supplies of your own are on as before. Settings you already have stay as they are
- The cooldown bar starts empty. Pick what it shows by clicking the icons on its
  page, or click Preset to fill in the suggestion of your class. A bar you already have
  keeps its list

## 0.7.2
- Supply warnings are switched on by default only at level 60. Below that every built-in
  supply warning starts switched off, so a levelling character is not told to buy water or
  repair; switch on the ones you want on the supplies page. A warning you have switched on or
  off yourself stays that way at every level, and supplies of your own are not affected.
  This also applies to existing settings: a warning that still stood on its default now
  follows the level, so below 60 it goes quiet until you switch it on

## 0.7.1
- ShamanAlerts migration replaces only shaman alerts and the totem bar. It leaves other classes,
  classless alerts, shared settings and supplies unchanged. The slash command now asks first.

## 0.7.0
- Rows in the cooldown bar: set how many icons stand in one row; after that a new row begins,
  each row centred by itself. The spacing between icons and rows can be set as well, and items
  (trinkets, potions, stones) can start a row of their own behind the spells. All three are
  on the bar page next to the size settings. By default everything stays in one row as before
- Shaman: nine more alerts, all switched off until you want them. Lightning Mastery ready,
  Chain Lightning ready, Grounding Totem as soon as your target casts, Elemental Devastation
  active, "poison or disease on you" (the game picks what you can cure), and one alert per
  element that warns in combat while no fire, earth, water or air totem is standing. War Stomp
  against casts was already there for tauren of every class
- 34 more pictures in parts for the other classes: six each for Winter's Chill, Eclipse,
  Unsealed Wrath and the combo points of rogue and druid, four in two parts for Fingers of
  Frost. They are listed with the pictures of their class
- For a stack alert the picture browser only offers pictures in parts with exactly as many
  parts as the spell has stacks: five for Maelstrom Weapon, Winter's Chill and combo points,
  four for Eclipse, three for Unsealed Wrath, two for Fingers of Frost
- Supply warnings show a picture made for the addon instead of the item icon: water, food,
  potions, bandages, ankh, totems, hearthstone, repair, bags, weapon stones, ammunition,
  reagents, healthstone and Soul Shards, each in WoW style, painted and plain. The supplies page
  has a list for it: one of the three styles, the icon of the item as before, or no picture.
  The picture follows what is actually missing: mana oil, wizard oil, a sharpening stone or a
  weightstone for the weapon, arrows or bullets for the hunter
- Supplies of your own get a picture too: pick one from a list on the supplies page (the
  pictures of the built-in supplies and sixteen more such as poison, elixir, scroll, rune,
  candle, powder, key, bomb, pet food, gem), keep the icon of the first item, or type the
  path of an icon of the game or of your own file

## 0.6.1
- Your own sound files: the sound tab of every alert and the supplies page have a field for a
  custom sound. Type the path of an OGG or MP3 file (for example
  `Interface\AddOns\MySounds\ding.ogg`) or a file ID of the game and press Enter; the sound
  plays right away. Put the file into a folder of its own inside `Interface\AddOns` and
  restart the game once. Until now this only worked for alerts and only by command

## 0.6.0
- The cooldown bar of every class now also shows items: both trinkets (if they have a use
  effect), the strongest healing potion and mana potion in your bags with their number, the
  healthstone, and for warlocks the soulstone and the number of Soul Shards. Each shows its
  cooldown like a spell. An item only takes a place while it is there (worn or in the bags);
  the soulstone stays while its 30 minutes run
- The items are part of the preset of every class and are picked like spells on the bar page:
  click to add or remove, right-click to move forward. Bars set up before get them appended
  once; a bar you emptied stays empty
- Warlock: because shards and soulstone now stand in the bar, the shard counter next to the
  character starts switched off and the soulstone alert only reminds by default. Whoever
  already used 0.5.0 keeps their settings

## 0.5.0
- Stack alerts for other classes, built like Maelstrom Weapon: the graphic builds up with every
  stack and is complete at the set number. New: Winter's Chill of the mage (five stacks on the
  target, then Cone of Cold). Eclipse (four charges), Unsealed Wrath (three stacks) and Fingers
  of Frost (two charges, one side each) used to appear with the buff and now count as well. If
  you never changed their threshold and graphic, they move to the new ones once
- Combo points for rogues and druids in cat form: a picture in five parts builds up point by
  point next to your character. The number at which it is complete can be set, and a sound can
  play when it is reached
- Warlock: a counter for the Soul Shards in the bags, and a soulstone alert. It counts down the
  30 minutes from the moment you place a soulstone and then reminds you in a group to place a
  new one, with a sound if you like. The time and the reminder can be switched off separately
- Every new alert is an ordinary entry in the list: it can be switched off there, moved, resized
  and given another picture like any other
- Eight new pictures in parts: ice shards and ice crystal, moon ring and moon phases, hammer
  with wings and seals of light, daggers and claw slashes. They have as many parts as their
  spell has stacks. Twelve new class pictures for the counters and combo points in all three
  styles

## 0.4.2
- Graphics that lie on top of each other: the one further back becomes fainter for every
  graphic in front of it, so the front one stays readable. Front and back follow the order of
  the layers. The share is set on the General page (30 % by default, 0 switches it off). Only
  graphics the addon switches itself count as in front (spell ready, weapon, pet); whether the
  graphic of a buff or debuff is visible is decided by the game
- The spells of the cooldown bar are picked by clicking icons instead of typing names: the
  bright icons are in the bar, the pale ones are what the class offers on top. A click adds or
  removes a spell, a right click moves it forward. Other spells can still be added by name or
  ID, and a button brings the preset back. For shamans Elemental Mastery, Stoneclaw Totem and
  their racial ability are offered too
- The bar of a class without totems is now called cooldown bar everywhere: the hint above the
  bar while moving it and the chat messages after `/cla totem` said totem bar
- Options window: the pages that follow the chosen class (bar, supplies) come first, then the
  general ones. A new own alert opens on the tab where its spell is entered
- Options window: the open tab and the chosen picture group are highlighted instead of grayed
  out, the picture group buttons are as wide as their text, the style and direction buttons
  of the totem bar no longer squeeze their text, and the General page keeps the hotkey
  settings in a group of their own
- The entry under Options > AddOns describes the addon for every class
- German: "Klang" everywhere instead of a mix of "Sound" and "Klang"

## 0.4.1
- First version on CurseForge. Nothing changes in the game

## 0.4.0
- 46 more built-in alerts, so the important abilities of every class and tree are covered:
  - Warrior: Whirlwind, Rend, Spearing Strike, Reckless Swings, Last Stand, Concussion Blow
  - Paladin: Holy Shield, Repentance, Divine Favor, Oath of Light, Light's Vigil, Templar's
    Bulwark, Swift Judgement
  - Hunter: Sniper Shot, Strider Kick, Summon Hawk, Intimidation, Scatter Shot
  - Rogue: Death Mark, Ghostly Strike, Premeditation, Preparation
  - Priest: Prayer of Mending, Power Infusion, Desperate Prayer, Devouring Plague
  - Mage: Fire Blast, Blast Wave, Arcane Wrath, Cold Snap, Ice Block
  - Warlock: Siphon Life, Wrack, Bane of Havoc, Amplify Curse, Fel Domination
  - Druid: Moonkin Form, Swiftmend, Wild Growth, Primal Bite, Shifting Power, Barkskin
  Most of the cooldowns among them start switched off
- Racial abilities: War Stomp against casts, Will of the Forsaken, Stoneform and Escape Artist,
  next to Blood Fury and Berserking. A racial alert is only listed on a character whose race
  has the ability. The racial cooldowns are also part of the default cooldown bar
- 17 new sounds that fit the classes (blade slash, blade whirl, shield block, hammer strike,
  holy choir, arrow shot, hawk cry, beast growl, kick, dagger stab, poison bubbles, shadow
  whisper, arcane chime, fel burst, nature bloom, spell break, moon chime). Every class alert
  now has a fitting sound prepared; sounds stay off until you switch them on
- Own graphics in all three styles for the new alerts

## 0.3.1
- The class picker at the top left of the options window now also covers the cooldown bar: on
  the bar's page you set up the bar of the chosen class, its spells, size and position. While
  that page is open, the bar on screen is a preview of that class's bar with the icons of its
  spells; leaving the page brings your own bar back. From another class the shaman's totem
  bar can be set up the same way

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
