local tbTable = GameMain:GetMod("MagicHelper");
local tbMagic = tbTable:GetMagic("WJ_LH1");

function tbMagic:UPUPUP1()
	if self.bind.PropertyMgr:FindModifier("WJ_Esoterica_Core") == nil then
	self.bind.PropertyMgr:AddModifier("WJ_Esoterica_Core")
	else
	self.bind.PropertyMgr:FindModifier("WJ_Esoterica_Core"):UpdateStack(1);
	end
	WorldLua:PlayEffect("Effect/gsq/Prefab/long/fx_long002_fanshi_01", target.ViewPos, 1);
	target.Equip:UnEquipAll()
	ThingMgr:RemoveThing(target)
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
	if t.IsDeath == true and t.LuaHelper:GetFlag(43423) ~= 1 then
		return true;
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
	local target = ThingMgr:FindThingByID(self.targetId);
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
	self.bind.PropertyMgr:AddModifier("WJ_Esoterica_Core")
	WorldLua:PlayEffect("Effect/gsq/Prefab/long/fx_long002_fanshi_01", target.ViewPos, 1);
	target.LuaHelper:SetFlag(43423,1);
	target:DropSoulCrystal()
		end
	end
end