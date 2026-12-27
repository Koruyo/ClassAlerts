-- Lua 5.1: run from the addon root (lua tests/shaman_import.lua).
-- The real addon reads/writes synthetic SavedVariables under a minimal WoW API.
local frames, popup = {}, nil
local combat = false
local function noOp() end
local function widget()
	local w = { scripts = {}, shown = true }
	frames[#frames + 1] = w
	return setmetatable(w, { __index = function(self, key)
		if key == "SetScript" then return function(_, name, fn) self.scripts[name] = fn end end
		if key == "GetScript" then return function(_, name) return self.scripts[name] end end
		if key == "SetText" then return function(_, v) self.text = v end end
		if key == "GetText" then return function() return self.text or "" end end
		if key == "IsShown" or key == "IsVisible" then return function() return self.shown end end
		if key == "Show" then return function() self.shown = true end end
		if key == "Hide" then return function() self.shown = false end end
		if key == "SetShown" then return function(_, on) self.shown = on end end
		if key == "GetWidth" or key == "GetHeight" then return function() return 800 end end
		if key == "CreateTexture" or key == "CreateFontString" or key == "CreateMaskTexture" then return widget end
		if key == "GetVerticalScrollRange" then return function() return 0 end end
		if key == "GetEffectiveScale" then return function() return 1 end end
		if key == "GetFrameLevel" then return function() return 1 end end
		if key == "GetCenter" then return function() return 400,400 end end
		if key:match("^[A-Z]") then return noOp end
	end })
end
function CreateFrame(_, name)
	local obj = widget()
	if name then _G[name] = obj end
	return obj
end
function UnitClass() return "Hunter", "HUNTER" end
function UnitRace() return "Orc", "Orc" end
function InCombatLockdown() return combat end
function GetLocale() return "enUS" end
function GetTime() return 100 end
function GetSpellInfo() return nil end
function IsPlayerSpell() return false end
function UnitExists() return false end
function UnitCanAttack() return false end
DEFAULT_CHAT_FRAME = { AddMessage = noOp }
print = noOp
UIParent, GameTooltip, Minimap = widget(), widget(), widget()
UISpecialFrames, SlashCmdList, StaticPopupDialogs = {}, {}, {}
tinsert = table.insert
function StaticPopup_Show(id, text, _, callback)
	popup = { text = text, accept = function() StaticPopupDialogs[id].OnAccept(nil, callback) end }
end
local ns = {}
for _, name in ipairs({ "Locales/Locales", "Classes", "ClassArt", "ClassArt2", "ClassAlerts", "Hotkeys", "Totems", "Supplies", "Profiles", "Studio", "ProcTools", "Options", "StudioUI" }) do
	assert(loadfile(name .. ".lua"))("ClassAlerts", ns)
end
for _, frame in ipairs(frames) do
	if frame.scripts.OnEvent then
		frame.scripts.OnEvent(frame, "PLAYER_LOGIN")
	end
end
assert(ns.db and ns.Totems.class == "HUNTER")
local p, db = ns.Profiles, ns.db
local function defKey(class)
	for _, def in ipairs(ns.ALERT_DEFS) do
		if def.class == class then return def.key end
	end
end
local hunter, shaman = defKey("HUNTER"), defKey("SHAMAN")
assert(hunter and shaman)
local baseline = {
	hunter = db.alerts[hunter], legacy = { title = "legacy", key = "custom3", kind = "active", unit = "player" },
	hunterCustom = { title = "hunter", class = "HUNTER", key = "custom1", kind = "active", unit = "player" },
	supplies = db.supplies, font = db.font, bar = db.classBars.HUNTER,
	collision = { alerts = { [hunter] = { size = 333 } } },
}
baseline.hunter.size, baseline.hunter.layer = 317, 41
-- Even a dangling cooldown rule on a different class must reserve its old ID.
baseline.hunter.whileCooling = "custom4"
baseline.bar.cdSpells, baseline.font.timerSize = "Hunter's Mark", 27
db.fadeOut, db.hotkeys = 11, true
db.alerts.custom1, db.alerts.custom3, db.alerts.custom8 = { size = 300 }, { size = 301 }, { size = 302 }
db.custom = { baseline.hunterCustom, baseline.legacy,
	{ title = "old shaman", class = "SHAMAN", key = "custom8", kind = "active", unit = "player" } }
db.profiles = { collision = baseline.collision }
-- Materialize the custom runtime objects through the actual list rebuild.
assert(ns.setEditClass("SHAMAN"))
assert(ns.setEditClass(nil))
local hunterLayer = db.alerts[hunter].layer
local shamanSettings = { [shaman] = { size = 177 }, [hunter] = { size = 99 },
	custom1 = { size = 155 }, custom2 = { placeLike = "custom1", yieldTo = "custom1", behind = shaman .. ",custom1",
		whileReady = "custom1", whileCooling = "custom1", pauseAfter = "custom1,custom99",
		shotSince = "custom1", useSince = "custom1" } }
ShamanAlertsDB = {
	alerts = shamanSettings,
	custom = {
		{ key = "custom1", title = "incoming one", kind = "active", unit = "player" },
		{ key = "custom2", title = "incoming two", kind = "ready", unit = "player" },
	},
	totems = { cdSpells = "Grounding Totem" }, font = { timerSize = 9 },
	fadeOut = 2, hotkeys = false, supplies = { enabled = false },
	profiles = { collision = { alerts = {} }, migrated = { alerts = { [shaman] = { size = 188 } } } },
}
local function preserve()
	assert(db.alerts[hunter] == baseline.hunter and db.alerts[hunter].size == 317 and db.alerts[hunter].layer == hunterLayer)
	assert(db.custom[1] == baseline.hunterCustom and db.custom[2] == baseline.legacy)
	assert(db.alerts.custom1.size == 300 and db.alerts.custom3.size == 301)
	assert(db.classBars.HUNTER == baseline.bar and baseline.bar.cdSpells == "Hunter's Mark")
	assert(db.supplies == baseline.supplies and db.font == baseline.font and db.font.timerSize == 27)
	assert(db.hotkeys == true and db.fadeOut == 11 and db.profiles.collision == baseline.collision)
end
local function verifyImported()
	preserve()
	assert(#db.custom == 4 and db.custom[3].title == "incoming one" and db.custom[3].class == "SHAMAN")
	assert(db.custom[3].key ~= "custom1" and db.custom[3].key ~= "custom2" and db.custom[3].key ~= "custom3")
	assert(db.custom[4].key == "custom2" and db.alerts.custom2.placeLike == db.custom[3].key)
	assert(db.alerts.custom2.yieldTo == db.custom[3].key and db.alerts.custom2.behind == shaman .. "," .. db.custom[3].key)
	assert(db.custom[3].key ~= "custom4" and db.alerts[hunter].whileCooling == "custom4")
	for _, field in ipairs({ "whileReady", "whileCooling", "pauseAfter", "shotSince", "useSince" }) do
		assert(db.alerts.custom2[field] == db.custom[3].key, "wrong target for " .. field)
	end
	assert(db.alerts[shaman].size == 177 and db.alerts.custom8 == nil)
	assert(db.totems.cdSpells == "Grounding Totem" and db.profiles.migrated.class == "SHAMAN")
end

-- Slash path: dismiss once, then accept; neither the request nor a combat
-- rejection may apply the snapshot.
SlashCmdList.CLASSALERTS("import shamanalerts")
assert(popup and popup.text == p.SHAMAN_CONFIRM and db.custom[3].title == "old shaman")
popup = nil
SlashCmdList.CLASSALERTS("import sha")
combat = true
popup.accept()
combat = false
assert(db.custom[3].title == "old shaman")
SlashCmdList.CLASSALERTS("import shamanalerts")
popup.accept()
verifyImported()
local remappedId = db.custom[3].key

-- Undo is scoped to the shaman even when the current character is a hunter.
assert(p.UndoInfo())
combat = true
assert(not p.Undo() and p.UndoInfo())
combat = false
assert(not p.Import("invalid") and p.Undo())
preserve()
assert(not p.UndoInfo() and db.custom[3].title == "old shaman")
assert(db.profiles.migrated and db.profiles.collision == baseline.collision)
assert(p.ImportShamanAlerts())
verifyImported()

-- The real Profiles button must ask first and share the scoped path.
ns.ShowOptionsPage("profiles")
local button
for _, frame in ipairs(frames) do
	if frame.fromShamanAlerts then button = frame end
end
assert(button and button.scripts.OnClick)
db.alerts[shaman].size = 19
popup = nil
button.scripts.OnClick(button)
assert(popup and popup.text == p.SHAMAN_CONFIRM and db.alerts[shaman].size == 19)
popup.accept()
verifyImported()
assert(db.custom[3].key == remappedId)

-- Legacy saved Shaman profile and pasted Shaman export are class-scoped too.
assert(p.Load("migrated"))
preserve()
assert(db.alerts[shaman].size == 188)
local parts = {}
p.internals.serialize({ alerts = shamanSettings, custom = ShamanAlertsDB.custom, totems = ShamanAlertsDB.totems }, parts)
assert(p.Import(p.internals.PREFIX .. p.internals.encode64(table.concat(parts))))
verifyImported()

-- At capacity, leave both incoming and existing settings alone.
local before = db.alerts[shaman]
for i = 100, 135 do
	local key = "custom" .. i
	db.custom[#db.custom + 1] = { key = key, kind = "active", unit = "player", class = "HUNTER" }
	db.alerts[key] = {}
end
ShamanAlertsDB.custom[3] = { key = "custom9", kind = "active", unit = "player" }
local ok = p.ImportShamanAlerts()
assert(not ok and db.alerts[shaman] == before and #db.custom == 40)
preserve()

-- An ordinary, explicitly class-tagged ClassAlerts export remains a full
-- restore. This also distinguishes a ClassAlerts Shaman export from legacy SHA.
assert(ns.setEditClass("SHAMAN"))
local parts = {}
p.internals.serialize({ class = "SHAMAN", alerts = { [shaman] = { size = 178 }, [hunter] = { size = 205 } } }, parts)
assert(p.Import(p.internals.PREFIX .. p.internals.encode64(table.concat(parts))))
assert(db.alerts[hunter].size == 205 and db.alerts[shaman].size == 178 and #db.custom == 0)
io.write("Shaman migration checks passed (slash, Profiles button, pasted export, saved profile, combat, and capacity)\n")

return ns, frames
