local tbTable = GameMain:GetMod("MagicHelper");
local tbMagic = tbTable:GetMagic("WJ_MKTJ");

function tbMagic:Init()
end

function tbMagic:EnableCheck(npc)
	if npc.LuaHelper:GetGongName() == "Gong_WJ" then
	return true;
	else
	return false;
	end
end

function tbMagic:TargetCheck(key, t)	
	if t == nil or t.ThingType ~= CS.XiaWorld.g_emThingType.Npc then
		return false;
	end
	if t.Race.RaceType == CS.XiaWorld.g_emNpcRaceType.Animal then
		return false;
	end
	if t.ThingType == CS.XiaWorld.g_emThingType.Npc then
	if t.Camp == CS.XiaWorld.Fight.g_emFightCamp.Player and t.IsZombie == true then
	local id = t.ID;
	local skill1 = GameMain:GetMod("WJMK_Save"):GetTable(id)["Skill"]["Skill1"]
	local skill2 = GameMain:GetMod("WJMK_Save"):GetTable(id)["Skill"]["Skill2"]
	local skill3 = GameMain:GetMod("WJMK_Save"):GetTable(id)["Skill"]["Skill3"]
	local skill4 = GameMain:GetMod("WJMK_Save"):GetTable(id)["Skill"]["Skill4"]
	if skill1 == 0 or skill2 == 0 or skill3 == 0 or skill4 == 0 then
	if self.bind.PropertyMgr:FindModifier("WJ_Esoterica_Core") ~= nil then
	if self.bind.PropertyMgr:FindModifier("WJ_Esoterica_Core").Stack >= 15 then
		return true;
	else
		return false;
	end
	else
		return false;
	end
	else
		return false;
	end
	else
		return false;
	end
	else
		return false;
	end
end

function tbMagic:MagicEnter(IDs, IsThing)
	self.targetId = IDs[0];
end

function tbMagic:MagicStep(dt, duration)	
	self:SetProgress(duration/self.magic.Param1);
	if duration >=self.magic.Param1  then
		return 1;	
	end
	return 0;
end

function tbMagic:MagicLeave(success)
	if success == true then
		local target = ThingMgr:FindThingByID(self.targetId);
		if target ~= nil then
		world:SetRandomSeed();
		local id = target.ID;
		local rate = target.LuaHelper:RandomInt(1,10)
		local skill = GameMain:GetMod("WJMK_Save"):GetTable(id)["Skill"]
		local skill1 = skill["Skill1"]
		local skill2 = skill["Skill2"]
		local skill3 = skill["Skill3"]
		local skill4 = skill["Skill4"]

		if self.bind.LuaHelper:IsLearnedEsoteric("WJ_Esoterica_A110") == true then

		if skill1 == 0 then
			if target.PropertyMgr:FindModifier("WJ_Esoterica_MK_"..rate) == nil then
			GameMain:GetMod("WJMK_Save"):GetTable(id)["Skill"]["Skill1"] = rate;
			target.PropertyMgr:AddModifier("WJ_Esoterica_MK_"..rate);
			self.bind.PropertyMgr:FindModifier("WJ_Esoterica_Core"):UpdateStack(-15)
			WorldLua:PlayEffect("Effect/gsq/Prefab/Soul_Win", target.ViewPos, 5);
			end
		end

		if skill2 == 0 then
			if target.PropertyMgr:FindModifier("WJ_Esoterica_MK_"..rate) == nil then
			GameMain:GetMod("WJMK_Save"):GetTable(id)["Skill"]["Skill2"] = rate;
			target.PropertyMgr:AddModifier("WJ_Esoterica_MK_"..rate);
			self.bind.PropertyMgr:FindModifier("WJ_Esoterica_Core"):UpdateStack(-15)
			WorldLua:PlayEffect("Effect/gsq/Prefab/Soul_Win", target.ViewPos, 5);
			end
		end

		if skill3 == 0 then
			if target.PropertyMgr:FindModifier("WJ_Esoterica_MK_"..rate) == nil then
			GameMain:GetMod("WJMK_Save"):GetTable(id)["Skill"]["Skill3"] = rate;
			target.PropertyMgr:AddModifier("WJ_Esoterica_MK_"..rate);
			self.bind.PropertyMgr:FindModifier("WJ_Esoterica_Core"):UpdateStack(-15)
			WorldLua:PlayEffect("Effect/gsq/Prefab/Soul_Win", target.ViewPos, 5);
			end
		end

		if skill4 == 0 then
			if target.PropertyMgr:FindModifier("WJ_Esoterica_MK_"..rate) == nil then
			GameMain:GetMod("WJMK_Save"):GetTable(id)["Skill"]["Skill4"] = rate;
			target.PropertyMgr:AddModifier("WJ_Esoterica_MK_"..rate);
			self.bind.PropertyMgr:FindModifier("WJ_Esoterica_Core"):UpdateStack(-15)
			WorldLua:PlayEffect("Effect/gsq/Prefab/Soul_Win", target.ViewPos, 5);
			end
		end

		elseif self.bind.LuaHelper:IsLearnedEsoteric("WJ_Esoterica_A109") == true then

		if skill1 == 0 then
			if target.PropertyMgr:FindModifier("WJ_Esoterica_MK_"..rate) == nil then
			GameMain:GetMod("WJMK_Save"):GetTable(id)["Skill"]["Skill1"] = rate;
			target.PropertyMgr:AddModifier("WJ_Esoterica_MK_"..rate);
			self.bind.PropertyMgr:FindModifier("WJ_Esoterica_Core"):UpdateStack(-15)
			WorldLua:PlayEffect("Effect/gsq/Prefab/Soul_Win", target.ViewPos, 5);
			end
		end

		if skill2 == 0 then
			if target.PropertyMgr:FindModifier("WJ_Esoterica_MK_"..rate) == nil then
			GameMain:GetMod("WJMK_Save"):GetTable(id)["Skill"]["Skill2"] = rate;
			target.PropertyMgr:AddModifier("WJ_Esoterica_MK_"..rate);
			self.bind.PropertyMgr:FindModifier("WJ_Esoterica_Core"):UpdateStack(-15)
			WorldLua:PlayEffect("Effect/gsq/Prefab/Soul_Win", target.ViewPos, 5);
			end
		end

		if skill3 == 0 then
			if target.PropertyMgr:FindModifier("WJ_Esoterica_MK_"..rate) == nil then
			GameMain:GetMod("WJMK_Save"):GetTable(id)["Skill"]["Skill3"] = rate;
			target.PropertyMgr:AddModifier("WJ_Esoterica_MK_"..rate);
			self.bind.PropertyMgr:FindModifier("WJ_Esoterica_Core"):UpdateStack(-15)
			WorldLua:PlayEffect("Effect/gsq/Prefab/Soul_Win", target.ViewPos, 5);
			end
		end

		elseif self.bind.LuaHelper:IsLearnedEsoteric("WJ_Esoterica_A108") == true then

		if skill1 == 0 then
			if target.PropertyMgr:FindModifier("WJ_Esoterica_MK_"..rate) == nil then
			GameMain:GetMod("WJMK_Save"):GetTable(id)["Skill"]["Skill1"] = rate;
			target.PropertyMgr:AddModifier("WJ_Esoterica_MK_"..rate);
			self.bind.PropertyMgr:FindModifier("WJ_Esoterica_Core"):UpdateStack(-15)
			WorldLua:PlayEffect("Effect/gsq/Prefab/Soul_Win", target.ViewPos, 5);
			end
		end

		if skill2 == 0 then
			if target.PropertyMgr:FindModifier("WJ_Esoterica_MK_"..rate) == nil then
			GameMain:GetMod("WJMK_Save"):GetTable(id)["Skill"]["Skill2"] = rate;
			target.PropertyMgr:AddModifier("WJ_Esoterica_MK_"..rate);
			self.bind.PropertyMgr:FindModifier("WJ_Esoterica_Core"):UpdateStack(-15)
			WorldLua:PlayEffect("Effect/gsq/Prefab/Soul_Win", target.ViewPos, 5);
			end
		end

		else

		if skill1 == 0 then
			if target.PropertyMgr:FindModifier("WJ_Esoterica_MK_"..rate) == nil then
			GameMain:GetMod("WJMK_Save"):GetTable(id)["Skill"]["Skill1"] = rate;
			target.PropertyMgr:AddModifier("WJ_Esoterica_MK_"..rate);
			self.bind.PropertyMgr:FindModifier("WJ_Esoterica_Core"):UpdateStack(-15)
			WorldLua:PlayEffect("Effect/gsq/Prefab/Soul_Win", target.ViewPos, 5);
			end
		end

		end
		GameMain:GetMod("WJMK_Save"):MKSetDesc(id)
		end
	end
end