local tbTable = GameMain:GetMod("MagicHelper");
local tbMagic = tbTable:GetMagic("WJ_SD");
local rate = 0.055;

function tbMagic:AddLuDing()
local value = self.bind.PropertyMgr.Practice.AccumulativeLing;
local maxvalue = self.bind.PropertyMgr.Practice:GetMaxAccumulativeLing()
if self.bind.LuaHelper:IsLearnedEsoteric("WJ_Esoterica_A52") == true then
rate = 0.02;
end
local num = rate * self.bind.PropertyMgr.Practice.Potential;
if value >= maxvalue or self.bind.MaxAge <= rate then
return 1;
else
self.bind:AddMaxAge(-rate);
self.bind.PropertyMgr:ModifierProperty("NpcLingMaxValue",num,0,0,0);
self.bind.PropertyMgr.Practice.AccumulativeLing = value + num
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
local value = self.bind.PropertyMgr.Practice.AccumulativeLing;
local maxvalue = self.bind.PropertyMgr.Practice:GetMaxAccumulativeLing()
if self.bind.LuaHelper:IsLearnedEsoteric("WJ_Esoterica_A52") == true then
rate = 0.215;
end
local num = rate * self.bind.PropertyMgr.Practice.Potential;
if value >= maxvalue or self.bind.MaxAge <= rate then
return 1;
else
self.bind:AddMaxAge(-0.5 * rate);
self.bind.PropertyMgr:ModifierProperty("NpcLingMaxValue",num,0,0,0);
self.bind.PropertyMgr.Practice.AccumulativeLing = value + num
end
	if duration >=self.magic.Param1  then
		return 1;
	end
	return 0;
end

function tbMagic:MagicLeave(success)
	if success == true then		
	WorldLua:PlayEffect("Effect/gsq/Prefab/long/fx_long002_fanshi_01", self.bind.ViewPos, 1);
	end
end