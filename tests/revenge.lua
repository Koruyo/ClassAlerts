-- Simulate a localized spellbook that resolves the spell name to rank one.
local ns=dofile("tests/shaman_import.lua")
ns.state.class="WARRIOR"
ns.setEditClass("WARRIOR")
local a=assert(ns.alerts.war_revenge)
local I=ns.internals
local usable,near,cooling,combat=false,true,false,false
local rank=25288
function UnitExists(u) return u=="target" or u=="player" end
function UnitIsDeadOrGhost() return false end
function UnitCanAttack() return true end
function InCombatLockdown() return combat end
function IsPlayerSpell(id) return id==6572 or id==rank end
C_Spell={
 GetSpellInfo=function(name)
  if name=="Revenge" or name=="Rache" then return {spellID=6572} end
 end,
 IsSpellUsable=function(id) return id==rank and usable,false end,
 IsSpellInRange=function(id) return id==rank and near end,
 GetSpellCooldown=function(id) return {isActive=cooling or id~=rank,isOnGCD=false} end,
}
a.known,a.readySpell=nil,nil
assert(I.readySpell(a)==rank,"wrong learned rank")
local previous="war_overpower,war_whirlwind,war_mortalstrike,war_spearingstrike,war_execute"
for _,manual in ipairs({true,false}) do
 local old={orderRevision=2,behind=previous,manualBehind=manual}
 I.upgradeSettings(a.def,old)
 assert(old.behind==(manual and previous or ""))
end
assert(a.def.defaults.behind=="")
a.s.behind,a.s.lead="",0
assert(ns.flushBuild(a,true),a.initError)
combat=true
local function check(want)
 ns.updateConditions()
 assert(not a.runError,a.runError)
 assert((not not a.current.visuals[1]:IsShown())==want,"wrong Revenge display")
end
check(false)
usable=true;check(true)
near=false;check(false)
near=true;cooling=true;check(false)
cooling=false;check(true)
usable=false;check(false)
rank=11601;a.readySpell=nil;usable=true;check(true)
C_Spell.IsSpellUsable=function(id) return type(id)=="string",false end
check(false)
C_Spell.IsSpellUsable=function(id) if type(id)=="string" then return true,false end end
check(true)
C_Spell.IsSpellUsable=function() return nil end
check(false)
a.s.needUsable=false
check(true)
io.write("Revenge checks passed\n")
