local tbTable = GameMain:GetMod("MagicHelper");
local tbMagic = tbTable:GetMagic("WJ_WDWW");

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
	if self.bind.LuaHelper:IsLearnedEsoteric("WJ_Esoterica_A86") == true then
	local ID = self.bind.ID

	local value1 = self.bind.PropertyMgr.SkillData:GetSkillLevel(CS.XiaWorld.g_emNpcSkillType.Fabao)
	local value2 = target.PropertyMgr.SkillData:GetSkillLevel(CS.XiaWorld.g_emNpcSkillType.Fabao)
		if self.bind.LuaHelper:IsLearnedEsoteric("WJ_Esoterica_A83") == true then
			if value1 == self.bind.PropertyMgr.SkillData:GetSkillMaxLevel(CS.XiaWorld.g_emNpcSkillType.Fabao) and value2 ~= 0 then
				GameMain:GetMod("SJ_Save"):AddSJTable("Fabao",1,ID)
				target.PropertyMgr.SkillData:AddSkillLevelAddion(CS.XiaWorld.g_emNpcSkillType.Fabao,-1)
			elseif value2 == 0 then
			else
				self.bind.PropertyMgr.SkillData:AddSkillLevelAddion(CS.XiaWorld.g_emNpcSkillType.Fabao,1)
				target.PropertyMgr.SkillData:AddSkillLevelAddion(CS.XiaWorld.g_emNpcSkillType.Fabao,-1)
			end
		else
		if self.bind.LuaHelper:IsLearnedEsoteric("WJ_Esoterica_A80") == true then
			if value1 == self.bind.PropertyMgr.SkillData:GetSkillMaxLevel(CS.XiaWorld.g_emNpcSkillType.Fabao) or value2 == 0 then
			else
			self.bind.PropertyMgr.SkillData:AddSkillLevelAddion(CS.XiaWorld.g_emNpcSkillType.Fabao,1)
			target.PropertyMgr.SkillData:AddSkillLevelAddion(CS.XiaWorld.g_emNpcSkillType.Fabao,-1)
			end
		end
	end

	local value1 = self.bind.PropertyMgr.SkillData:GetSkillLevel(CS.XiaWorld.g_emNpcSkillType.FightSkill)
	local value2 = target.PropertyMgr.SkillData:GetSkillLevel(CS.XiaWorld.g_emNpcSkillType.FightSkill)
		if self.bind.LuaHelper:IsLearnedEsoteric("WJ_Esoterica_A84") == true then
			if value1 == self.bind.PropertyMgr.SkillData:GetSkillMaxLevel(CS.XiaWorld.g_emNpcSkillType.FightSkill) and value2 ~= 0 then
				GameMain:GetMod("SJ_Save"):AddSJTable("Skill",1,ID)
				target.PropertyMgr.SkillData:AddSkillLevelAddion(CS.XiaWorld.g_emNpcSkillType.FightSkill,-1)
			elseif value2 == 0 then
			else
				self.bind.PropertyMgr.SkillData:AddSkillLevelAddion(CS.XiaWorld.g_emNpcSkillType.FightSkill,1)
				target.PropertyMgr.SkillData:AddSkillLevelAddion(CS.XiaWorld.g_emNpcSkillType.FightSkill,-1)
			end
		else
		if self.bind.LuaHelper:IsLearnedEsoteric("WJ_Esoterica_A81") == true then
			if value1 == self.bind.PropertyMgr.SkillData:GetSkillMaxLevel(CS.XiaWorld.g_emNpcSkillType.FightSkill) or value2 == 0 then
			else
				self.bind.PropertyMgr.SkillData:AddSkillLevelAddion(CS.XiaWorld.g_emNpcSkillType.FightSkill,1)
				target.PropertyMgr.SkillData:AddSkillLevelAddion(CS.XiaWorld.g_emNpcSkillType.FightSkill,-1)
			end
		end
	end

	local value1 = self.bind.PropertyMgr.SkillData:GetSkillLevel(CS.XiaWorld.g_emNpcSkillType.Barrier)
	local value2 = target.PropertyMgr.SkillData:GetSkillLevel(CS.XiaWorld.g_emNpcSkillType.Barrier)
		if self.bind.LuaHelper:IsLearnedEsoteric("WJ_Esoterica_A85") == true then
			if value1 == self.bind.PropertyMgr.SkillData:GetSkillMaxLevel(CS.XiaWorld.g_emNpcSkillType.Barrier) and value2 ~= 0 then
				GameMain:GetMod("SJ_Save"):AddSJTable("Barrier",1,ID)
				target.PropertyMgr.SkillData:AddSkillLevelAddion(CS.XiaWorld.g_emNpcSkillType.Barrier,-1)
			elseif value2 == 0 then
			else
				self.bind.PropertyMgr.SkillData:AddSkillLevelAddion(CS.XiaWorld.g_emNpcSkillType.Barrier,1)
				target.PropertyMgr.SkillData:AddSkillLevelAddion(CS.XiaWorld.g_emNpcSkillType.Barrier,-1)
			end
		else
		if self.bind.LuaHelper:IsLearnedEsoteric("WJ_Esoterica_A82") == true then
			if value1 == self.bind.PropertyMgr.SkillData:GetSkillMaxLevel(CS.XiaWorld.g_emNpcSkillType.Barrier) or value2 == 0 then
			else
				self.bind.PropertyMgr.SkillData:AddSkillLevelAddion(CS.XiaWorld.g_emNpcSkillType.Barrier,1)
				target.PropertyMgr.SkillData:AddSkillLevelAddion(CS.XiaWorld.g_emNpcSkillType.Barrier,-1)
			end
		end
	end
	
	end

	local value1 = target.PropertyMgr.SkillData:GetSkillLevel(CS.XiaWorld.g_emNpcSkillType.Barrier)
	local value2 = target.PropertyMgr.SkillData:GetSkillLevel(CS.XiaWorld.g_emNpcSkillType.FightSkill)
	local value3 = target.PropertyMgr.SkillData:GetSkillLevel(CS.XiaWorld.g_emNpcSkillType.Fabao)
	if value1 == 0 and value2 == 0 and value3 == 0 then
	return 1;
	end

	if duration >=self.magic.Param1  then
		return 1;	
	end
	return 0;
end

function tbMagic:MagicLeave(success)
	if success == true then
	local target = ThingMgr:FindThingByID(self.targetId);
	if self.bind.LuaHelper:IsLearnedEsoteric("WJ_Esoterica_A73") == true then
		local value1 = self.bind.PropertyMgr.Practice.AccumulativeLing;
		local value2 = target.PropertyMgr.Practice.AccumulativeLing;
		local maxvalue1 = self.bind:GetProperty("MaxAccumulativeLingAddV");
		local maxvalue2 = target:GetProperty("MaxAccumulativeLingAddV");
		self.bind.PropertyMgr.Practice.AccumulativeLing = value1 + value2;
		target.PropertyMgr.Practice.AccumulativeLing = 0;
		self.bind.PropertyMgr:ModifierProperty("NpcLingMaxValue",value2,0,0,0);
		target.PropertyMgr:ModifierProperty("NpcLingMaxValue",-value2,0,0,0);
		self.bind.PropertyMgr:SetPropertyOverwrite("MaxAccumulativeLingAddV",maxvalue1 + maxvalue2);
		target.PropertyMgr:SetPropertyOverwrite("MaxAccumulativeLingAddV",0);
	end

	if self.bind.LuaHelper:IsLearnedEsoteric("WJ_Esoterica_A64") == true then
		local value1 = target.PropertyMgr.Practice.GoldLing
		local value2 = self.bind.PropertyMgr.Practice.GoldLing
		self.bind.PropertyMgr.Practice.GoldLing = value2 + value1;
		target.PropertyMgr.Practice.GoldLing = 0;
		target.PropertyMgr.Practice:MakeGold(0)
		self.bind.PropertyMgr:ModifierProperty("NpcLingMaxValue",0,0,0.015*value1,0);
		target.PropertyMgr:ModifierProperty("NpcLingMaxValue",0,0,0.015*value1,0);
	end

	if self.bind.LuaHelper:IsLearnedEsoteric("WJ_Esoterica_A70") == true then
		self.bind:AddMaxAge(target.MaxAge);
		target:AddMaxAge(-target.MaxAge);
	end

	if self.bind.LuaHelper:IsLearnedEsoteric("WJ_Esoterica_A50") == true then
		self.bind.PropertyMgr.BaseData:AddAddion(CS.XiaWorld.g_emNpcBasePropertyType.Perception,target.PropertyMgr.Perception);
		target.PropertyMgr.BaseData:AddAddion(CS.XiaWorld.g_emNpcBasePropertyType.Perception,-target.PropertyMgr.Perception);
		self.bind.PropertyMgr.BaseData:AddAddion(CS.XiaWorld.g_emNpcBasePropertyType.Physique,target.PropertyMgr.Physique);
		target.PropertyMgr.BaseData:AddAddion(CS.XiaWorld.g_emNpcBasePropertyType.Physique,-target.PropertyMgr.Physique);
		self.bind.PropertyMgr.BaseData:AddAddion(CS.XiaWorld.g_emNpcBasePropertyType.Charisma,target.PropertyMgr.Charisma);
		target.PropertyMgr.BaseData:AddAddion(CS.XiaWorld.g_emNpcBasePropertyType.Charisma,-target.PropertyMgr.Charisma);
		self.bind.PropertyMgr.BaseData:AddAddion(CS.XiaWorld.g_emNpcBasePropertyType.Intelligence,target.PropertyMgr.Intelligence);
		target.PropertyMgr.BaseData:AddAddion(CS.XiaWorld.g_emNpcBasePropertyType.Intelligence,-target.PropertyMgr.Intelligence);
		self.bind.PropertyMgr.BaseData:AddAddion(CS.XiaWorld.g_emNpcBasePropertyType.Luck,target.PropertyMgr.Luck);
		target.PropertyMgr.BaseData:AddAddion(CS.XiaWorld.g_emNpcBasePropertyType.Luck,-target.PropertyMgr.Luck);
	end

	if self.bind.LuaHelper:IsLearnedEsoteric("WJ_Esoterica_A58") == true then
		local value = target.PropertyMgr.Practice.StageValue
		self.bind.PropertyMgr.Practice:AddTreeExp(5*value)
		target.PropertyMgr.Practice:SetStageValue(0)
	end

	end
end


