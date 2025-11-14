local tbTable = GameMain:GetMod("MagicHelper");
local tbMagic = tbTable:GetMagic("WJ_XW");
local Rate = 0;

function tbMagic:PracticeGet(Rate)
	local target = ThingMgr:FindThingByID(self.targetId);
	local value = target.PropertyMgr.Practice.StageValue
	if value <= 0 or self.bind.LuaHelper:IsTouchNeck() == ture then
	return 1;
	else
	self.bind.PropertyMgr.Practice:AddPractice(dt*Rate)
	target.PropertyMgr.Practice:SetStageValue(value-dt*Rate)
	end
end

function tbMagic:SuddenGet()
	local target = ThingMgr:FindThingByID(self.targetId);
	local value = target.PropertyMgr.Practice.StageValue
	if value <= 0 then
	return 1;
	else
	self.bind.PropertyMgr.Practice:AddTreeExp(dt*2800)
	target.PropertyMgr.Practice:SetStageValue(value-dt*2800)
	end
end

function tbMagic:PracticeSudden()
	local target = ThingMgr:FindThingByID(self.targetId);
	local value = target.PropertyMgr.Practice.StageValue
	self.bind.PropertyMgr.Practice:AddTreeExp(5*value)
	target.PropertyMgr.Practice:SetStageValue(0)
end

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
	if self.bind.LuaHelper:IsLearnedEsoteric("WJ_Esoterica_A58") == true then
	return 1;
	else
	if self.bind.LuaHelper:IsLearnedEsoteric("WJ_Esoterica_A57") == true then
	local target = ThingMgr:FindThingByID(self.targetId);
	local value = target.PropertyMgr.Practice.StageValue
	if value <= 0 then
	return 1;
	else
	self.bind.PropertyMgr.Practice:AddTreeExp(dt*2800)
	target.PropertyMgr.Practice:SetStageValue(value-dt*2800)
	end
	else
	if self.bind.LuaHelper:IsLearnedEsoteric("WJ_Esoterica_A53") == true then
	Rate = 1200;
	end
	if self.bind.LuaHelper:IsLearnedEsoteric("WJ_Esoterica_A54") == true then
	Rate = 2500;
	end
	if self.bind.LuaHelper:IsLearnedEsoteric("WJ_Esoterica_A55") == true then
	Rate = 4800;
	end
	if self.bind.LuaHelper:IsLearnedEsoteric("WJ_Esoterica_A56") == true then
	Rate = 10000;
	end
	local target = ThingMgr:FindThingByID(self.targetId);
	local value = target.PropertyMgr.Practice.StageValue
	if value <= 0 or self.bind.LuaHelper:IsTouchNeck() == ture then
	return 1;
	else
	self.bind.PropertyMgr.Practice:AddPractice(dt*Rate*0.5)
	target.PropertyMgr.Practice:SetStageValue(value-dt*Rate)
	end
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
		local DoingNpc = self.bind;
		if target ~= nil then
			if self.bind.LuaHelper:IsLearnedEsoteric("WJ_Esoterica_A58") == true then
	local target = ThingMgr:FindThingByID(self.targetId);
	local value = target.PropertyMgr.Practice.StageValue
	self.bind.PropertyMgr.Practice:AddTreeExp(5*value)
	target.PropertyMgr.Practice:SetStageValue(0)
			end
		end
	end
end


