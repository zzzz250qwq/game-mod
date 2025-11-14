local MKAttack = GameMain:GetMod("MKAttack");
local tbEvent = GameMain:GetMod("_Event");

function MKAttack:OnEnter()
	tbEvent:RegisterEvent(g_emEvent.FightBodyBeHit,MKAttack.OnFightBodyBeHit, "MKAttack")

end



function MKAttack:OnLeave()
	tbEvent:UnRegisterEvent(g_emEvent.FightBodyBeHit, "MKAttack")
end



function MKAttack.OnFightBodyBeHit(t,npc,obj)
	if obj[2] ~= nil then
	local from = obj[2];
	if from.IsZombie == true then
		if from.PropertyMgr:FindModifier("WJ_Esoterica_MK_Core") ~= nil then
			npc:AddLing( - 0.005 * from.MaxLing - 150 * from.Rate)
		end
	end
	end
end