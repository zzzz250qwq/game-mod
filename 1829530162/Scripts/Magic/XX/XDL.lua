local tbTable = GameMain:GetMod("MagicHelper");
local tbMagic = tbTable:GetMagic("WJ_DL");


function tbMagic:GetLuDing()
local target = ThingMgr:FindThingByID(self.targetId);
local value1 = self.bind.PropertyMgr.Practice.AccumulativeLing;
local value2 = target.PropertyMgr.Practice.AccumulativeLing;
local value3 = self.bind:GetProperty("MaxAccumulativeLingAddV");
local value4 = target:GetProperty("MaxAccumulativeLingAddV");
local maxvalue1 = self.bind.PropertyMgr.Practice:GetMaxAccumulativeLing();
local maxvalue2 = target.PropertyMgr.Practice:GetMaxAccumulativeLing();
local num = 0.1 * target.PropertyMgr.Practice.Potential;
if value2 <= 0 then
if self.bind.LuaHelper:IsLearnedEsoteric("WJ_Esoterica_A72") == true then
if maxvalue2 <= 0 then
	return 1;
else
self.bind.PropertyMgr:SetPropertyOverwrite("MaxAccumulativeLingAddV",value3 + num)
target.PropertyMgr:SetPropertyOverwrite("MaxAccumulativeLingAddV",value4 - num)
end
else
	return 1;
end
else
self.bind.PropertyMgr.Practice.AccumulativeLing = value1 + num
target.PropertyMgr.Practice.AccumulativeLing = value2 - num
self.bind.PropertyMgr:ModifierProperty("NpcLingMaxValue",num,0,0,0);
target.PropertyMgr:ModifierProperty("NpcLingMaxValue",-num,0,0,0);
self.bind.PropertyMgr:SetPropertyOverwrite("MaxAccumulativeLingAddV",value3 + num)
target.PropertyMgr:SetPropertyOverwrite("MaxAccumulativeLingAddV",value4 - num)
end
end

function tbMagic:GetLuDingSudden()
local target = ThingMgr:FindThingByID(self.targetId);
local value1 = self.bind.PropertyMgr.Practice.AccumulativeLing;
local value2 = target.PropertyMgr.Practice.AccumulativeLing;
local value3 = self.bind:GetProperty("MaxAccumulativeLingAddV");
local value4 = target:GetProperty("MaxAccumulativeLingAddV");
local maxvalue1 = self.bind.PropertyMgr.Practice:GetMaxAccumulativeLing();
local maxvalue2 = target.PropertyMgr.Practice:GetMaxAccumulativeLing();
self.bind.PropertyMgr.Practice.AccumulativeLing = value1 + value2;
target.PropertyMgr.Practice.AccumulativeLing = 0;
self.bind.PropertyMgr:ModifierProperty("NpcLingMaxValue",value2,0,0,0);
target.PropertyMgr:ModifierProperty("NpcLingMaxValue",-value2,0,0,0);
self.bind.PropertyMgr:SetPropertyOverwrite("MaxAccumulativeLingAddV",value3 + maxvalue2);
target.PropertyMgr:SetPropertyOverwrite("MaxAccumulativeLingAddV", value4 - maxvalue2 );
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
	if t.Camp ~= CS.XiaWorld.Fight.g_emFightCamp.Player then
	if t.IsDisciple == true then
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
end

function tbMagic:MagicEnter(IDs, IsThing)
	self.targetId = IDs[0];
end

function tbMagic:MagicStep(dt, duration)
	local target = ThingMgr:FindThingByID(self.targetId);
	self:SetProgress(duration/self.magic.Param1);
	if self.bind.LuaHelper:IsLearnedEsoteric("WJ_Esoterica_A73") == true then
	return 1;
	else
local target = ThingMgr:FindThingByID(self.targetId);
local value1 = self.bind.PropertyMgr.Practice.AccumulativeLing;
local value2 = target.PropertyMgr.Practice.AccumulativeLing;
local value3 = self.bind:GetProperty("MaxAccumulativeLingAddV");
local value4 = target:GetProperty("MaxAccumulativeLingAddV");
local maxvalue1 = self.bind.PropertyMgr.Practice:GetMaxAccumulativeLing();
local maxvalue2 = target.PropertyMgr.Practice:GetMaxAccumulativeLing();
local num = 0.1 * target.PropertyMgr.Practice.Potential;
if value2 <= 0 then
if self.bind.LuaHelper:IsLearnedEsoteric("WJ_Esoterica_A72") == true then
if maxvalue2 <= 0 then
	return 1;
else
self.bind.PropertyMgr:SetPropertyOverwrite("MaxAccumulativeLingAddV",value3 + num)
target.PropertyMgr:SetPropertyOverwrite("MaxAccumulativeLingAddV",value4 - num)
end
else
	return 1;
end
else
self.bind.PropertyMgr.Practice.AccumulativeLing = value1 + num
target.PropertyMgr.Practice.AccumulativeLing = value2 - num
self.bind.PropertyMgr:ModifierProperty("NpcLingMaxValue",num,0,0,0);
target.PropertyMgr:ModifierProperty("NpcLingMaxValue",-num,0,0,0);
self.bind.PropertyMgr:SetPropertyOverwrite("MaxAccumulativeLingAddV",value3 + num)
target.PropertyMgr:SetPropertyOverwrite("MaxAccumulativeLingAddV",value4 - num)
end
	end
	if duration >=self.magic.Param1  then
		return 1;
	end
	return 0;
end

function tbMagic:MagicLeave(success)
	if success == true then		
		local target = ThingMgr:FindThingByID(self.targetId);
	if target ~= nil then
	if self.bind.LuaHelper:IsLearnedEsoteric("WJ_Esoterica_A73") == true then
local target = ThingMgr:FindThingByID(self.targetId);
local value1 = self.bind.PropertyMgr.Practice.AccumulativeLing;
local value2 = target.PropertyMgr.Practice.AccumulativeLing;
local value3 = self.bind:GetProperty("MaxAccumulativeLingAddV");
local value4 = target:GetProperty("MaxAccumulativeLingAddV");
local maxvalue1 = self.bind.PropertyMgr.Practice:GetMaxAccumulativeLing();
local maxvalue2 = target.PropertyMgr.Practice:GetMaxAccumulativeLing();
self.bind.PropertyMgr.Practice.AccumulativeLing = value1 + value2;
target.PropertyMgr.Practice.AccumulativeLing = 0;
self.bind.PropertyMgr:ModifierProperty("NpcLingMaxValue",value2,0,0,0);
target.PropertyMgr:ModifierProperty("NpcLingMaxValue",-value2,0,0,0);
self.bind.PropertyMgr:SetPropertyOverwrite("MaxAccumulativeLingAddV",value3 + maxvalue2);
target.PropertyMgr:SetPropertyOverwrite("MaxAccumulativeLingAddV", value4 - maxvalue2);
	end
		WorldLua:PlayEffect("Effect/gsq/Prefab/long/fx_long002_fanshi_01", target.ViewPos, 1);
		end
	end
end