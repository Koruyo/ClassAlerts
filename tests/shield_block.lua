local ns=dofile("tests/shaman_import.lua")
ns.state.class="WARRIOR"
ns.setEditClass("WARRIOR")
local ready=assert(ns.alerts.war_shieldblock)
local missing=assert(ns.alerts.war_shieldblock_missing)
assert(ready.s.enabled and not missing.s.enabled)
assert(missing.def.kind=="missing" and missing.s.texture==ready.s.texture)
assert(not missing.s.needReady and not missing.s.needUsable)
assert(ns.CLASS_ALERT_GROUP[missing.key]=="buffs")
local create,filter,unit=CreateFrame
function CreateFrame(kind,...)
 local frame=create(kind,...)
 if kind=="AuraContainer" then
  function frame:AddAuraGroup(_,which,opts)
   filter=which
   assert(opts.candidateFilters.includeSpellIDs[2565])
  end
  function frame:SetUnit(value) unit=value end
 end
 return frame
end
AnchorUtil={FlowLayoutAxis={Horizontal=1}}
ns.state.containerOK=nil
local combat,spec=false,"protection"
function InCombatLockdown() return combat end
function UnitIsDeadOrGhost() return false end
ns.currentSpec=function() return spec end
missing.s.enabled=true
missing.known=true
assert(ns.flushBuild(missing,true),missing.initError)
assert(unit=="player" and filter=="HELPFUL" and not ns.showsPresent(missing))
assert(not ns.conditionMet(missing))
combat=true
assert(ns.conditionMet(missing))
spec="arms"
assert(not ns.conditionMet(missing))
assert(ready.s.enabled)
io.write("Shield Block buff checks passed\n")
