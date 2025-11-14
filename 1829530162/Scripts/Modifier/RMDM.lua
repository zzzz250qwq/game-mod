local RMDM = GameMain:GetMod("RMDM");
local tbEvent = GameMain:GetMod("_Event");

function RMDM:OnEnter()
	tbEvent:RegisterEvent(g_emEvent.FightBodyBeHit, RMDM.OnFightBodyBeHit, "RMDM")

end



function RMDM:OnLeave()
	tbEvent:UnRegisterEvent(g_emEvent.FightBodyBeHit, "RMDM")
end



function RMDM.OnFightBodyBeHit(t,npc,obj)
	if obj[2] ~= nil then
	local from = obj[2];
if from.PropertyMgr:FindModifier("WJ_Esoterica_B1") ~= nil or from.PropertyMgr:FindModifier("WJ_Esoterica_B5") ~= nil then
	if from.PropertyMgr:FindModifier("WJ_Esoterica_A21") ~= nil then
		npc:AddMaxAge(-5)
	end
end
	end
end