local RMLR = GameMain:GetMod("RMLR");
local tbEvent = GameMain:GetMod("_Event");

function RMLR:OnEnter()
	tbEvent:RegisterEvent(g_emEvent.FightBodyBeHit, RMLR.OnFightBodyBeHit, "RMLR")

end



function RMLR:OnLeave()
	tbEvent:UnRegisterEvent(g_emEvent.FightBodyBeHit, "RMLR")
end



function RMLR.OnFightBodyBeHit(t,npc,obj)
	if obj[2] ~= nil then
	local from = obj[2];
if from.PropertyMgr:FindModifier("WJ_Esoterica_B1") ~= nil or from.PropertyMgr:FindModifier("WJ_Esoterica_B5") ~= nil then
	if from.PropertyMgr:FindModifier("WJ_Esoterica_A20") ~= nil then
		npc.PropertyMgr:AddModifier("WJ_Esoterica_C1")
	end
end
	end
end