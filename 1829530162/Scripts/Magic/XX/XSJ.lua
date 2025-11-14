local tbTable = GameMain:GetMod("MagicHelper");
local tbMagic = tbTable:GetMagic("WJ_SJ");
local time = 0;

function tbMagic:SkillGetOnFabao()
	local target = ThingMgr:FindThingByID(self.targetId);
	local value1 = self.bind.PropertyMgr.SkillData:GetSkillLevel(CS.XiaWorld.g_emNpcSkillType.Fabao)
	local value2 = target.PropertyMgr.SkillData:GetSkillLevel(CS.XiaWorld.g_emNpcSkillType.Fabao)
		if self.bind.LuaHelper:IsLearnedEsoteric("WJ_Esoterica_A83") == true then
			if value1 == self.bind.PropertyMgr.SkillData:GetSkillMaxLevel(CS.XiaWorld.g_emNpcSkillType.Fabao) and value2 ~= 0 then
				GameMain:GetMod("SJ_Save"):AddSJTable("Fabao",1)
				target.PropertyMgr.SkillData:AddSkillLevelAddion(CS.XiaWorld.g_emNpcSkillType.Fabao,-1)
			elseif value2 == 0 then
				return 1;
			else
				self.bind.PropertyMgr.SkillData:AddSkillLevelAddion(CS.XiaWorld.g_emNpcSkillType.Fabao,1)
				target.PropertyMgr.SkillData:AddSkillLevelAddion(CS.XiaWorld.g_emNpcSkillType.Fabao,-1)
			end
		else
		if self.bind.LuaHelper:IsLearnedEsoteric("WJ_Esoterica_A80") == true then
			if value1 == self.bind.PropertyMgr.SkillData:GetSkillMaxLevel(CS.XiaWorld.g_emNpcSkillType.Fabao) or value2 == 0 then
			return 1;
			else
			self.bind.PropertyMgr.SkillData:AddSkillLevelAddion(CS.XiaWorld.g_emNpcSkillType.Fabao,1)
			target.PropertyMgr.SkillData:AddSkillLevelAddion(CS.XiaWorld.g_emNpcSkillType.Fabao,-1)
			end
		end
	end
end

function tbMagic:SkillGetOnSkill()
	local target = ThingMgr:FindThingByID(self.targetId);
	local value1 = self.bind.PropertyMgr.SkillData:GetSkillLevel(CS.XiaWorld.g_emNpcSkillType.FightSkill)
	local value2 = target.PropertyMgr.SkillData:GetSkillLevel(CS.XiaWorld.g_emNpcSkillType.FightSkill)
		if self.bind.LuaHelper:IsLearnedEsoteric("WJ_Esoterica_A84") == true then
			if value1 == self.bind.PropertyMgr.SkillData:GetSkillMaxLevel(CS.XiaWorld.g_emNpcSkillType.FightSkill) and value2 ~= 0 then
				GameMain:GetMod("SJ_Save"):AddSJTable("Skill",1)
				target.PropertyMgr.SkillData:AddSkillLevelAddion(CS.XiaWorld.g_emNpcSkillType.FightSkill,-1)
			elseif value2 == 0 then
				return 1;
			else
				self.bind.PropertyMgr.SkillData:AddSkillLevelAddion(CS.XiaWorld.g_emNpcSkillType.FightSkill,1)
				target.PropertyMgr.SkillData:AddSkillLevelAddion(CS.XiaWorld.g_emNpcSkillType.FightSkill,-1)
			end
		else
		if self.bind.LuaHelper:IsLearnedEsoteric("WJ_Esoterica_A81") == true then
			if value1 == self.bind.PropertyMgr.SkillData:GetSkillMaxLevel(CS.XiaWorld.g_emNpcSkillType.FightSkill) or value2 == 0 then
			return 1;
			else
				self.bind.PropertyMgr.SkillData:AddSkillLevelAddion(CS.XiaWorld.g_emNpcSkillType.FightSkill,1)
				target.PropertyMgr.SkillData:AddSkillLevelAddion(CS.XiaWorld.g_emNpcSkillType.FightSkill,-1)
			end
		end
	end
end

function tbMagic:SkillGetOnBarrier()
	local target = ThingMgr:FindThingByID(self.targetId);
	local value1 = self.bind.PropertyMgr.SkillData:GetSkillLevel(CS.XiaWorld.g_emNpcSkillType.Barrier)
	local value2 = target.PropertyMgr.SkillData:GetSkillLevel(CS.XiaWorld.g_emNpcSkillType.Barrier)
		if self.bind.LuaHelper:IsLearnedEsoteric("WJ_Esoterica_A85") == true then
			if value1 == self.bind.PropertyMgr.SkillData:GetSkillMaxLevel(CS.XiaWorld.g_emNpcSkillType.Barrier) and value2 ~= 0 then
				GameMain:GetMod("SJ_Save"):AddSJTable("Barrier",1)
				target.PropertyMgr.SkillData:AddSkillLevelAddion(CS.XiaWorld.g_emNpcSkillType.Barrier,-1)
			elseif value2 == 0 then
				return 1;
			else
				self.bind.PropertyMgr.SkillData:AddSkillLevelAddion(CS.XiaWorld.g_emNpcSkillType.Barrier,1)
				target.PropertyMgr.SkillData:AddSkillLevelAddion(CS.XiaWorld.g_emNpcSkillType.Barrier,-1)
			end
		else
		if self.bind.LuaHelper:IsLearnedEsoteric("WJ_Esoterica_A82") == true then
			if value1 == self.bind.PropertyMgr.SkillData:GetSkillMaxLevel(CS.XiaWorld.g_emNpcSkillType.Barrier) or value2 == 0 then
			return 1;
			else
				self.bind.PropertyMgr.SkillData:AddSkillLevelAddion(CS.XiaWorld.g_emNpcSkillType.Barrier,1)
				target.PropertyMgr.SkillData:AddSkillLevelAddion(CS.XiaWorld.g_emNpcSkillType.Barrier,-1)
			end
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
	time = time + dt;
	if time >= 1 then
	local value1 = self.bind.PropertyMgr.SkillData:GetSkillLevel(CS.XiaWorld.g_emNpcSkillType.Fabao)
	local value2 = target.PropertyMgr.SkillData:GetSkillLevel(CS.XiaWorld.g_emNpcSkillType.Fabao)
	local ID = self.bind.ID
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
	time = 0;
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
		if target ~= nil then
		WorldLua:PlayEffect("Effect/gsq/Prefab/long/fx_long002_fanshi_01", target.ViewPos, 1);
		end
	end
end


