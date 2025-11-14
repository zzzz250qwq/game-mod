local tbTable = GameMain:GetMod("MagicHelper");
local tbMagic = tbTable:GetMagic("WJ_LH4");

function tbMagic:UPUPUP4()
local Count = ThingMgr.NpcList.Count
for i=0,Count - 1,1 do
	if ThingMgr.NpcList[i].Camp == CS.XiaWorld.Fight.g_emFightCamp.Enemy and ThingMgr.NpcList[i].IsDeath == true then
	if self.bind.PropertyMgr:FindModifier("WJ_Esoterica_Core") == nil then
	self.bind.PropertyMgr:AddModifier("WJ_Esoterica_Core")
	else
	self.bind.PropertyMgr:FindModifier("WJ_Esoterica_Core"):UpdateStack(1);
	end
	WorldLua:PlayEffect("Effect/gsq/Prefab/long/fx_long002_fanshi_01",ThingMgr.NpcList[i].ViewPos, 1);
	end
end
end

function tbMagic:EnableCheck(npc)
	if npc.LuaHelper:GetGongName() == "Gong_WJ" then
	return true;
	else
	return false;
	end
end

function tbMagic:TargetCheck(key, t)	
	return true;
end

function tbMagic:MagicEnter(IDs, IsThing)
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
	local Count = Map.Things:GetActiveNpcs().Count
for i=0,Count - 1,1 do
	if Map.Things:GetActiveNpcs()[i].IsDeath == true and Map.Things:GetActiveNpcs()[i].LuaHelper:GetFlag(43423) ~= 1 then
	self.bind.PropertyMgr:AddModifier("WJ_Esoterica_Core")
	WorldLua:PlayEffect("Effect/gsq/Prefab/long/fx_long002_fanshi_01",Map.Things:GetActiveNpcs()[i].ViewPos, 1);
	Map.Things:GetActiveNpcs()[i].LuaHelper:SetFlag(43423,1);
	Map.Things:GetActiveNpcs()[i]:DropSoulCrystal()
	end
end
	end
end