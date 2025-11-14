local tbTable = GameMain:GetMod("MagicHelper");
local tbMagic = tbTable:GetMagic("WJ_MKSX");
local mklevel = 0;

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
	if t.Camp == CS.XiaWorld.Fight.g_emFightCamp.Player and t.IsZombie == true and t.IsDisciple == true then
	if self.bind.PropertyMgr:FindModifier("WJ_Esoterica_Core") ~= nil then
	local id = t.ID;
	local level = GameMain:GetMod("WJMK_Save"):GetTable(id)["Level"]
	if self.bind.LuaHelper:IsLearnedEsoteric("WJ_Esoterica_A107") == true then
	mklevel = 10;
	elseif self.bind.LuaHelper:IsLearnedEsoteric("WJ_Esoterica_A106") == true then
	mklevel = 8;
	elseif self.bind.LuaHelper:IsLearnedEsoteric("WJ_Esoterica_A105") == true then
	mklevel = 6;
	elseif self.bind.LuaHelper:IsLearnedEsoteric("WJ_Esoterica_A104") == true then
	mklevel = 4;
	elseif self.bind.LuaHelper:IsLearnedEsoteric("WJ_Esoterica_A99") == true then
	mklevel = 2;
	else
	end
	if self.bind.PropertyMgr:FindModifier("WJ_Esoterica_Core").Stack >= 5 * level and level < mklevel then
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
		local id = target.ID;
		local level = GameMain:GetMod("WJMK_Save"):GetTable(id)["Level"]
		if target.PropertyMgr:FindModifier("WJ_Esoterica_MK_Core") ~= nil then
		local scale = target.PropertyMgr:FindModifier("WJ_Esoterica_MK_Core").Scale
		local count = target.PropertyMgr:FindModifier("WJ_Esoterica_MK_Core").Stack
		target.PropertyMgr:RemoveModifier("WJ_Esoterica_MK_Core");
		target.PropertyMgr:AddModifier("WJ_Esoterica_MK_Core",scale + 1.1 * level ,false,count);
		end
		WorldLua:PlayEffect("Effect/gsq/Prefab/Soul_Win", target.ViewPos, 5);
		GameMain:GetMod("WJMK_Save"):GetTable(id)["Level"] = level + 1;
		GameMain:GetMod("WJMK_Save"):MKSetDesc(id)
		self.bind.PropertyMgr:FindModifier("WJ_Esoterica_Core"):UpdateStack(- 5 * level )
		end
	end
end