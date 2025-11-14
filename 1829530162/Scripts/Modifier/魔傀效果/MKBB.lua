local MKBB = GameMain:GetMod("MKBB");
local tbEvent = GameMain:GetMod("_Event");

function MKBB:OnEnter()
	tbEvent:RegisterEvent(g_emEvent.FightBodyBeHit, MKBB.OnFightBodyBeHit, "MKBB")

end



function MKBB:OnLeave()
	tbEvent:UnRegisterEvent(g_emEvent.FightBodyBeHit, "MKBB")
end



function MKBB.OnFightBodyBeHit(t,npc,obj)
	if obj[2] ~= nil and npc ~= nil then
	local from = obj[2];
		if from.IsZombie == true then

	if from.PropertyMgr:FindModifier("WJ_Esoterica_MK_1") ~= nil then
		from:AddLing( 0.05 * npc.MaxLing)
	end

	if from.PropertyMgr:FindModifier("WJ_Esoterica_MK_2") ~= nil then
		npc:AddLing( - 0.03 * from.MaxLing)
	end

	if from.PropertyMgr:FindModifier("WJ_Esoterica_MK_3") ~= nil then
		world:SetRandomSeed();
		local rate = from.LuaHelper:RandomInt(0,100)
		if rate <= 30 then
		npc:LeaveFlying()
		end
	end

	if npc.PropertyMgr:FindModifier("WJ_Esoterica_MK_6") ~= nil then
		from:AddLing( 0.005 * from.MaxLing )
	end

	if from.PropertyMgr:FindModifier("WJ_Esoterica_MK_7") ~= nil then
		Map:StrikePoint(npc.Key,0.0005 * from.Rate * from.MaxLing  , 0.1 )
	end

	if from.PropertyMgr:FindModifier("WJ_Esoterica_MK_8") ~= nil then
		WorldLua:PlayEffect("Effect/A/Prefabs/Pillar Blast/FirePillarBlast", npc.ViewPos, 1)
		npc:AddLing( - 0.003 * from.MaxLing  * from.Rate )
	end

	if from.PropertyMgr:FindModifier("WJ_Esoterica_MK_9") ~= nil then
		WorldLua:PlayEffect("Effect/A/Prefabs/Pillar Blast/FrostPillarBlast", npc.ViewPos, 1)
		npc:AddLing( - 0.003 * from.MaxLing  * from.Rate)
	end

	if from.PropertyMgr:FindModifier("WJ_Esoterica_MK_10") ~= nil then
		world:SetRandomSeed();
		local rate = from.LuaHelper:RandomInt(0,100)
		if rate >= 70 then
		WorldLua:PlayEffect("Effect/A/Prefabs/Pillar Blast/FrostPillarBlast", npc.ViewPos, 1)
		npc:AddLing( - 0.008 * from.MaxLing  * from.Rate)
		end
	end

		end
	end
end