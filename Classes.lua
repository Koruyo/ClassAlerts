-- ClassAlerts: die eingebauten Alarme der Klassen außer dem Schamanen.
--
-- Jede Zeile unten beschreibt einen Alarm: Klasse, Schlüssel, Zauber-IDs, Namen
-- (Englisch, Deutsch) und was vom Üblichen abweicht. Die Titel entstehen aus dem
-- Namen, den das Spiel für die erste ID liefert, also in jeder Sprache richtig.
-- Die IDs sind die von Classic, dazu die eigenen von WoW Forever (Talente laut
-- talentsforever.com, Build 1.60.1; Procs laut SpellActivationOverlay). Was
-- fehlt, lernt das Addon außerhalb des Kampfes über den Namen dazu (learnSpellIDs).
--
-- Arten:
--   ready    Zauber ist bereit (mit "strict" nur, solange er auch wirkbar ist:
--            Überwältigen nach dem Ausweichen, Hinrichten unter 20 % usw.)
--   missing  Buff fehlt auf dem Charakter oder eigener Debuff fehlt auf dem Ziel
--   active   Buff ist aktiv (Procs)
--   weapon   Waffe ohne zeitlich begrenzte Verzauberung (Gifte)
--   pet      kein Begleiter da

local ADDON_NAME, ns = ...
local L = ns.L
local MEDIA = "Interface\\AddOns\\" .. ADDON_NAME .. "\\Media\\"

ns.CLASS_ORDER = { "WARRIOR", "PALADIN", "HUNTER", "ROGUE", "PRIEST", "SHAMAN", "MAGE", "WARLOCK", "DRUID" }

-- Die drei Talentbäume je Klasse, von links nach rechts.
ns.CLASS_SPECS = {
	SHAMAN = { "elemental", "enhancement", "restoration" },
	WARRIOR = { "arms", "fury", "protection" },
	PALADIN = { "holy", "protection", "retribution" },
	HUNTER = { "beastmastery", "marksmanship", "survival" },
	ROGUE = { "assassination", "combat", "subtlety" },
	PRIEST = { "discipline", "holy", "shadow" },
	MAGE = { "arcane", "fire", "frost" },
	WARLOCK = { "affliction", "demonology", "destruction" },
	DRUID = { "balance", "feral", "restoration" },
}
ns.ALL_SPEC_NAMES = {
	elemental = L["Elemental"], enhancement = L["Enhancement"], restoration = L["Restoration"],
	arms = L["Arms"], fury = L["Fury"], protection = L["Protection"],
	holy = L["Holy"], retribution = L["Retribution"],
	beastmastery = L["Beast Mastery"], marksmanship = L["Marksmanship"], survival = L["Survival"],
	assassination = L["Assassination"], combat = L["Combat"], subtlety = L["Subtlety"],
	discipline = L["Discipline"], shadow = L["Shadow"],
	arcane = L["Arcane"], fire = L["Fire"], frost = L["Frost"],
	affliction = L["Affliction"], demonology = L["Demonology"], destruction = L["Destruction"],
	balance = L["Balance"], feral = L["Feral Combat"],
}

-- Der Name eines Zaubers in der Sprache des Spiels, sonst der englische.
local function spellName(id, fallback)
	local lookup = C_Spell and C_Spell.GetSpellName
	if lookup and id then
		local ok, name = pcall(lookup, id)
		if ok and type(name) == "string" and name ~= "" and not (issecretvalue and issecretvalue(name)) then return name end
	end
	return fallback
end

-- Feste Plätze um den Charakter. Was oft zugleich zu sehen ist, steht an verschiedenen.
local SLOTS = {
	sides = { layout = "sides", distance = 115, y = 10 },
	inner = { layout = "sides", distance = 100, flip = true },
	left = { layout = "left", distance = 170 },
	right = { layout = "right", distance = 170 },
	below = { layout = "bottom", distance = 135 },
	low = { layout = "bottom", distance = 230 },
	lowLeft = { layout = "bottom", distance = 230, x = -120 },
	lowRight = { layout = "bottom", distance = 230, x = 120 },
	above = { layout = "top", distance = 195 },
	high = { layout = "top", distance = 280 },
	highLeft = { layout = "top", distance = 280, x = -120 },
	highRight = { layout = "top", distance = 280, x = 120 },
	higher = { layout = "top", distance = 350 },
}

local defs = {}
local GROUP_OF = {}

local function idSet(list)
	local set = {}
	for _, id in ipairs(list or {}) do set[id] = true end
	return set
end

-- Was jeder Alarm an Einstellungen mitbringt, unabhängig von der Art.
local function baseDefaults(o, slotKey)
	local slot = SLOTS[o.slot or slotKey]
	local d = {
		enabled = o.off ~= true,
		specs = o.specs or "",
		threshold = 1,
		size = o.size or 110, x = slot.x or 0, y = slot.y or 0, alpha = 1,
		layout = slot.layout, count = 1, distance = slot.distance, spread = 26, rotate = false, angle = 0, flip = slot.flip or false, perStack = false,
		display = "texture", iconZoom = 8, iconBorder = 1, iconBorderColor = { 0, 0, 0 }, iconSpell = "",
		texture = "art_spark", -- die Grafik der Klasse trägt ClassAlerts.lua ein, sobald es sie gibt
		color = { 1, 1, 1 },
		additive = true,
		pulse = o.pulse or false,
		sound = "off",
		soundFile = MEDIA .. (o.sound or "alert.ogg"),
		icon = false,
		combatOnly = o.combat or false,
		needUsable = o.usable or false,
		needAggro = false,
		reachDim = o.reach or false,
		minHealth = o.minHealth or 0,
		auraName = "",
		spellIDs = idSet(o.ids),
	}
	-- Bedingungen, die nur einzelne Alarme mitbringen: Wut, eigenes Leben, Combopunkte, Gestalt
	for _, field in ipairs({ "minRage", "maxRage", "maxEnergy", "minCombo", "maxCombo", "minMana", "maxOwnHealth", "form", "outOfRange", "afterShot", "shotWindow", "shotSince", "useSince", "whileCooling", "whileReady", "ignoreCooldown", "maxEnemies", "maxHealth", "combatDelay", "knownSpells", "unknownSpells", "creatureTypes" }) do
		if o[field] ~= nil then d[field] = o[field] end
	end
	return d
end

local function add(class, key, kind, o, defaults, title, group)
	local def = {
		key = key,
		class = class,
		kind = kind,
		unit = o.target and "target" or "player",
		learnNames = o.names or {},
		useSpellbook = o.book,
		requireKnown = o.known ~= false,
		strictUsable = o.strict,
		rankOrder = kind == "ready" and o.ids or nil,
		castIDs = o.cast,
		minLevel = o.minLevel,
		race = class == nil or nil, -- Volksfähigkeit: steht nur in der Liste, wenn der Charakter sie hat
		art = o.art or key, -- Dateiname der Grafik in Media/Wow, Media/Art und Media/Simple
		artName = o.artName,
		note = o.note,
		noteName = title.name,
		title = title.text,
		titlePattern = title.pattern, titleID = title.id, titleFallback = title.fallback,
		defaults = defaults,
	}
	defs[#defs + 1] = def
	GROUP_OF[key] = group
	return def
end

-- Titel aus einem Muster und dem Namen des Zaubers ("%s bereit")
local function patternTitle(pattern, o)
	-- Ein Wort statt eines Zaubers, wo der Alarm mehrere zusammenfasst ("Siegel fehlt")
	if o.word then return { text = pattern:format(o.word), name = o.word } end
	local name = spellName(o.ids and o.ids[1], o.names and o.names[1] or "?")
	return { text = pattern:format(name), name = name, pattern = pattern, id = o.ids and o.ids[1], fallback = o.names and o.names[1] or "?" }
end

-- Fester Titel für Alarme, die mehrere Zauber zusammenfassen ("Siegel fehlt")
local function fixedTitle(text)
	return { text = text, name = text }
end

-- Zauber bereit. "cd" sortiert ihn unter die Abklingzeiten.
local function ready(class, key, o)
	o.book = true
	local d = baseDefaults(o, o.cd and "low" or "below")
	if o.usable == nil then d.needUsable = true end
	d.needTarget = o.needTarget ~= false
	d.needRange = o.range or false
	d.needEnemies = o.enemies ~= nil
	d.minEnemies = o.enemies or 3
	d.enemyRange = 10
	d.needFireTotem = false
	d.needCasting = o.casting or false
	d.yieldTo = ""
	d.lead = 1
	d.leadRevision = 1
	d.maxMana = o.maxMana or 0
	d.minCombo = o.minCombo or 0
	if o.combat == nil then d.combatOnly = o.cd == true end
	local title = o.title and fixedTitle(o.title) or patternTitle(o.casting and L["Interrupt: %s"] or L["%s ready"], o)
	return add(class, key, "ready", o, d, title, o.group or (o.casting and "target") or (o.cd and "cooldowns") or "attacks")
end

-- Buff fehlt auf dem Charakter, oder mit "target" ein Debuff auf dem Ziel
-- ("mine": nur der eigene zählt).
local function missing(class, key, o)
	if o.book == nil then o.book = true end
	local d = baseDefaults(o, o.target and "sides" or "high")
	d.needReady = o.needReady or false
	d.lead = 1
	d.leadRevision = 1
	d.refresh = 0
	d.auraDuration = o.duration or 0
	if o.target then
		if o.usable == nil then d.needUsable = true end
		d.noPlayer = false
		d.needPlayer = false
		d.bossAlways = o.minHealth ~= nil
		if o.bossAlways ~= nil then d.bossAlways = o.bossAlways end
	end
	local title = o.title and fixedTitle(o.title) or patternTitle(L["%s missing"], o)
	local def = add(class, key, "missing", o, d, title, o.group or (o.target and "target") or "buffs")
	def.filter = o.target and (o.mine and "HARMFUL|PLAYER" or "HARMFUL") or (o.mine and "HELPFUL|PLAYER" or "HELPFUL")
	return def
end

-- Buff ist aktiv: Procs. Sie brauchen keinen bekannten Zauber.
local function active(class, key, o)
	o.known = o.known or false
	local d = baseDefaults(o, "low")
	d.timer = o.timer ~= false
	d.pulse = o.pulse ~= false
	local title = o.title and fixedTitle(o.title) or patternTitle(L["%s active"], o)
	local def = add(class, key, "active", o, d, title, o.group or "attacks")
	def.filter = "HELPFUL"
	return def
end

-- Stapel: Die Grafik baut sich mit einem Bild in Teilen Stapel für Stapel auf
-- und steht an der Schwelle ganz da ("parts" nennt das Bild). Das Spiel zeichnet
-- sie selbst, wie bei der Waffe des Mahlstroms; weitere Bedingungen gibt es dort
-- nicht. Mit "target" zählt der eigene Debuff auf dem Ziel.
local function stacks(class, key, o)
	o.known = o.known or false
	local d = baseDefaults(o, "inner")
	d.threshold = o.stacks
	d.perStack = o.perStack or false
	d.pulse = o.pulse ~= false
	d.stackRevision = 1
	local title = o.title and fixedTitle(o.title) or patternTitle("%s", o)
	local def = add(class, key, "stacks", o, d, title, o.group or (o.target and "target") or "attacks")
	def.filter = o.target and "HARMFUL|PLAYER" or "HELPFUL"
	def.parts = o.parts
	def.maxStacks = o.stacks -- nur Bilder mit so vielen Teilen stehen zur Wahl
	def.stackRevision = 1 -- bis 0.4 waren drei dieser Alarme gewöhnliche "ist aktiv"-Alarme
	return def
end

-- Combopunkte auf dem Ziel (Schurke, Katzengestalt): Die Grafik baut sich Punkt
-- für Punkt auf. Das Addon schaltet sie selbst, ohne Aura.
local function combo(class, key, o)
	o.known = false
	local d = baseDefaults(o, "below")
	d.threshold = 5
	local def = add(class, key, "combo", o, d, fixedTitle(L["Combo points"]), "attacks")
	def.parts = o.parts
	def.maxStacks = 5
	return def
end

-- Zähler mit einer Zahl unter der Grafik: die Seelensplitter in den Taschen
-- ("shards") oder die Restzeit des zuletzt gesetzten Seelensteins ("soulstone").
local function counter(class, key, source, o)
	local d = baseDefaults(o, "lowLeft")
	if source == "soulstone" then
		d.timer = false -- die laufende Zeit zeigen (ab Werk aus: Sie steht in der Abklingzeit-Leiste)
		d.remind = true -- nach Ablauf in einer Gruppe erinnern
	end
	local def = add(class, key, "count", o, d, fixedTitle(o.title), "buffs")
	def.counter = source
	def.useIDs, def.useNames = o.useIDs, o.useNames
	return def
end

-- Waffe ohne Gift
local function weapon(class, key, o)
	local d = baseDefaults(o, "high")
	d.pulse = true
	d.offhand = true
	d.mainImbue, d.offImbue = "", ""
	return add(class, key, "weapon", o, d, patternTitle(L["%s missing"], o), "buffs")
end

-- Kein Begleiter da
local function pet(class, key, o)
	local d = baseDefaults(o, "higher")
	d.pulse = true
	return add(class, key, "pet", o, d, patternTitle(L["%s missing"], o), "buffs")
end

-------------------------------------------------------------------------------
-- Krieger
-------------------------------------------------------------------------------

ready("WARRIOR", "war_overpower", { ids = { 7384, 7887, 11584, 11585 }, names = { "Overpower", "Überwältigen" }, strict = true, slot = "sides", size = 120, range = true, pulse = true, sound = "blade_slash.ogg" })
ready("WARRIOR", "war_revenge", { ids = { 6572, 6574, 7379, 11600, 11601, 25288 }, names = { "Revenge", "Rache" }, strict = true, slot = "left", range = true, pulse = true, sound = "shield_block.ogg" })
ready("WARRIOR", "war_execute", { ids = { 5308, 20658, 20660, 20661, 20662 }, names = { "Execute", "Hinrichten" }, strict = true, slot = "above", size = 120, range = true, pulse = true, sound = "blade_slash.ogg" })
ready("WARRIOR", "war_victoryrush", { ids = { 402927, 34428 }, names = { "Victory Rush", "Siegesrausch" }, off = true, strict = true, slot = "right", range = true, sound = "powerup.ogg" })
ready("WARRIOR", "war_bloodthirst", { ids = { 23881, 23892, 23893, 23894 }, names = { "Bloodthirst", "Blutdurst" }, range = true, sound = "blade_slash.ogg" })
ready("WARRIOR", "war_mortalstrike", { ids = { 12294, 21551, 21552, 21553 }, names = { "Mortal Strike", "Tödlicher Stoß" }, range = true, sound = "blade_slash.ogg" })
ready("WARRIOR", "war_shieldslam", { ids = { 23922, 23923, 23924, 23925 }, names = { "Shield Slam", "Schildschlag" }, strict = true, range = true, sound = "shield_block.ogg" })
missing("WARRIOR", "war_battleshout", { ids = { 6673, 5242, 6192, 11549, 11550, 11551, 25289 }, names = { "Battle Shout", "Schlachtruf" }, usable = true, sound = "war_horn.ogg" })
ready("WARRIOR", "war_pummel", { ids = { 6552, 6554 }, names = { "Pummel", "Zuschlagen" }, art = "war_interrupt", artName = L["Interrupt"], casting = true, strict = true, slot = "above", range = true, pulse = true, sound = "boot_kick.ogg" })
ready("WARRIOR", "war_shieldbash", { ids = { 72, 1671, 1672 }, names = { "Shield Bash", "Schildhieb" }, art = "war_interrupt", artName = L["Interrupt"], casting = true, strict = true, slot = "above", range = true, pulse = true, sound = "shield_block.ogg" })
active("WARRIOR", "war_enrage", { ids = { 12880, 14201, 14202, 14203, 14204 }, names = { "Enrage", "Wutanfall" }, slot = "lowLeft", off = true, sound = "beast_growl.ogg" })
active("WARRIOR", "war_bloodthrill", { ids = { 1289681 }, names = { "Bloodthrill" }, off = true, slot = "inner", size = 120, sound = "beast_growl.ogg" })
ready("WARRIOR", "war_bloodrage", { ids = { 2687 }, names = { "Bloodrage", "Blutrausch" }, maxRage = 89, cd = true, usable = false, needTarget = false, slot = "lowRight", off = true, sound = "beast_growl.ogg" })
ready("WARRIOR", "war_sweepingstrikes", { ids = { 12292 }, names = { "Sweeping Strikes", "Weitreichende Stöße" }, cd = true, slot = "lowLeft", enemies = 2, off = true, sound = "blade_whirl.ogg" })
ready("WARRIOR", "war_deathwish", { ids = { 12328 }, names = { "Death Wish", "Todeswunsch" }, cd = true, sound = "war_horn.ogg" })
ready("WARRIOR", "war_whirlwind", { ids = { 1680 }, names = { "Whirlwind", "Wirbelwind" }, strict = true, slot = "lowLeft", sound = "blade_whirl.ogg" })
missing("WARRIOR", "war_rend", { ids = { 772, 6546, 6547, 6548, 11572, 11573, 11574 }, names = { "Rend", "Verwunden" }, target = true, mine = true, slot = "right", minHealth = 20, bossAlways = false, duration = 21, sound = "blade_slash.ogg" })
ready("WARRIOR", "war_spearingstrike", { ids = { 1310222 }, names = { "Spearing Strike" }, form = "battle", range = true, off = true, slot = "left", sound = "blade_slash.ogg" })
ready("WARRIOR", "war_recklessswings", { ids = { 1329555 }, names = { "Reckless Swings" }, cd = true, off = true, slot = "lowRight", sound = "blade_whirl.ogg" })
ready("WARRIOR", "war_laststand", { ids = { 12975 }, names = { "Last Stand", "Letztes Gefecht" }, maxOwnHealth = 40, cd = true, usable = false, needTarget = false, off = true, slot = "higher", sound = "shield_block.ogg" })
ready("WARRIOR", "war_concussionblow", { ids = { 12809 }, names = { "Concussion Blow", "Erschütternder Schlag" }, cd = true, range = true, off = true, slot = "lowLeft", sound = "hammer_strike.ogg" })
-- 0.8: was die Prioritätslisten der Sim (wowsims Forever) sonst noch wirken
stacks("WARRIOR", "war_sunder", { ids = { 7386, 7405, 8380, 11596, 11597 }, names = { "Sunder Armor", "Rüstung zerreißen" }, target = true, stacks = 5, parts = "parts_chevrons", off = true, slot = "below", sound = "blade_slash.ogg" })
ready("WARRIOR", "war_recklessness", { ids = { 1719 }, names = { "Recklessness", "Tollkühnheit" }, cd = true, usable = false, off = true, slot = "lowRight", sound = "war_horn.ogg" })
ready("WARRIOR", "war_shieldblock", { ids = { 2565 }, names = { "Shield Block", "Schildblock" }, strict = true, needTarget = false, combat = true, specs = "protection", slot = "higher", sound = "shield_block.ogg" })
missing("WARRIOR", "war_shieldblock_missing", {
	ids = { 2565 }, names = { "Shield Block", "Schildblock" }, art = "war_shieldblock",
	off = true, combat = true, specs = "protection", slot = "higher", sound = "shield_block.ogg",
})
ready("WARRIOR", "war_shieldwall", { ids = { 871 }, names = { "Shield Wall", "Schildwall" }, cd = true, usable = false, needTarget = false, maxOwnHealth = 35, off = true, slot = "higher", sound = "shield_block.ogg" })
ready("WARRIOR", "war_heroicstrike", { ids = { 78, 284, 285, 1608, 11564, 11565, 11566, 11567, 25286 }, names = { "Heroic Strike", "Heldenhafter Stoß" }, unknownSpells = "12862", minRage = 90, range = true, slot = "lowRight", sound = "blade_slash.ogg" })
-- 0.8.6: der Rest der Listen
ready("WARRIOR", "war_cleave", { ids = { 845, 7369, 11608, 11609, 20569 }, names = { "Cleave", "Spalten" }, enemies = 2, minRage = 40, range = true, off = true, slot = "lowLeft", sound = "blade_whirl.ogg" })
ready("WARRIOR", "war_berserkerrage", { ids = { 18499 }, names = { "Berserker Rage", "Berserkerwut" }, knownSpells = "20500", cd = true, usable = false, needTarget = false, off = true, slot = "lowRight", sound = "beast_growl.ogg" })
missing("WARRIOR", "war_thunderclap", { ids = { 6343, 8198, 8204, 8205, 11580, 11581 }, names = { "Thunder Clap", "Donnerknall" }, target = true, off = true, slot = "left", duration = 30, sound = "thunder.ogg" })
missing("WARRIOR", "war_demoshout", { ids = { 1160, 6190, 11554, 11555, 11556 }, names = { "Demoralizing Shout", "Demoralisierender Ruf" }, target = true, off = true, slot = "right", duration = 30, sound = "war_horn.ogg" })
-- 0.9.7: aus dem Abgleich mit den Rotationen bei Wowhead; Bedingungen nach den Listen der Sim, wo sie den Zauber führt
ready("WARRIOR", "war_slam", { ids = { 1464, 8820, 11604, 11605 }, names = { "Slam", "Zerschmettern" }, range = true, off = true, specs = "arms", slot = "right", sound = "blade_slash.ogg" })
ready("WARRIOR", "war_retaliation", { ids = { 20230 }, names = { "Retaliation", "Gegenschlag" }, enemies = 2, cd = true, usable = false, needTarget = false, off = true, slot = "lowLeft", sound = "blade_whirl.ogg" })

-------------------------------------------------------------------------------
-- Paladin
-------------------------------------------------------------------------------

missing("PALADIN", "pal_seal", { word = L["Seal"], combat = true, slot = "high", sound = "holy_choir.ogg",
	ids = { 20154, 21084, 20287, 20288, 20289, 20290, 20291, 20292, 20293, 21082, 20162, 20305, 20306, 20307, 20308, 20375, 20915, 20918, 20919, 20920, 20166, 20356, 20357, 20165, 20347, 20348, 20349, 20164, 407798 },
	names = { "Seal of Righteousness", "Siegel der Rechtschaffenheit", "Seal of the Crusader", "Siegel des Kreuzfahrers", "Seal of Command", "Siegel des Befehls", "Seal of Wisdom", "Siegel der Weisheit", "Seal of Light", "Siegel des Lichts", "Seal of Justice", "Siegel der Gerechtigkeit", "Seal of Martyrdom" } })
missing("PALADIN", "pal_aura", { word = L["Aura"], mine = true, slot = "highLeft", sound = "holy_choir.ogg",
	ids = { 465, 10290, 643, 10291, 1032, 10292, 10293, 7294, 10298, 10299, 10300, 10301, 19746, 20218, 19891, 19899, 19900, 19888, 19897, 19898, 19876, 19895, 19896 },
	names = { "Devotion Aura", "Aura der Hingabe", "Retribution Aura", "Aura der Vergeltung", "Concentration Aura", "Aura der Konzentration", "Sanctity Aura", "Aura der Heiligkeit", "Fire Resistance Aura", "Aura des Feuerwiderstands", "Frost Resistance Aura", "Aura des Frostwiderstands", "Shadow Resistance Aura", "Aura des Schattenwiderstands" } })
missing("PALADIN", "pal_blessing", { word = L["Blessing"], slot = "highRight", sound = "holy_choir.ogg",
	ids = { 19740, 19834, 19835, 19836, 19837, 19838, 25291, 19742, 19850, 19852, 19853, 19854, 25290, 20217, 1038, 20911, 20912, 20913, 20914, 19977, 19978, 19979, 25782, 25916, 25894, 25918, 25898, 25895, 25899, 25890 },
	names = { "Blessing of Might", "Segen der Macht", "Blessing of Wisdom", "Segen der Weisheit", "Blessing of Kings", "Segen der Könige", "Blessing of Salvation", "Segen der Rettung", "Blessing of Sanctuary", "Segen des Refugiums", "Blessing of Light", "Segen des Lichts",
		"Greater Blessing of Might", "Großer Segen der Macht", "Greater Blessing of Wisdom", "Großer Segen der Weisheit", "Greater Blessing of Kings", "Großer Segen der Könige", "Greater Blessing of Salvation", "Großer Segen der Rettung", "Greater Blessing of Sanctuary", "Großer Segen des Refugiums", "Greater Blessing of Light", "Großer Segen des Lichts" } })
missing("PALADIN", "pal_righteousfury", { ids = { 25780 }, names = { "Righteous Fury", "Zorn der Gerechtigkeit" }, slot = "higher", off = true, specs = "protection", sound = "fire_whoosh.ogg" })
ready("PALADIN", "pal_judgement", { ids = { 20271 }, names = { "Judgement", "Richturteil" }, strict = true, slot = "sides", size = 120, range = true, sound = "hammer_strike.ogg" })
ready("PALADIN", "pal_hammerofwrath", { ids = { 24275, 24274, 24239 }, names = { "Hammer of Wrath", "Hammer des Zorns" }, strict = true, slot = "above", size = 120, range = true, pulse = true, sound = "hammer_strike.ogg" })
ready("PALADIN", "pal_exorcism", { ids = { 879, 5614, 5615, 10312, 10313, 10314 }, names = { "Exorcism", "Exorzismus" }, minMana = 10, strict = true, slot = "left", range = true, sound = "holy_choir.ogg" })
ready("PALADIN", "pal_holyshock", { ids = { 1311606, 20473, 20929, 20930 }, names = { "Holy Shock", "Heiliger Schock" }, slot = "right", needTarget = false, combat = true, off = true, sound = "zap.ogg" })
ready("PALADIN", "pal_consecration", { ids = { 26573, 20116, 20922, 20923, 20924 }, names = { "Consecration", "Weihe" }, minMana = 10, combat = true, sound = "flame_ignite.ogg" })
active("PALADIN", "pal_infusion", { ids = { 53672, 437063 }, names = { "Infusion of Light", "Lichtenergie" }, slot = "inner", size = 120, sound = "holy_choir.ogg" })
stacks("PALADIN", "pal_unsealedwrath", { ids = { 1311703, 1311701, 1311704, 1311705, 1328198, 1328206 }, names = { "Unsealed Wrath" }, title = "Unsealed Wrath", stacks = 3, parts = "parts_lightwings", slot = "low", size = 130, sound = "power_surge.ogg" })
ready("PALADIN", "pal_hammerofjustice", { ids = { 853, 5588, 5589, 10308 }, names = { "Hammer of Justice", "Hammer der Gerechtigkeit" }, casting = true, slot = "above", range = true, pulse = true, sound = "hammer_strike.ogg" })
ready("PALADIN", "pal_holyshield", { ids = { 20925, 20927, 20928 }, names = { "Holy Shield", "Heiliger Schild" }, needTarget = false, combat = true, specs = "protection", slot = "higher", sound = "shield_block.ogg" })
ready("PALADIN", "pal_repentance", { ids = { 20066 }, names = { "Repentance", "Buße" }, cd = true, range = true, off = true, slot = "lowLeft", sound = "holy_choir.ogg" })
ready("PALADIN", "pal_divinefavor", { ids = { 20216 }, names = { "Divine Favor", "Göttliche Gunst" }, whileReady = "pal_holyshock", cd = true, usable = false, needTarget = false, off = true, slot = "lowRight", sound = "holy_choir.ogg" })
ready("PALADIN", "pal_oathoflight", { ids = { 1328548 }, names = { "Oath of Light" }, cd = true, usable = false, needTarget = false, off = true, slot = "lowLeft", sound = "holy_choir.ogg" })
ready("PALADIN", "pal_lightsvigil", { ids = { 1310911 }, names = { "Light's Vigil" }, cd = true, usable = false, needTarget = false, off = true, slot = "lowRight", sound = "holy_choir.ogg" })
ready("PALADIN", "pal_templarsbulwark", { ids = { 1311015 }, names = { "Templar's Bulwark" }, cd = true, usable = false, needTarget = false, off = true, slot = "higher", sound = "shield_block.ogg" })
ready("PALADIN", "pal_swiftjudgement", { ids = { 1310994 }, names = { "Swift Judgement" }, whileCooling = "pal_judgement", cd = true, range = true, off = true, slot = "low", sound = "hammer_strike.ogg" })
ready("PALADIN", "pal_holystrike", { ids = { 679, 678, 1866, 680, 2495, 5569, 10332, 10333 }, names = { "Holy Strike", "Heiliger Stoß" }, range = true, slot = "right", sound = "hammer_strike.ogg" })
-- 0.9.7: aus dem Abgleich mit den Rotationen bei Wowhead
-- Heiliger Zorn trifft nur Untote und Dämonen; die Art des Ziels nennt das Spiel in der Sprache des Clients.
ready("PALADIN", "pal_holywrath", { ids = { 2812, 10318 }, names = { "Holy Wrath", "Heiliger Zorn" }, combat = true, off = true, slot = "low", sound = "holy_choir.ogg",
	creatureTypes = "Undead,Demon,Untoter,Dämon,Mort-vivant,Démon,No-muerto,Demonio,Non Morto,Demone,Morto-vivo,Demônio,Нежить,Демон,언데드,악마,亡灵,恶魔,不死族,惡魔" })
-- Das eigene Richturteil auf dem Ziel ist ausgelaufen (Kreuzfahrer, Weisheit, Licht oder Gerechtigkeit).
missing("PALADIN", "pal_judged", { word = L["Judgement on the target"], target = true, mine = true, combat = true, off = true, slot = "left", minHealth = 30, sound = "hammer_strike.ogg",
	ids = { 21183, 20188, 20300, 20301, 20302, 20303, 20186, 20354, 20355, 20185, 20267, 20341, 20344, 20342, 20345, 20343, 20346, 20184 },
	names = { "Judgement of the Crusader", "Richturteil des Kreuzfahrers", "Judgement of Wisdom", "Richturteil der Weisheit", "Judgement of Light", "Richturteil des Lichts", "Judgement of Justice", "Richturteil der Gerechtigkeit" } })

-------------------------------------------------------------------------------
-- Jäger
-------------------------------------------------------------------------------

missing("HUNTER", "hun_aspect", { word = L["Aspect"], slot = "high", sound = "hawk_cry.ogg",
	ids = { 13165, 14318, 14319, 14320, 14321, 14322, 25296, 13163, 5118, 13159, 13161, 20043, 20190 },
	names = { "Aspect of the Hawk", "Aspekt des Falken", "Aspect of the Monkey", "Aspekt des Affen", "Aspect of the Cheetah", "Aspekt des Geparden", "Aspect of the Pack", "Aspekt des Rudels", "Aspect of the Beast", "Aspekt des Wildtiers", "Aspect of the Wild", "Aspekt der Wildnis", "Aspect of the Viper" } })
missing("HUNTER", "hun_huntersmark", { ids = { 1130, 14323, 14324, 14325 }, names = { "Hunter's Mark", "Mal des Jägers" }, target = true, slot = "above", minHealth = 30, combat = true, sound = "arrow_shot.ogg" })
missing("HUNTER", "hun_serpentsting", { ids = { 1978, 13549, 13550, 13551, 13552, 13553, 13554, 13555, 25295 }, names = { "Serpent Sting", "Schlangenbiss" }, target = true, mine = true, slot = "sides", size = 120, minHealth = 40, duration = 15, reach = true, sound = "poison_bubble.ogg" })
ready("HUNTER", "hun_mongoosebite", { ids = { 1495, 14269, 14270, 14271 }, names = { "Mongoose Bite", "Mungobiss" }, strict = true, slot = "left", range = true, pulse = true, sound = "beast_growl.ogg" })
ready("HUNTER", "hun_counterattack", { ids = { 19306, 20909, 20910 }, names = { "Counterattack", "Gegenangriff" }, off = true, strict = true, slot = "right", range = true, pulse = true, sound = "blade_slash.ogg" })
ready("HUNTER", "hun_aimedshot", { ids = { 19434, 20900, 20901, 20902, 20903, 20904 }, names = { "Aimed Shot", "Gezielter Schuss" }, range = true, sound = "arrow_shot.ogg" })
ready("HUNTER", "hun_multishot", { ids = { 2643, 14288, 14289, 14290, 25294 }, names = { "Multi-Shot", "Mehrfachschuss" }, slot = "lowLeft", range = true, off = true, sound = "arrow_shot.ogg" })
ready("HUNTER", "hun_rapidfire", { ids = { 3045 }, names = { "Rapid Fire", "Schnellfeuer" }, combatDelay = 5, cd = true, usable = false, sound = "arrow_shot.ogg" })
ready("HUNTER", "hun_bestialwrath", { ids = { 19574 }, names = { "Bestial Wrath", "Zorn des Wildtiers" }, cd = true, slot = "lowRight", sound = "beast_growl.ogg" })
missing("HUNTER", "hun_trueshot", { ids = { 1299346, 19506, 20905, 20906 }, names = { "Trueshot Aura", "Aura des Volltreffers" }, slot = "highRight", sound = "arrow_shot.ogg" })
active("HUNTER", "hun_rapidkilling", { ids = { 415407 }, names = { "Rapid Killing" }, off = true, slot = "inner", size = 120, sound = "power_surge.ogg" })
pet("HUNTER", "hun_pet", { word = L["Pet"], names = { "Call Pet", "Tier rufen" }, cast = { 883 }, sound = "beast_growl.ogg" })
ready("HUNTER", "hun_snipershot", { ids = { 1310687 }, names = { "Sniper Shot" }, range = true, off = true, slot = "lowLeft", sound = "arrow_shot.ogg" })
ready("HUNTER", "hun_striderkick", { ids = { 1317257 }, names = { "Strider Kick" }, strict = true, range = true, off = true, slot = "left", sound = "boot_kick.ogg" })
ready("HUNTER", "hun_summonhawk", { ids = { 1293241 }, names = { "Summon Hawk" }, cd = true, off = true, slot = "lowRight", sound = "hawk_cry.ogg" })
ready("HUNTER", "hun_intimidation", { ids = { 19577 }, names = { "Intimidation", "Einschüchterung" }, cd = true, off = true, slot = "lowLeft", sound = "beast_growl.ogg" })
ready("HUNTER", "hun_scattershot", { ids = { 19503 }, names = { "Scatter Shot", "Streuschuss" }, cd = true, range = true, off = true, slot = "lowRight", sound = "arrow_shot.ogg" })
ready("HUNTER", "hun_raptorstrike", { ids = { 2973, 14260, 14261, 14262, 14263, 14264, 14265, 14266 }, names = { "Raptor Strike", "Raptorstoß" }, range = true, slot = "left", sound = "beast_growl.ogg" })
-- Nahkampf-Weave: Im Nahkampf kann der Jäger nicht schießen, er läuft für die Nahkampfzauber rein und wieder raus.
-- Die beiden Alarme folgen dem "Melee Weave (Normal)" der Sim (normal_weave.apl.siml), Zeile für Zeile:
--   rein: Gezielter und Arkaner Schuss klingen ab ("whileCooling"), ein Automatischer Schuss ist gerade gefallen
--         ("shotWindow", eine Sekunde), und das Ziel steht außer Nahkampfreichweite ("outOfRange")
--   raus: im Nahkampf ("range") und keiner der Nahkampfzauber ist bereit (Raptorstoß, Strider Kick, Mungobiss)
-- Ob Raptorstoß selbst bereit ist, spielt dabei keine Rolle ("ignoreCooldown"); er liefert nur die Reichweite.
-- Alles sind gewöhnliche Bedingungen und stehen im Rotation-Reiter. Nur Überleben hat in der Sim einen Weave-Build.
local weave = ready("HUNTER", "hun_weave", { ids = { 2973, 14260, 14261, 14262, 14263, 14264, 14265, 14266 }, names = { "Raptor Strike", "Raptorstoß" }, title = L["Melee weave: walk in"], off = true, combat = true, outOfRange = true, shotWindow = 1, whileCooling = "hun_aimedshot,hun_arcaneshot", ignoreCooldown = true, specs = "survival", slot = "above", sound = "boot_kick.ogg" })
weave.defaults.weaveRevision = 1 -- 0.8.4 hing noch am Raptorstoß und am Schuss seit dem letzten Raptorstoß
ready("HUNTER", "hun_weaveout", { ids = { 2973, 14260, 14261, 14262, 14263, 14264, 14265, 14266 }, names = { "Raptor Strike", "Raptorstoß" }, title = L["Melee weave: walk out"], art = "hun_weave", artName = L["Melee weave"], off = true, combat = true, range = true, whileCooling = "hun_raptorstrike,hun_striderkick,hun_mongoosebite,hun_immolationtrap", ignoreCooldown = true, specs = "survival", slot = "above", sound = "boot_kick.ogg" })
-- 0.9.7: der Max-Weave (Wowhead "MAX Weaving", in der Sim clean_weave.apl.siml mit der Gruppe "Weave"): nach jedem
-- Automatischen Schuss rein, nach jedem Schlag wieder raus. Den Schlag der Waffe verrät das Spiel dem Addon
-- nicht; es zählt stattdessen die Nahkampfzauber, von denen im Nahkampf immer einer geht (Zurechtstutzen).
--   rein: außer Nahkampfreichweite, und seit dem letzten Nahkampfzauber fiel ein Automatischer Schuss ("shotSince")
--   raus: im Nahkampf, und seit dem letzten Automatischen Schuss ging ein Nahkampfzauber raus ("useSince")
-- Wer so spielt, schaltet diese beiden ein und die beiden darüber aus.
do
	local MELEE = "hun_raptorstrike,hun_striderkick,hun_mongoosebite,hun_immolationtrap,hun_wingclip"
	local RAPTOR = { 2973, 14260, 14261, 14262, 14263, 14264, 14265, 14266 }
	ready("HUNTER", "hun_weavemax", { ids = RAPTOR, names = { "Raptor Strike", "Raptorstoß" }, title = L["Max melee weave: walk in"], art = "hun_weave", artName = L["Melee weave"], off = true, combat = true, outOfRange = true, shotSince = MELEE, ignoreCooldown = true, specs = "survival", slot = "above", sound = "boot_kick.ogg" })
	ready("HUNTER", "hun_weavemaxout", { ids = RAPTOR, names = { "Raptor Strike", "Raptorstoß" }, title = L["Max melee weave: walk out"], art = "hun_weave", artName = L["Melee weave"], off = true, combat = true, range = true, useSince = MELEE, ignoreCooldown = true, specs = "survival", slot = "above", sound = "boot_kick.ogg" })
end
ready("HUNTER", "hun_arcaneshot", { ids = { 3044, 14281, 14282, 14283, 14284, 14285, 14286, 14287 }, names = { "Arcane Shot", "Arkaner Schuss" }, range = true, off = true, slot = "below", sound = "arrow_shot.ogg" })
ready("HUNTER", "hun_explosivetrap", { ids = { 13813, 14316, 14317, 14315 }, names = { "Explosive Trap", "Sprengfalle" }, enemies = 2, combat = true, off = true, slot = "lowLeft", sound = "fire_whoosh.ogg" })
ready("HUNTER", "hun_volley", { ids = { 1510, 14294, 14295, 1279715 }, names = { "Volley", "Salve" }, enemies = 5, combat = true, off = true, slot = "lowRight", sound = "arrow_shot.ogg" })
ready("HUNTER", "hun_immolationtrap", { ids = { 13795, 14302, 14303, 14304, 14305, 14301 }, names = { "Immolation Trap", "Feuerbrandfalle" }, enemies = 1, combat = true, off = true, slot = "lowLeft", sound = "fire_whoosh.ogg" })
ready("HUNTER", "hun_wingclip", { ids = { 2974, 14267, 14268 }, names = { "Wing Clip", "Zurechtstutzen" }, range = true, whileCooling = "hun_striderkick,hun_mongoosebite,hun_immolationtrap", off = true, slot = "right", sound = "blade_slash.ogg" })

-------------------------------------------------------------------------------
-- Schurke
-------------------------------------------------------------------------------

weapon("ROGUE", "rog_poison", { word = L["Poison"], known = false, minLevel = 20, sound = "poison_bubble.ogg" })
missing("ROGUE", "rog_sliceanddice", { ids = { 5171, 6774 }, names = { "Slice and Dice", "Zerhäckseln" }, unknownSpells = "1316709", minCombo = 1, usable = true, combat = true, slot = "above", sound = "blade_whirl.ogg" })
ready("ROGUE", "rog_riposte", { ids = { 14251 }, names = { "Riposte", "Riposte" }, off = true, strict = true, slot = "sides", size = 120, range = true, pulse = true, sound = "blade_slash.ogg" })
ready("ROGUE", "rog_shank", { ids = { 1329283 }, names = { "Shank" }, maxEnergy = 80, strict = true, slot = "left", range = true, pulse = true, sound = "dagger_stab.ogg" })
ready("ROGUE", "rog_eviscerate", { ids = { 2098, 6760, 6761, 6762, 8623, 8624, 11299, 11300, 31016 }, names = { "Eviscerate", "Ausweiden" }, minCombo = 5, off = true, slot = "sides", size = 120, range = true, pulse = true, sound = "blade_slash.ogg" })
ready("ROGUE", "rog_kick", { ids = { 1766, 1767, 1768, 1769 }, names = { "Kick", "Tritt" }, casting = true, slot = "above", size = 120, range = true, pulse = true, sound = "boot_kick.ogg" })
ready("ROGUE", "rog_coldblood", { ids = { 14177 }, names = { "Cold Blood", "Kaltblütigkeit" }, minCombo = 5, cd = true, usable = false, slot = "lowLeft", sound = "dagger_stab.ogg" })
ready("ROGUE", "rog_adrenalinerush", { ids = { 13750 }, names = { "Adrenaline Rush", "Adrenalinrausch" }, maxEnergy = 50, cd = true, usable = false, sound = "power_surge.ogg" })
ready("ROGUE", "rog_bladeflurry", { ids = { 13877 }, names = { "Blade Flurry", "Klingenwirbel" }, cd = true, slot = "lowRight", sound = "blade_whirl.ogg" })
missing("ROGUE", "rog_rupture", { ids = { 1943, 8639, 8640, 11273, 11274, 11275 }, names = { "Rupture", "Blutung" }, knownSpells = "1329256,16511", minCombo = 4, target = true, mine = true, slot = "right", off = true, minHealth = 40, sound = "dagger_stab.ogg" })
active("ROGUE", "rog_remorseless", { ids = { 14143, 14149 }, names = { "Remorseless Attacks", "Gnadenlose Angriffe" }, off = true, title = L["%s active"]:format(spellName(14143, "Remorseless")), slot = "inner", size = 120, sound = "shadow_whisper.ogg" })
active("ROGUE", "rog_cutthroat", { ids = { 462707 }, names = { "Cutthroat" }, off = true, slot = "low", sound = "dagger_stab.ogg" })
combo("ROGUE", "rog_combo", { parts = "parts_comboblades", size = 130, sound = "dagger_stab.ogg" })
ready("ROGUE", "rog_deathmark", { ids = { 1316709 }, names = { "Death Mark" }, minCombo = 4, cd = true, range = true, off = true, slot = "low", sound = "dagger_stab.ogg" })
ready("ROGUE", "rog_ghostlystrike", { ids = { 14278 }, names = { "Ghostly Strike", "Geisterhafter Stoß" }, maxCombo = 4, range = true, off = true, slot = "right", sound = "dagger_stab.ogg" })
ready("ROGUE", "rog_premeditation", { ids = { 14183 }, names = { "Premeditation", "Konzentration" }, maxCombo = 3, cd = true, strict = true, off = true, slot = "lowLeft", sound = "shadow_whisper.ogg" })
ready("ROGUE", "rog_preparation", { ids = { 14185 }, names = { "Preparation", "Vorbereitung" }, whileCooling = "rog_ghostlystrike,rog_premeditation,rog_coldblood", cd = true, usable = false, needTarget = false, off = true, slot = "lowRight", sound = "shadow_whisper.ogg" })
missing("ROGUE", "rog_garrote", { ids = { 703, 8631, 8632, 8633, 11289, 11290 }, names = { "Garrote", "Erdrosseln" }, target = true, mine = true, off = true, slot = "left", minHealth = 40, duration = 18, sound = "dagger_stab.ogg" })
missing("ROGUE", "rog_hemorrhage", { ids = { 16511, 17347, 17348 }, names = { "Hemorrhage", "Blutsturz" }, target = true, mine = true, off = true, slot = "right", minHealth = 40, sound = "dagger_stab.ogg" })
-- 0.8.8: Füllzauber der Listen. Sie stehen am Ende der Rangfolge: voll zu sehen, wenn kein Zauber davor bereit ist.
ready("ROGUE", "rog_mutilate", { ids = { 399956, 1241584 }, names = { "Mutilate", "Verstümmeln" }, maxCombo = 4, range = true, combat = true, off = true, slot = "below", sound = "dagger_stab.ogg" })
ready("ROGUE", "rog_sinisterstrike", { ids = { 1752, 1757, 1758, 1759, 1760, 8621, 11293, 11294 }, names = { "Sinister Strike", "Finsterer Stoß" }, maxCombo = 4, unknownSpells = "399956,16511", range = true, combat = true, off = true, slot = "below", sound = "dagger_stab.ogg" })
-- 0.9.7: der Füller des Kampf-Schurken mit Dolchen (Wowhead; auch in der Liste der Sim)
ready("ROGUE", "rog_backstab", { ids = { 53, 2589, 2590, 2591, 8721, 11279, 11280, 11281, 25300 }, names = { "Backstab", "Meucheln" }, maxCombo = 4, strict = true, range = true, combat = true, off = true, slot = "below", sound = "dagger_stab.ogg" })

-------------------------------------------------------------------------------
-- Priester
-------------------------------------------------------------------------------

missing("PRIEST", "pri_fortitude", { ids = { 1243, 1244, 1245, 2791, 10937, 10938, 21562, 21564 }, names = { "Power Word: Fortitude", "Machtwort: Seelenstärke", "Prayer of Fortitude", "Gebet der Seelenstärke" }, slot = "highLeft", sound = "holy_choir.ogg" })
missing("PRIEST", "pri_innerfire", { ids = { 588, 7128, 602, 1006, 10951, 10952 }, names = { "Inner Fire", "Inneres Feuer" }, slot = "highRight", sound = "holy_choir.ogg" })
missing("PRIEST", "pri_shadowform", { ids = { 15473 }, names = { "Shadowform", "Schattengestalt" }, slot = "higher", specs = "shadow", sound = "shadow_whisper.ogg" })
missing("PRIEST", "pri_swpain", { ids = { 589, 594, 970, 992, 2767, 10892, 10893, 10894 }, names = { "Shadow Word: Pain", "Schattenwort: Schmerz" }, target = true, mine = true, slot = "sides", size = 120, minHealth = 30, duration = 18, reach = true, sound = "shadow_whisper.ogg" })
missing("PRIEST", "pri_vampiricembrace", { ids = { 15286 }, names = { "Vampiric Embrace", "Vampirumarmung" }, target = true, mine = true, slot = "right", off = true, minHealth = 30, sound = "shadow_whisper.ogg" })
ready("PRIEST", "pri_mindblast", { ids = { 8092, 8102, 8103, 8104, 8105, 8106, 10945, 10946, 10947 }, names = { "Mind Blast", "Gedankenschlag" }, range = true, reach = true, sound = "shadow_whisper.ogg" })
ready("PRIEST", "pri_penance", { ids = { 402174 }, names = { "Penance", "Sühne" }, needTarget = false, combat = true, slot = "left", sound = "holy_choir.ogg" })
ready("PRIEST", "pri_innerfocus", { ids = { 14751 }, names = { "Inner Focus", "Innerer Fokus" }, whileCooling = "pri_mindblast", cd = true, usable = false, needTarget = false, off = true, sound = "arcane_chime.ogg" })
ready("PRIEST", "pri_silence", { ids = { 15487 }, names = { "Silence", "Stille" }, casting = true, slot = "above", size = 120, range = true, pulse = true, sound = "spell_break.ogg" })
active("PRIEST", "pri_focusedcasting", { ids = { 27828, 14743 }, names = { "Focused Casting", "Fokussiertes Zauberwirken" }, slot = "lowLeft", sound = "holy_choir.ogg" })
active("PRIEST", "pri_searinglight", { ids = { 1284536 }, names = { "Holy Purpose" }, slot = "inner", size = 120, sound = "holy_choir.ogg" })
active("PRIEST", "pri_spirittap", { ids = { 15271 }, names = { "Spirit Tap", "Willensentzug" }, off = true, slot = "lowRight", sound = "powerup.ogg" })
ready("PRIEST", "pri_prayerofmending", { ids = { 401859 }, names = { "Prayer of Mending", "Gebet der Besserung" }, needTarget = false, combat = true, slot = "right", sound = "holy_choir.ogg" })
ready("PRIEST", "pri_powerinfusion", { ids = { 10060 }, names = { "Power Infusion", "Seele der Macht" }, cd = true, usable = false, needTarget = false, off = true, slot = "low", sound = "holy_choir.ogg" })
ready("PRIEST", "pri_desperateprayer", { ids = { 13908, 19236, 19238, 19240, 19241, 19242, 19243 }, names = { "Desperate Prayer", "Verzweifeltes Gebet" }, cd = true, usable = false, needTarget = false, off = true, slot = "higher", sound = "holy_choir.ogg" })
missing("PRIEST", "pri_devouringplague", { ids = { 2944, 19276, 19277, 19278, 19279, 19280 }, names = { "Devouring Plague", "Verschlingende Seuche" }, target = true, mine = true, needReady = true, slot = "left", minHealth = 30, duration = 24, reach = true, specs = "shadow", sound = "shadow_whisper.ogg" })
ready("PRIEST", "pri_swdeath", { ids = { 1309595, 1309633, 1309635, 1309636, 32379 }, names = { "Shadow Word: Death", "Schattenwort: Tod" }, range = true, slot = "right", sound = "shadow_whisper.ogg" })
ready("PRIEST", "pri_darksacrifice", { ids = { 1277324, 1277325, 1277326, 1277327, 1277328 }, names = { "Dark Sacrifice" }, maxMana = 30, usable = false, needTarget = false, off = true, specs = "shadow", slot = "lowLeft", sound = "shadow_whisper.ogg" })
-- 0.8.8: Füllzauber der Listen. Sie stehen am Ende der Rangfolge: voll zu sehen, wenn kein Zauber davor bereit ist.
ready("PRIEST", "pri_mindflay", { ids = { 15407, 17311, 17312, 17313, 17314, 18807 }, names = { "Mind Flay", "Gedankenschinden" }, range = true, combat = true, off = true, specs = "shadow", slot = "below", sound = "shadow_whisper.ogg" })

-------------------------------------------------------------------------------
-- Magier
-------------------------------------------------------------------------------

missing("MAGE", "mag_armor", { word = L["Armor"], slot = "highLeft", sound = "frost_crack.ogg",
	ids = { 168, 7300, 7301, 7302, 7320, 10219, 10220, 6117, 22782, 22783, 428741 },
	names = { "Frost Armor", "Frostrüstung", "Ice Armor", "Eisrüstung", "Mage Armor", "Magische Rüstung", "Molten Armor" } })
missing("MAGE", "mag_intellect", { ids = { 1459, 1460, 1461, 10156, 10157, 23028 }, names = { "Arcane Intellect", "Arkane Intelligenz", "Arcane Brilliance", "Arkane Brillanz" }, slot = "highRight", sound = "arcane_chime.ogg" })
ready("MAGE", "mag_counterspell", { ids = { 2139 }, names = { "Counterspell", "Gegenzauber" }, casting = true, slot = "above", size = 120, range = true, pulse = true, sound = "spell_break.ogg" })
active("MAGE", "mag_clearcasting", { ids = { 12536 }, names = { "Clearcasting", "Freizaubern" }, off = true, slot = "low", sound = "arcane_chime.ogg" })
-- Eisige Finger: bis zu zwei Aufladungen, je Aufladung eine Seite
stacks("MAGE", "mag_fingersoffrost", { ids = { 400670, 44544 }, names = { "Fingers of Frost", "Eisige Finger" }, stacks = 2, perStack = true, slot = "inner", size = 120, sound = "frost_crack.ogg" })
-- Winterkälte: fünf Stapel auf dem Ziel, dann trifft der Kältekegel am stärksten
stacks("MAGE", "mag_winterschill", { ids = { 12579 }, names = { "Winter's Chill", "Winterkälte" }, target = true, stacks = 5, parts = "parts_frostshards", slot = "below", size = 130, sound = "frost_crack.ogg" })
-- Heating Up sammelt Stapel; bei dreien ist der Pyroschlag sofort wirkbar. Bis 0.7.9 erschien der Alarm schon beim ersten.
stacks("MAGE", "mag_heatingup", { ids = { 400625, 48108 }, names = { "Hot Streak", "Kampfeshitze", "Heating Up" }, stacks = 3, slot = "sides", size = 120, sound = "fire_whoosh.ogg" })
active("MAGE", "mag_missilebarrage", { ids = { 400589, 44401 }, names = { "Missile Barrage", "Geschosssalve" }, slot = "left", sound = "arcane_chime.ogg" })
active("MAGE", "mag_witsend", { ids = { 1300140 }, names = { "Wit's End" }, off = true, slot = "right", sound = "arcane_chime.ogg" })
ready("MAGE", "mag_evocation", { ids = { 12051 }, names = { "Evocation", "Hervorrufung" }, cd = true, usable = false, needTarget = false, maxMana = 10, slot = "lowLeft", sound = "arcane_chime.ogg" })
missing("MAGE", "mag_icebarrier", { ids = { 11426, 13031, 13032, 13033 }, names = { "Ice Barrier", "Eisbarriere" }, needReady = true, usable = true, combat = true, slot = "higher", sound = "frost_crack.ogg" })
ready("MAGE", "mag_arcanepower", { ids = { 12042 }, names = { "Arcane Power", "Arkane Macht" }, cd = true, usable = false, sound = "arcane_chime.ogg" })
ready("MAGE", "mag_presenceofmind", { ids = { 12043 }, names = { "Presence of Mind", "Geistesgegenwart" }, whileReady = "mag_arcanewrath", cd = true, usable = false, slot = "lowRight", off = true, sound = "arcane_chime.ogg" })
ready("MAGE", "mag_combustion", { ids = { 11129 }, names = { "Combustion", "Verbrennung" }, cd = true, usable = false, sound = "fire_whoosh.ogg" })
ready("MAGE", "mag_fireblast", { ids = { 2136, 2137, 2138, 8412, 8413, 10197, 10199 }, names = { "Fire Blast", "Feuerschlag" }, range = true, off = true, slot = "below", sound = "fire_whoosh.ogg" })
ready("MAGE", "mag_blastwave", { ids = { 11113, 13018, 13019, 13020, 13021 }, names = { "Blast Wave", "Druckwelle" }, enemies = 3, combat = true, off = true, slot = "below", sound = "fire_whoosh.ogg" })
ready("MAGE", "mag_arcanewrath", { ids = { 1326079 }, names = { "Arcane Wrath" }, range = true, off = true, slot = "below", sound = "arcane_chime.ogg" })
ready("MAGE", "mag_coldsnap", { ids = { 12472 }, names = { "Cold Snap", "Kälteeinbruch" }, whileCooling = "mag_coneofcold", cd = true, usable = false, needTarget = false, off = true, slot = "lowLeft", sound = "frost_crack.ogg" })
ready("MAGE", "mag_iceblock", { ids = { 11958 }, names = { "Ice Block", "Eisblock" }, cd = true, usable = false, needTarget = false, off = true, slot = "higher", sound = "frost_crack.ogg" })
stacks("MAGE", "mag_arcaneblast", { ids = { 400573 }, names = { "Arcane Blast", "Arkanschlag" }, stacks = 4, off = true, slot = "inner", sound = "arcane_chime.ogg" })
stacks("MAGE", "mag_scorch", { ids = { 22959 }, names = { "Fire Vulnerability", "Feuerverwundbarkeit" }, target = true, stacks = 5, parts = "parts_sparks", off = true, slot = "below", sound = "fire_whoosh.ogg" })
ready("MAGE", "mag_coneofcold", { ids = { 120, 8492, 10159, 10160, 10161 }, names = { "Cone of Cold", "Kältekegel" }, combat = true, off = true, specs = "frost", slot = "below", sound = "frost_crack.ogg" })
-- 0.8.8: Füllzauber der Listen. Sie stehen am Ende der Rangfolge: voll zu sehen, wenn kein Zauber davor bereit ist.
ready("MAGE", "mag_arcaneblastfill", { ids = { 400574, 1239696, 1239697, 1239699, 1239700 }, names = { "Arcane Blast", "Arkanschlag" }, range = true, combat = true, off = true, specs = "arcane", slot = "below", sound = "arcane_chime.ogg" })
ready("MAGE", "mag_scorchfill", { ids = { 2948, 8444, 8445, 8446, 10205, 10206, 10207 }, names = { "Scorch", "Versengen" }, range = true, combat = true, off = true, specs = "fire", slot = "below", sound = "fire_whoosh.ogg" })
ready("MAGE", "mag_frostbolt", { ids = { 116, 205, 837, 7322, 8406, 8407, 8408, 10179, 10180, 10181, 25304 }, names = { "Frostbolt", "Frostblitz" }, range = true, combat = true, off = true, specs = "frost", slot = "below", sound = "frost_crack.ogg" })
ready("MAGE", "mag_frostfirebolt", { ids = { 401502, 1237312, 1237313 }, names = { "Frostfire Bolt" }, range = true, combat = true, off = true, slot = "below", sound = "fire_whoosh.ogg" })
-- 0.9.7: aus dem Abgleich mit den Rotationen bei Wowhead: der Füller des Feuer-Magiers und die Flächenzauber
ready("MAGE", "mag_fireball", { ids = { 133, 143, 145, 3140, 8400, 8401, 8402, 10148, 10149, 10150, 10151, 25306 }, names = { "Fireball", "Feuerball" }, range = true, combat = true, off = true, specs = "fire", slot = "below", sound = "fire_whoosh.ogg" })
ready("MAGE", "mag_arcaneexplosion", { ids = { 1449, 8437, 8438, 8439, 10201, 10202 }, names = { "Arcane Explosion", "Arkane Explosion" }, enemies = 3, combat = true, needTarget = false, off = true, slot = "low", sound = "arcane_chime.ogg" })
ready("MAGE", "mag_blizzard", { ids = { 10, 6141, 8427, 10185, 10186, 10187, 1279976, 1279977, 1279978, 1279979, 1279980, 1279949 }, names = { "Blizzard", "Blizzard" }, enemies = 3, combat = true, needTarget = false, off = true, specs = "frost", slot = "low", sound = "frost_crack.ogg" }).defaults.enemyRange = 20

-------------------------------------------------------------------------------
-- Hexenmeister
-------------------------------------------------------------------------------

missing("WARLOCK", "wlk_armor", { word = L["Armor"], slot = "highLeft", sound = "fel_burst.ogg",
	ids = { 687, 696, 706, 1086, 11733, 11734, 11735 },
	names = { "Demon Skin", "Dämonenhaut", "Demon Armor", "Dämonenrüstung", "Fel Armor" } })
-- Auf WoW Forever liegen ein Fluch und ein "Bane" (Pein, Verdammnis, Verwüstung) zugleich auf dem Ziel.
-- Bis 0.7.9 zählten Pein und Verdammnis hier mit; seit 0.8 gibt es dafür den Alarm "wlk_bane".
local curse = missing("WARLOCK", "wlk_curse", { word = L["Curse"], target = true, mine = true, slot = "left", minHealth = 30, reach = true, sound = "shadow_whisper.ogg",
	ids = { 1490, 11721, 11722, 17862, 17937, 704, 7658, 7659, 11717, 1714, 11719, 702, 1108, 6205, 7646, 11707, 11708, 18223 },
	names = { "Curse of the Elements", "Fluch der Elemente", "Curse of Shadow", "Schattenfluch", "Curse of Recklessness", "Fluch der Tollkühnheit", "Curse of Tongues", "Fluch der Sprachen", "Curse of Weakness", "Fluch der Schwäche", "Curse of Exhaustion", "Fluch der Erschöpfung" } })
curse.defaults.baneRevision = 1
missing("WARLOCK", "wlk_bane", { target = true, mine = true, slot = "below", minHealth = 30, reach = true, sound = "shadow_whisper.ogg",
	ids = { 980, 1014, 6217, 11711, 11712, 11713, 603, 1225228 },
	names = { "Bane of Agony", "Bane of Doom", "Bane of Havoc", "Curse of Agony", "Fluch der Pein", "Curse of Doom", "Fluch der Verdammnis" } })
missing("WARLOCK", "wlk_corruption", { ids = { 172, 6222, 6223, 7648, 11671, 11672, 25311 }, names = { "Corruption", "Verderbnis" }, target = true, mine = true, slot = "right", minHealth = 30, reach = true, sound = "shadow_whisper.ogg" })
missing("WARLOCK", "wlk_immolate", { ids = { 348, 707, 1094, 2941, 11665, 11667, 11668, 25309 }, names = { "Immolate", "Feuerbrand" }, target = true, mine = true, slot = "below", off = true, minHealth = 30, reach = true, sound = "flame_ignite.ogg" })
active("WARLOCK", "wlk_nightfall", { ids = { 17941 }, names = { "Shadow Trance", "Schattentrance" }, slot = "inner", size = 120, sound = "shadow_whisper.ogg" })
active("WARLOCK", "wlk_decimation", { ids = { 440873 }, names = { "Decimation" }, slot = "above", size = 120, sound = "fel_burst.ogg" })
-- Beide stehen seit 0.6 auch in der Abklingzeit-Leiste. Der Zähler neben dem Charakter ist deshalb ab Werk aus,
-- der Seelenstein-Alarm erinnert ab Werk nur noch.
counter("WARLOCK", "wlk_shards", "shards", { title = L["Soul Shards"], known = false, minLevel = 10, off = true, slot = "lowLeft", size = 64, sound = "gong.ogg" })
counter("WARLOCK", "wlk_soulstone", "soulstone", { title = L["Soulstone"], book = true, slot = "lowRight", size = 64, sound = "gong.ogg",
	ids = { 693, 20752, 20755, 20756, 20757 }, names = { "Create Soulstone", "Seelenstein herstellen" },
	useIDs = { 20707, 20762, 20763, 20764, 20765 }, useNames = { "Soulstone Resurrection", "Seelenstein-Auferstehung" } })
ready("WARLOCK", "wlk_lifetap", { ids = { 1454, 1455, 1456, 11687, 11688, 11689 }, names = { "Life Tap", "Aderlass" }, usable = false, needTarget = false, maxMana = 35, slot = "lowLeft", sound = "shadow_whisper.ogg" })
ready("WARLOCK", "wlk_conflagrate", { ids = { 1293817, 17962, 18930, 18931, 18932 }, names = { "Conflagrate", "Feuersbrunst" }, strict = true, range = true, slot = "sides", size = 120, pulse = true, sound = "fel_burst.ogg" })
ready("WARLOCK", "wlk_shadowburn", { ids = { 17877, 18867, 18868, 18869, 18870, 18871 }, names = { "Shadowburn", "Schattenbrand" }, range = true, off = true, slot = "low", sound = "shadow_whisper.ogg" })
ready("WARLOCK", "wlk_deathcoil", { ids = { 6789, 17925, 17926 }, names = { "Death Coil", "Todesmantel" }, cd = true, range = true, off = true, slot = "lowRight", sound = "shadow_whisper.ogg" })
missing("WARLOCK", "wlk_soullink", { ids = { 19028, 25228 }, names = { "Soul Link", "Seelenverbindung" }, slot = "highRight", sound = "fel_burst.ogg" })
pet("WARLOCK", "wlk_pet", { word = L["Demon"], names = { "Summon Imp", "Wichtel beschwören" }, cast = { 688 }, sound = "fel_burst.ogg" })
missing("WARLOCK", "wlk_siphonlife", { ids = { 18265, 18879, 18880, 18881 }, names = { "Siphon Life", "Lebensentzug" }, target = true, mine = true, slot = "sides", size = 120, minHealth = 30, duration = 30, reach = true, sound = "shadow_whisper.ogg" })
ready("WARLOCK", "wlk_wrack", { ids = { 1316697 }, names = { "Wrack" }, range = true, off = true, slot = "below", sound = "shadow_whisper.ogg" })
ready("WARLOCK", "wlk_baneofhavoc", { ids = { 1225228 }, names = { "Bane of Havoc" }, enemies = 2, cd = true, range = true, off = true, slot = "low", sound = "fel_burst.ogg" })
missing("WARLOCK", "wlk_brand", { ids = { 1293696 }, names = { "Demonic Brand" }, target = true, mine = true, known = false, off = true, slot = "above", minHealth = 30, sound = "fel_burst.ogg" })
ready("WARLOCK", "wlk_hellfire", { ids = { 1949, 11683, 11684 }, names = { "Hellfire", "Höllenfeuer" }, enemies = 3, combat = true, needTarget = false, off = true, slot = "low", sound = "fel_burst.ogg" })
-- 0.8.8: Füllzauber der Listen. Sie stehen am Ende der Rangfolge: voll zu sehen, wenn kein Zauber davor bereit ist.
ready("WARLOCK", "wlk_incinerate", { ids = { 412758, 1293812, 1293813 }, names = { "Incinerate" }, range = true, combat = true, off = true, specs = "destruction", slot = "below", sound = "fel_burst.ogg" })
ready("WARLOCK", "wlk_shadowbolt", { ids = { 686, 695, 705, 1088, 1106, 7641, 11659, 11660, 11661, 25307 }, names = { "Shadow Bolt", "Schattenblitz" }, range = true, combat = true, off = true, slot = "below", sound = "shadow_whisper.ogg" })
ready("WARLOCK", "wlk_searingpain", { ids = { 5676, 17919, 17920, 17921, 17922, 17923 }, names = { "Searing Pain", "Sengender Schmerz" }, range = true, combat = true, off = true, specs = "demonology", slot = "below", sound = "fel_burst.ogg" })
ready("WARLOCK", "wlk_amplifycurse", { ids = { 18288 }, names = { "Amplify Curse", "Fluch verstärken" }, cd = true, usable = false, off = true, slot = "lowLeft", sound = "shadow_whisper.ogg" })
ready("WARLOCK", "wlk_feldomination", { ids = { 18708 }, names = { "Fel Domination", "Teufelsbeherrschung" }, cd = true, usable = false, needTarget = false, off = true, slot = "higher", sound = "fel_burst.ogg" })

-------------------------------------------------------------------------------
-- Druide
-------------------------------------------------------------------------------

missing("DRUID", "dru_motw", { ids = { 1126, 5232, 6756, 5234, 8907, 9884, 9885, 21849, 21850 }, names = { "Mark of the Wild", "Mal der Wildnis", "Gift of the Wild", "Gabe der Wildnis" }, slot = "highLeft", sound = "nature_bloom.ogg" })
missing("DRUID", "dru_thorns", { ids = { 467, 782, 1075, 8914, 9756, 9910 }, names = { "Thorns", "Dornen" }, slot = "highRight", off = true, sound = "nature_bloom.ogg" })
active("DRUID", "dru_omen", { ids = { 16870 }, names = { "Clearcasting", "Freizaubern" }, slot = "low", sound = "moon_chime.ogg" })
stacks("DRUID", "dru_eclipse", { ids = { 408255, 408250, 441260 }, names = { "Eclipse", "Finsternis" }, stacks = 4, parts = "parts_moonring", slot = "inner", size = 120, sound = "moon_chime.ogg" })
combo("DRUID", "dru_combo", { parts = "parts_comboclaws", size = 130, sound = "beast_growl.ogg" })
active("DRUID", "dru_naturesgrace", { ids = { 16886 }, names = { "Nature's Grace", "Anmut der Natur" }, off = true, slot = "lowLeft", sound = "nature_bloom.ogg" })
ready("DRUID", "dru_naturesswiftness", { ids = { 17116 }, names = { "Nature's Swiftness", "Schnelligkeit der Natur" }, cd = true, usable = false, needTarget = false, slot = "lowRight", sound = "nature_bloom.ogg" })
ready("DRUID", "dru_innervate", { ids = { 29166 }, names = { "Innervate", "Anregen" }, cd = true, usable = false, needTarget = false, maxMana = 40, slot = "higher", sound = "nature_bloom.ogg" })
missing("DRUID", "dru_moonfire", { ids = { 8921, 8924, 8925, 8926, 8927, 8928, 8929, 9833, 9834, 9835 }, names = { "Moonfire", "Mondfeuer" }, target = true, mine = true, slot = "sides", size = 120, minHealth = 30, duration = 12, reach = true, specs = "balance", sound = "moon_chime.ogg" })
missing("DRUID", "dru_insectswarm", { ids = { 5570, 24974, 24975, 24976, 24977 }, names = { "Insect Swarm", "Insektenschwarm" }, target = true, mine = true, slot = "left", minHealth = 30, duration = 12, reach = true, sound = "nature_bloom.ogg" })
missing("DRUID", "dru_faeriefire", { ids = { 770, 778, 9749, 9907, 16857, 17390, 17391, 17392 }, names = { "Faerie Fire", "Feenfeuer", "Faerie Fire (Feral)", "Feenfeuer (Tiergestalt)" }, target = true, slot = "right", off = true, minHealth = 30, sound = "moon_chime.ogg" })
ready("DRUID", "dru_feralcharge", { ids = { 1238122, 16979 }, names = { "Feral Charge", "Wilde Attacke" }, casting = true, strict = true, slot = "above", size = 120, range = true, pulse = true, sound = "beast_growl.ogg" })
ready("DRUID", "dru_ferociousbite", { ids = { 22568, 22827, 22828, 22829, 31018 }, names = { "Ferocious Bite", "Wilder Biss" }, minCombo = 5, off = true, strict = true, slot = "sides", size = 120, range = true, pulse = true, sound = "beast_growl.ogg" })
ready("DRUID", "dru_tigersfury", { ids = { 5217, 6793, 9845, 9846 }, names = { "Tiger's Fury", "Tigerfuror" }, cd = true, strict = true, off = true, sound = "beast_growl.ogg" })
missing("DRUID", "dru_moonkinform", { ids = { 24858 }, names = { "Moonkin Form", "Mondkingestalt" }, combat = true, specs = "balance", slot = "higher", sound = "moon_chime.ogg" })
ready("DRUID", "dru_swiftmend", { ids = { 18562 }, names = { "Swiftmend", "Rasche Heilung" }, cd = true, usable = false, needTarget = false, off = true, slot = "left", sound = "nature_bloom.ogg" })
ready("DRUID", "dru_wildgrowth", { ids = { 408120 }, names = { "Wild Growth", "Wildwuchs" }, cd = true, usable = false, needTarget = false, off = true, slot = "right", sound = "nature_bloom.ogg" })
ready("DRUID", "dru_primalbite", { ids = { 407995 }, names = { "Primal Bite" }, strict = true, range = true, off = true, slot = "below", sound = "beast_growl.ogg" })
ready("DRUID", "dru_shiftingpower", { ids = { 1322605 }, names = { "Shifting Power" }, maxEnergy = 53, cd = true, usable = false, needTarget = false, off = true, slot = "low", sound = "nature_bloom.ogg" })
ready("DRUID", "dru_barkskin", { ids = { 22812 }, names = { "Barkskin", "Baumrinde" }, maxOwnHealth = 60, cd = true, usable = false, needTarget = false, off = true, slot = "higher", sound = "nature_bloom.ogg" })
missing("DRUID", "dru_rip", { ids = { 1079, 9492, 9493, 9752, 9894, 9896 }, names = { "Rip", "Zerfetzen" }, target = true, mine = true, minCombo = 5, form = "cat", slot = "left", duration = 12, specs = "feral", sound = "beast_growl.ogg" })
missing("DRUID", "dru_rake", { ids = { 1822, 1823, 1824, 9904 }, names = { "Rake", "Krallenhieb" }, target = true, mine = true, form = "cat", slot = "right", minHealth = 30, duration = 9, specs = "feral", sound = "beast_growl.ogg" })
stacks("DRUID", "dru_lacerate", { ids = { 1235827, 1328617 }, names = { "Lacerate", "Aufschlitzen" }, target = true, stacks = 5, parts = "parts_comboclaws", off = true, slot = "below", sound = "beast_growl.ogg" })
ready("DRUID", "dru_frenziedregen", { ids = { 22842, 22895, 22896 }, names = { "Frenzied Regeneration", "Rasende Regeneration" }, cd = true, usable = false, needTarget = false, maxOwnHealth = 28, off = true, slot = "higher", sound = "nature_bloom.ogg" })
ready("DRUID", "dru_hurricane", { ids = { 16914, 17401, 17402, 1278965, 1278968, 1278759 }, names = { "Hurricane", "Hurrikan" }, enemies = 5, combat = true, needTarget = false, off = true, specs = "balance", slot = "low", sound = "thunder.ogg" })
missing("DRUID", "dru_demoroar", { ids = { 99, 1735, 9490, 9747, 9898 }, names = { "Demoralizing Roar", "Demoralisierendes Gebrüll" }, target = true, form = "bear", off = true, slot = "right", duration = 30, sound = "beast_growl.ogg" })
-- 0.8.8: Füllzauber der Listen. Sie stehen am Ende der Rangfolge: voll zu sehen, wenn kein Zauber davor bereit ist.
ready("DRUID", "dru_wrath", { ids = { 5176, 5177, 5178, 5179, 5180, 6780, 8905, 9912 }, names = { "Wrath", "Zorn" }, range = true, combat = true, off = true, specs = "balance", slot = "below", sound = "nature_bloom.ogg" })
ready("DRUID", "dru_shred", { ids = { 5221, 6800, 8992, 9829, 9830 }, names = { "Shred", "Schreddern" }, form = "cat", knownSpells = "16966", strict = true, range = true, combat = true, off = true, slot = "below", sound = "beast_growl.ogg" })
ready("DRUID", "dru_claw", { ids = { 1082, 3029, 5201, 9849, 9850 }, names = { "Claw", "Klaue" }, form = "cat", unknownSpells = "16966", range = true, combat = true, off = true, slot = "below", sound = "beast_growl.ogg" })
ready("DRUID", "dru_maul", { ids = { 6807, 6808, 6809, 8972, 9745, 9880, 9881 }, names = { "Maul", "Zermalmen" }, form = "bear", range = true, combat = true, off = true, slot = "below", sound = "beast_growl.ogg" })
-- 0.9.7: der Flächenschlag des Bären (Wowhead: gegen mehrere Gegner)
ready("DRUID", "dru_swipe", { ids = { 779, 780, 769, 9754, 9908 }, names = { "Swipe", "Prankenhieb" }, form = "bear", enemies = 2, range = true, combat = true, off = true, slot = "below", sound = "beast_growl.ogg" })

-------------------------------------------------------------------------------
-- Schamane: Ergänzungen. Seine übrigen Alarme stehen aus der Zeit von
-- ShamanAlerts in ClassAlerts.lua. Alle hier starten ausgeschaltet.
-------------------------------------------------------------------------------

-- 0.9.6: als Elementar ab Werk an, wie in der Liste der Sim (vorher aus, in jeder Spezialisierung)
ready("SHAMAN", "sha_mastery", { ids = { 16166 }, names = { "Lightning Mastery", "Elemental Mastery", "Elementarbeherrschung" }, cd = true, usable = false, needTarget = false, specs = "elemental", slot = "low", sound = "power_surge.ogg" }).defaults.eleRevision = 1
-- 0.9.8: wie in der Liste der Sim (chain_lightning if multi_target or not aura(elemental_mastery).is_active): gegen
-- ein Ziel schweigt der Alarm, solange die Blitzbeherrschung läuft. Sie hält 15 Sekunden und nimmt dem Kettenblitz
-- die Abklingzeit, ohne die Pause stünde der Alarm die ganze Zeit. Ab zwei Gegnern im Umkreis von 20 Metern gilt sie nicht.
do
	local def = ready("SHAMAN", "sha_chainlightning", { ids = { 421, 930, 2860, 10605 }, names = { "Chain Lightning", "Kettenblitzschlag" }, range = true, specs = "elemental", slot = "below", sound = "thunder.ogg" })
	local d = def.defaults
	def.preferred = "wow_sha_chainlightning_2" -- 0.12.2: ab Werk die zweite Variante
	d.eleRevision = 1
	d.pauseAfter, d.pauseSeconds, d.pauseEnemies, d.enemyRange, d.pauseRevision = "sha_mastery", 15, 2, 20, 1
end
-- 0.9.6: Flammenschock auf möglichst viele Ziele. Trägt das eigene Ziel ihn schon und ein anderer Gegner im
-- Umkreis nicht, fordert dieser Alarm zum Zielwechsel auf (ns.spreadWanted). Er steht an der Stelle der Schocks.
do
	local def = ready("SHAMAN", "sha_flamespread", { ids = { 8050, 8052, 8053, 10447, 10448, 29228 }, names = { "Flame Shock", "Flammenschock" }, title = L["Flame Shock: switch target"],
		artName = L["Flame Shock: switch target"], group = "shocks", combat = true, specs = "elemental,enhancement", slot = "sides", size = 120, pulse = true, sound = "fire_whoosh.ogg" })
	def.spreadOf = "flameshock" -- die Uhr dieses Fehlt-Alarms sagt, welche Ziele den Debuff tragen
	def.defaults.enemyRange = 20
	def.defaults.placeLike = "earthshock" -- Lage und Größe teilt er mit den Schocks
end
-- 0.8.8: Füllzauber der Listen. Sie stehen am Ende der Rangfolge: voll zu sehen, wenn kein Zauber davor bereit ist.
ready("SHAMAN", "sha_lightningbolt", { ids = { 403, 529, 548, 915, 943, 6041, 10391, 10392, 15207, 15208 }, names = { "Lightning Bolt", "Blitzschlag" }, range = true, combat = true, off = true, specs = "elemental", slot = "below", sound = "thunder.ogg" })
-- Totem der Erdung, sobald das Ziel einen Zauber wirkt: Das Totem fängt ihn ab.
do -- 0.12.2: wie der Autor es spielt: nur im Kampf, nur wenn wirkbar, mit Vorrang, solange das Ziel zaubert
	local def = ready("SHAMAN", "sha_grounding", { ids = { 8177 }, names = { "Grounding Totem", "Totem der Erdung" }, casting = true, usable = true, combat = true, off = true, slot = "above", size = 120, pulse = true, sound = "totem_drum.ogg" })
	def.defaults.castFirst = true
end
active("SHAMAN", "sha_devastation", { ids = { 30165, 29177, 29178 }, names = { "Elemental Devastation", "Elementare Verwüstung" }, off = true, slot = "low", sound = "fire_whoosh.ogg" })
do
	-- Gift oder Krankheit auf dem Schamanen, die er selbst heilen kann. Welche Debuffs
	-- zählen, entscheidet das Spiel über den Filter, auch im Kampf (wie bei Reinigen).
	local def = active("SHAMAN", "sha_cleanse", { ids = { 526, 2870 }, names = { "Cure Poison", "Vergiftung heilen", "Cure Disease", "Krankheit heilen" },
		title = L["Poison or disease on you"], known = true, book = true, timer = false, off = true, group = "buffs", slot = "higher", sound = "spell_break.ogg" })
	def.filter = "HARMFUL|RAID_PLAYER_DISPELLABLE"
	def.anyAura = true
end
-- Kein Totem eines Elements steht: je Element ein Alarm, nur im Kampf.
do
	local ELEMENTS = {
		{ "sha_totemfire", L["Fire totem"], "art_totem_fire", 10 },
		{ "sha_totemearth", L["Earth totem"], "art_totem_earth", 4 },
		{ "sha_totemwater", L["Water totem"], "art_totem_water", 20 },
		{ "sha_totemair", L["Air totem"], "art_totem_air", 30 },
	}
	for element, entry in ipairs(ELEMENTS) do
		-- Seit 0.8.11 ist "Feuertotem fehlt" ab Werk an und ersetzt den Feuertotem-Hinweis der Feuernova: Das
		-- Magmatotem lohnt fast immer (Sim), die Feuernova nur bei genug Mana. Der Alarm steht an der Stelle
		-- der Feuernova ("placeLike"), fragt nach dem Mana für das Totem ("needUsable", ns.fireTotemAffordable)
		-- und prüft, ob der Charakter Feuertotems kennt.
		local fire = element == 1
		local o = { known = false, off = not fire, combat = true, usable = fire, pulse = fire, minLevel = entry[4], slot = "low", size = 64 }
		if fire then o.artName = L["Magma Totem"] end
		local d = baseDefaults(o, "low")
		d.x = (element - 2.5) * 72
		d.distance = 300
		-- 0.12.2: Erd-, Wasser- und Lufttotem stehen ab Werk unter dem Charakter, so groß wie die Feuernova
		if not fire then d.x, d.distance, d.size = 0, 135, 100 end
		if fire then
			d.placeLike = "firenova"
			d.splitRevision = 1 -- gespeicherte Einstellungen von vorher behalten ihren eigenen Platz (upgradeSettings)
		end
		-- 0.9.6: "Feuertotem fehlt" nur mit einem Gegner im Umkreis der Feuernova. Wer auf Abstand kämpft, braucht es nicht.
		d.needEnemies = fire
		d.enemyRange = 10
		local def = add("SHAMAN", entry[1], "totem", o, d, fixedTitle(L["%s missing"]:format(entry[2])), "buffs")
		def.element = element -- 1 Feuer, 2 Erde, 3 Wasser, 4 Luft: die Plätze der Totem-Leiste
		def.picture = entry[3]
		-- Eigene Bilder je Stil (Feuer seit 0.8.11 das Magmatotem, die anderen seit 0.9.7); das gemalte alte nur, wo sie fehlen
		def.pictureFallback = true
		if fire then def.preferred = "wow_totem_fire" end -- 0.12.2: ab Werk das schlichte Feuertotem
		if not fire then
			def.totemArt = entry[3] -- bis 0.9.6 voreingestellt: Wer es nie geändert hat, bekommt einmalig das neue (upgradeSettings)
			d.totemArtRevision = 1
		end
		def.elementName = entry[2]
	end
end

-------------------------------------------------------------------------------
-- Volksfähigkeiten: ohne Klasse, also für jede. Wer das Volk nicht spielt, kennt
-- den Zauber nicht, und der Alarm bleibt still. Kochendes Blut und Berserker
-- stehen aus der Zeit von ShamanAlerts in ClassAlerts.lua.
-------------------------------------------------------------------------------

ready(nil, "race_warstomp", { ids = { 20549 }, names = { "War Stomp", "Kriegsdonner" }, casting = true, slot = "above", size = 120, pulse = true, sound = "earth_thud.ogg" })
ready(nil, "race_willoftheforsaken", { ids = { 7744 }, names = { "Will of the Forsaken", "Wille der Verlassenen" }, cd = true, usable = false, needTarget = false, off = true, slot = "lowLeft", sound = "shadow_whisper.ogg" })
ready(nil, "race_stoneform", { ids = { 20594 }, names = { "Stoneform", "Steingestalt" }, maxOwnHealth = 50, cd = true, usable = false, needTarget = false, off = true, slot = "lowLeft", sound = "earth_thud.ogg" })
ready(nil, "race_escapeartist", { ids = { 20589 }, names = { "Escape Artist", "Entfesselungskünstler" }, cd = true, usable = false, needTarget = false, off = true, slot = "lowLeft", sound = "wind_gust.ogg" })

-------------------------------------------------------------------------------
-- 0.12.0: Manatrank und Rune beim Boss, für jede Klasse mit Mana. Der Alarm steht nur, solange ein Stück in
-- der Tasche liegt ("items", das beste zuerst), es nicht abklingt, das Ziel ein Boss ist und das Mana unter
-- der Schwelle liegt. Die Schwellen sind die der Sim: Trank unter 75 % (Elementar-Schamane und Gleichgewicht
-- unter 80 %, "specMana"), Rune unter 70 %. Trank und Rune klingen getrennt ab, je zwei Minuten.
-- 0.12.2: Ab Werk an sind sie für Schamanen und Druiden (dort stehen sie in den Listen der Sim), für die anderen
-- Klassen mit Mana sind sie vorhanden und aus.
-------------------------------------------------------------------------------
do
	local function item(key, o, items, specMana)
		o.cd, o.usable, o.known, o.pulse, o.size = true, false, false, true, 120
		local def = ready(nil, key, o)
		def.race = nil -- keine Volksfähigkeit: steht bei jeder Klasse mit Mana in der Liste
		def.manaUser = true
		def.onFor = { SHAMAN = true, DRUID = true } -- ab Werk an, wo die Sim Trank und Rune in ihren Listen hat; sonst vorhanden, aber aus
		def.items, def.itemCooldown, def.specMana = items, 120, specMana
		def.defaults.needBoss = true
		def.defaults.lead = 0 -- die Vorlaufzeit gibt es nur bei Zaubern
		-- 0.12.1: wer den Alarm zehn Sekunden übergeht, sieht ihn nicht länger (ab dem Unterschreiten der Mana-Schwelle)
		def.defaults.showFor, def.defaults.showRevision = 10, 1
		return def
	end
	-- die IDs sind die Zauber der Stücke: Daran erkennt das Addon, dass eines benutzt wurde (eigene Uhr)
	item("use_manapotion", { ids = { 17531, 1312702, 17530, 11903, 2023, 438, 437 }, names = { "Major Mana Potion", "Erheblicher Manatrank" },
		title = L["Mana potion: drink now"], artName = L["Mana potion: drink now"], art = "supply_usemana", maxMana = 75, slot = "higher", sound = "water_splash.ogg" },
		{ 13444, 282013, 13443, 18841, 6149, 3827, 3385, 2455 }, { elemental = 80, balance = 80 })
	item("use_manarune", { ids = { 16666, 27869 }, names = { "Demonic Rune", "Dämonische Rune" },
		title = L["Rune: use now"], artName = L["Rune: use now"], art = "supply_userune", maxMana = 70, slot = "higher", sound = "fel_burst.ogg" },
		{ 12662, 20520 })
end

-------------------------------------------------------------------------------
-- Schnittstelle für ClassAlerts.lua
-------------------------------------------------------------------------------

ns.CLASS_ALERTS = defs
ns.CLASS_ALERT_GROUP = GROUP_OF -- Schlüssel -> "attacks" | "target" | "buffs" | "cooldowns"

-- Die Titel noch einmal aus dem Spiel lesen: Beim Laden des Addons kennt das
-- Spiel die Namen mancher Zauber noch nicht.
function ns.refreshClassTitles()
	for _, def in ipairs(defs) do
		if def.titlePattern and def.titleID then
			local name = spellName(def.titleID, def.titleFallback)
			def.noteName = name
			def.title = def.titlePattern:format(name)
		end
	end
end

-- Voreingestellte Zauber der Abklingzeit-Leiste je Klasse (Namen oder IDs, das
-- Spiel kennt beide). Unbekannte Zauber lässt die Leiste weg.
-- Volksfähigkeiten mit Abklingzeit: Sie stehen bei jeder Klasse außer dem Schamanen
-- ab Werk mit in der Leiste. Zu sehen ist nur die, die das Volk des Charakters hat.
ns.RACIAL_COOLDOWNS = { 20572, 20554, 20549, 7744, 20594, 20589 } -- Kochendes Blut, Berserker, Kriegsdonner, Wille der Verlassenen, Steingestalt, Entfesselungskünstler

ns.CLASS_COOLDOWNS = {
	WARRIOR = { 2687, 12328, 1719, 871, 12975, 18499, 20230, 676, 5246, 1161 },
	PALADIN = { 633, 642, 498, 1022, 1044, 853, 20216, 19752 },
	HUNTER = { 3045, 19574, 5384, 19263, 19503, 1543 },
	ROGUE = { 13750, 13877, 14177, 5277, 2983, 1856, 2094, 14185 },
	PRIEST = { 14751, 10060, 6346, 8122, 13908, 15487 },
	MAGE = { 12051, 12042, 12043, 11129, 12472, 11958, 2139, 1953 },
	WARLOCK = { 6789, 18708, 17877, 5484, 18288 },
	DRUID = { 29166, 17116, 22812, 5209, 740, 20484, 1238122 },
}

-- 0.8.6: Bedingungen aus den Listen der Sim nachgetragen. Hier steht je Alarm, was vorher voreingestellt war;
-- wer diesen Wert nie geändert hat, bekommt einmalig den neuen (upgradeSettings in ClassAlerts.lua).
ns.TUNED_086 = {
	war_spearingstrike = { form = "" }, war_bloodrage = { maxRage = 0 }, war_laststand = { maxOwnHealth = 0 }, war_rend = { minHealth = 40, bossAlways = true },
	pal_consecration = { minMana = 0 }, pal_exorcism = { minMana = 0 }, pal_swiftjudgement = { whileCooling = "" },
	hun_weaveout = { whileCooling = "hun_raptorstrike,hun_striderkick,hun_mongoosebite" },
	rog_shank = { maxEnergy = 0 }, rog_adrenalinerush = { maxEnergy = 0 }, rog_premeditation = { maxCombo = 0 }, rog_deathmark = { minCombo = 0 },
	rog_coldblood = { minCombo = 0 }, rog_ghostlystrike = { maxCombo = 0 },
	rog_preparation = { whileCooling = "" }, pri_innerfocus = { whileCooling = "" }, mag_coldsnap = { whileCooling = "" },
	wlk_baneofhavoc = { needEnemies = false }, dru_barkskin = { maxOwnHealth = 0 }, dru_shiftingpower = { maxEnergy = 0 },
	pal_divinefavor = { whileReady = "" }, mag_presenceofmind = { whileReady = "" }, hun_rapidfire = { combatDelay = 0 },
	rog_sliceanddice = { minCombo = 0 }, rog_rupture = { minCombo = 0 },
}
-- 0.8.7: Talente als Bedingung, dazu zwei Werte aus der maschinellen Gegenprüfung aller Listen
ns.TUNED_087 = {
	war_heroicstrike = { unknownSpells = "" }, rog_sliceanddice = { unknownSpells = "" }, rog_rupture = { knownSpells = "" },
	war_berserkerrage = { knownSpells = "" }, race_stoneform = { maxOwnHealth = 0 },
}
for _, def in ipairs(defs) do
	-- eine neue Installation hat die Werte schon
	if ns.TUNED_087[def.key] then
		def.defaults.tuneRevision = 2
	elseif ns.TUNED_086[def.key] then
		def.defaults.tuneRevision = 1
	end
end
