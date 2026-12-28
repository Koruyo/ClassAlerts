-- Run from the addon root. Simulate conflicting name and spell-ID answers.
local ns=dofile("tests/shaman_import.lua")
local I=ns.internals
local known,byName,usable={},nil,false
local rangeID,cooldownID
function IsPlayerSpell(id) return known[id]==true end
C_Spell={
 GetSpellInfo=function(name) if byName then return {spellID=byName} end end,
 IsSpellUsable=function(id)
  if type(id)=="number" then return usable,false end
  return not usable,false
 end,
 IsSpellInRange=function(id) rangeID=id;return true end,
 GetSpellCooldown=function(id) cooldownID=id;return {isActive=false,isOnGCD=false} end,
}
local profile=ns.Profiles.Export()
local total,multi,strict=0,0,0
for _,def in ipairs(ns.ALERT_DEFS) do
 if def.kind=="ready" and not def.items then
  local s=ns.Studio.Copy(def.defaults)
  local a={def=def,s=s,key=def.key}
  local ids={}
  for id in pairs(s.spellIDs) do ids[#ids+1]=id end
  table.sort(ids)
  total=total+1
  if #ids>1 then multi=multi+1 end
  if def.strictUsable then strict=strict+1 end
  for _,id in ipairs(ids) do
   known,byName={[id]=true},ids[1]
   a.readySpell=nil
   assert(I.readySpell(a)==id,def.key.." wrong learned ID "..id)
   assert(I.spellInRange(a) and rangeID==id,def.key)
   assert(I.spellReady(a) and cooldownID==id,def.key)
   usable=true
   assert(I.spellUsable(a)==true,def.key.." missed usable ID")
   usable=false
   if def.strictUsable then assert(I.spellUsable(a)==false,def.key.." false positive") end
   assert(ns.Studio.FromAlert(a).rules[1].id==id,def.key.." editor chose another rank")
  end
 end
end
assert(ns.Profiles.Export()==profile,"reading spells changed a profile")
io.write(("Checked %d spells, %d multi-ID, %d strict\n"):format(total,multi,strict))
-- Fallback APIs, non-numeric order, user exclusions and stale cache.
local a={def={kind="ready",strictUsable=true,learnNames={"Test"},defaults={},rankOrder={300,200,100}},
 s={spellIDs={[300]=true,[200]=true,[100]=true},blockedIDs={}},key="test"}
local learned=IsPlayerSpell
IsPlayerSpell=nil
IsSpellKnown=nil
C_SpellBook={IsSpellKnown=learned}
known,byName={[300]=true,[200]=true,[100]=true},300
assert(I.readySpell(a)==100)
assert(ns.removeSpellID(a,100))
assert(I.readySpell(a)==200)
C_Spell.GetSpellSubtext=function(id) return id==300 and "Rang 10" or "Rang 9" end
a.readySpell=nil
assert(I.readySpell(a)==300)
C_Spell.GetSpellSubtext=nil
C_Spell.IsSpellUsable=function(id) return type(id)=="string",true end
assert(I.spellUsable(a)==false)
C_Spell.IsSpellUsable=function(id) if type(id)=="string" then return true,false end end
assert(I.spellUsable(a)==true)
C_Spell.IsSpellUsable=function() return nil end
assert(I.spellUsable(a)==nil)
known,byName={},100
a.readySpell=nil
assert(I.readySpell(a)==nil,"blocked ID reappeared via name")
assert(ns.Profiles.Export()==profile)
-- An unmodified automatic priority must not hide a reaction window.
ns.state.class="HUNTER"
ns.setEditClass("HUNTER")
local bite=assert(ns.alerts.hun_mongoosebite)
local raptor=assert(ns.alerts.hun_raptorstrike)
local auto=bite.s.behind
assert(auto:find("hun_raptorstrike",1,true))
function UnitExists(u) return u=="target" or u=="player" end
function UnitCanAttack() return true end
function UnitIsDeadOrGhost() return false end
C_Spell.IsSpellUsable=function() return true,false end
byName=nil
for _,a in ipairs({raptor,bite}) do
 a.known=true
 a.readySpell=next(a.s.spellIDs)
 assert(ns.flushBuild(a,true),a.initError)
end
ns.db.behindAlpha=0
ns.updateConditions()
assert(bite.current.visuals[1]:IsShown() and bite.s.behind==auto)
bite.s.manualBehind=true
ns.updateConditions()
assert(not bite.current.visuals[1]:IsShown() and bite.s.behind==auto)
bite.s.manualBehind=false
bite.s.behind="hun_raptorstrike"
ns.updateConditions()
assert(not bite.current.visuals[1]:IsShown())
io.write("Manual and automatic priority checks passed\n")

known={[3599]=true}
C_Spell.IsSpellUsable=function(id) return false,id==3599 end
assert(ns.fireTotemAffordable()==false,"spellbook-only totem lookup")
assert(ns.anyKnown("3599"))
