local MSGJ = GameMain:GetMod("MSGJ");
local tbEvent = GameMain:GetMod("_Event");

function MSGJ:OnEnter()
	tbEvent:RegisterEvent(g_emEvent.FightBodyBeHit, MSGJ.OnFightBodyBeHit, "MSGJ")

end



function MSGJ:OnLeave()
	tbEvent:UnRegisterEvent(g_emEvent.FightBodyBeHit, "MSGJ")
end



function MSGJ.OnFightBodyBeHit(t,npc,obj)
	if obj[2] ~= nil and npc ~= nil then
		local from = obj[2];
		if from.LuaHelper:GetGongName() == "Gong_WJ" then
			if from.PropertyMgr:FindModifier("WJ_Esoterica_B5") ~= nil then
				world:SetRandomSeed()
				local rate  = from.LuaHelper:RandomInt(0,100)
				if rate >= 90 then
				if from.Key ~= npc.Key then
				Map:StrikePoint(npc.Key,0.0005 * from.PropertyMgr.Practice.GoldLing * from.MaxLing  , 0.1 )
				end
				elseif rate >= 80 then
				world:FlyLineEffect(from.Pos, npc.Pos ,2,
				function(p)
				WorldLua:PlayEffect("Effect/A/Prefabs/Pillar Blast/FirePillarBlast",npc.Pos, 3);
				end, "#DC143C80", nil, nil, "Effect/A/Prefabs/Projectiles/Fire/FireProjectileSmall");
				npc:AddLing( - from.MaxLing * 0.01 )
				elseif rate  >= 70 then
				world:FlyLineEffect(from.Pos, npc.Pos ,2,
				function(p)
				WorldLua:PlayEffect("Effect/A/Prefabs/Muzzleflash/Normal/FrostMuzzleNormal",npc.Pos, 3);
				end, "#DC143C80", nil, nil, "Effect/A/Prefabs/Projectiles/Frost/FrostProjectileSmall");
				npc:AddLing( - from.MaxLing * 0.005 )
				elseif rate >= 60 then
				world:FlyLineEffect(from.Pos, npc.Pos ,2,
				function(p)
				WorldLua:PlayEffect("Effect/A/Prefabs/Muzzleflash/Normal/StormMuzzleNormal",npc.Pos, 3);
				end, "#DC143C80", nil, nil, "Effect/A/Prefabs/Projectiles/Storm/StormProjectileNormal");
				npc:AddLing( - from.MaxLing * 0.01 )
				elseif rate >= 50 then
				world:FlyLineEffect(from.Pos, npc.Pos ,8,
				function(p)
				WorldLua:PlayEffect("Effect/A/Prefabs/Pillar Blast/LifePillarBlast",npc.Pos, 3);
				end, "#DC143C80", nil, nil, "Effect/A/Prefabs/Projectiles/Life/LifeProjectileNormal");
				npc:AddLing( - from.MaxLing * 0.01 )
				elseif rate >= 40 then
				local Count = ThingMgr.NpcList.Count
				for i = 0,Count-1,1 do
				if ThingMgr.NpcList[i].Camp == CS.XiaWorld.Fight.g_emFightCamp.Enemy then
				world:FlyLineEffect(ThingMgr.NpcList[i].Pos, from.Pos ,1,
				function(p)
				ThingMgr.NpcList[i]:AddLing( - 0.05 * ThingMgr.NpcList[i].MaxLing )
				from:AddLing( 0.05 * ThingMgr.NpcList[i].MaxLing )
				world:FlyLineEffect(from.Pos, ThingMgr.NpcList[i].Pos ,2,
				function(p)
				Map:StrikePoint(ThingMgr.NpcList[i].Key,0.0005 * from.PropertyMgr.Practice.GoldLing * from.MaxLing  , 0.1 )
				WorldLua:PlayEffect("Effect/A/Prefabs/Pillar Blast/ShadowPillarBlast",from.Pos, 1);
				end, "#DC143C80", nil, nil, "Effect/A/Prefabs/Projectiles/Shadow/ShadowProjectileNormal");
				end, "#DC143C80", nil, nil, "Effect/A/Prefabs/Projectiles/Water/WaterProjectileTiny");
				end
				end
				elseif rate >= 30 then
				local Count = ThingMgr.NpcList.Count
				for i = 0,Count-1,1 do
				if ThingMgr.NpcList[i].Camp == CS.XiaWorld.Fight.g_emFightCamp.Enemy then
				world:FlyLineEffect(from.Pos, ThingMgr.NpcList[i].Pos ,1,
				function(p)
				ThingMgr.NpcList[i]:AddLing( - 0.03 * from.MaxLing )
				ThingMgr.NpcList[i]:AddMaxAge( - 0.02 * ThingMgr.NpcList[i].MaxAge )
				WorldLua:PlayEffect("Effect/A/Prefabs/Projectiles/Shadow/ShadowImpactNormal",ThingMgr.NpcList[i].Pos, 1);
				end, "#DC143C80", nil, nil, "Effect/A/Prefabs/Projectiles/Water/WaterProjectileTiny");
				end
				end
				else
				end
			end
		end
	end
end