local MYFT = GameMain:GetMod("MYFT");
local tbEvent = GameMain:GetMod("_Event");

function MYFT:OnEnter()
	tbEvent:RegisterEvent(g_emEvent.FightBodyBeHit, MYFT.OnFightBodyBeHit, "MYFT")

end


function MYFT:OnLeave()
	tbEvent:UnRegisterEvent(g_emEvent.FightBodyBeHit, "MYFT")
end

function MYFT.OnFightBodyBeHit(t,npc,obj)
	if obj[2] ~= nil then
	local from = obj[2];
if npc.PropertyMgr:FindModifier("WJ_Esoterica_B1") ~= nil or npc.PropertyMgr:FindModifier("WJ_Esoterica_B5") ~= nil then
	if npc.PropertyMgr:FindModifier("WJ_Esoterica_A23") ~= nil then
		from.PropertyMgr:AddModifier("WJ_Esoterica_C2")
	end
end
	end
end