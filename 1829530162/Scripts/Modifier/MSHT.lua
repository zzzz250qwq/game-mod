local MSHT = GameMain:GetMod("MSHT");
local tbEvent = GameMain:GetMod("_Event");


function MSHT:OnEnter()
	tbEvent:RegisterEvent(g_emEvent.FightBodyBeHit, MSHT.OnFightBodyBeHit, "MSHT")

end


function MSHT:OnLeave()
	tbEvent:UnRegisterEvent(g_emEvent.FightBodyBeHit, "MSHT")
end

function MSHT.OnFightBodyBeHit(t,npc,obj)
	if obj[2] ~= nil then
	local from = obj[2];
if npc.PropertyMgr:FindModifier("WJ_Esoterica_B1") ~= nil or npc.PropertyMgr:FindModifier("WJ_Esoterica_B5") ~= nil then
	if npc.PropertyMgr:FindModifier("WJ_Esoterica_A24") ~= nil then
		npc.PropertyMgr:AddModifier("WJ_Esoterica_C3")
	end
end
	end
end