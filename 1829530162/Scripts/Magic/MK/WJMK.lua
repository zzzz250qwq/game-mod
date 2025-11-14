local tbTable = GameMain:GetMod("MagicHelper");
local tbMagic = tbTable:GetMagic("WJ_MK");
local level = 0;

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
	if t.IsDisciple == true and t.IsDeath == true and t.IsZombie == false then
		if self.bind.LuaHelper:IsLearnedEsoteric("WJ_Esoterica_A97") == true then
			level = 12;
		elseif self.bind.LuaHelper:IsLearnedEsoteric("WJ_Esoterica_A96") == true then
			level = 9;
		elseif self.bind.LuaHelper:IsLearnedEsoteric("WJ_Esoterica_A95") == true then
			level = 6;
		elseif self.bind.LuaHelper:IsLearnedEsoteric("WJ_Esoterica_A94") == true then
			level = 3;
		else
			level = 0;
		end
		if t.LuaHelper:GetGLevel() <= level then
			return true;
		else
			return false;
		end
	else
		if t.IsDisciple == false and t.IsDeath == true and t.IsPuppet == false then
		return true;
		else
		return false;
		end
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
	local name = target:GetName();
	if target.IsDisciple == true then
	local id = target.ID;
	target:DoDeath();

	target:Change2Zombie();


	target:SetCamp(CS.XiaWorld.Fight.g_emFightCamp.Player);
	target.FightBody:SetCamp(g_emFightCamp.Player,true)
	
target.JobEngine:ClearBehaviour()

	target:InitBehaviour();

	target.PropertyMgr:AddModifier("WJ_Esoterica_MK");
	target.PropertyMgr:AddModifier("WJ_Esoterica_MK_Core");
	target.FightBody:SetWarningRange(1)
	target.FightBody.AttackWait = 0;
	target:RemoveSpecialFlag(1);
	target:RemoveSpecialFlag(18);
	target:RemoveSpecialFlag(28);


	target:RemoveSpecialFlag(37);
	target:AddSpecialFlag(CS.XiaWorld.g_emNpcSpecailFlag.FLAG_CANNOT_UNEQUPT)
	target.PropertyMgr.Practice.Magics:Clear();
	target.PropertyMgr.BodyData:RemoveAllDamange()
	target.PropertyMgr.BodyData:BuildBody();
	target:SetName("【魔傀】"..name);
	target.Author = ""..self.bind.Name.."";
	target.Rate = 0;
	local item = CS.XiaWorld.ItemRandomMachine.RandomItem("GONGKUI_WeaponAxeRing","Item_StarEssence",0,12,1,1)
	target.map:DropItem(item,target.Key,true,true,false,true,5);
	item:SetName("魔傀环");
	target.Equip:UnEquipItem(CS.XiaWorld.g_emEquipType.Weapon,false)
	target:EquipItem(item,CS.XiaWorld.g_emEquipType.Weapon)
	target.ScaleAddIM = 0.5;
	target.view.needUpdateMod = true;
	target.view.fogunit.enabled = true;
	WorldLua:PlayEffect("Effect/gsq/Prefab/Soul_Win", target.ViewPos, 5);
	GameMain:GetMod("WJMK_Save"):AddTable(id)
	GameMain:GetMod("WJMK_Save"):MKSetDesc(id)
	else
	if self.bind.LuaHelper:IsLearnedEsoteric("WJ_Esoterica_A97") == true then
	level = 12;
	elseif self.bind.LuaHelper:IsLearnedEsoteric("WJ_Esoterica_A96") == true then
	level = 9;
	elseif self.bind.LuaHelper:IsLearnedEsoteric("WJ_Esoterica_A95") == true then
	level = 6;
	elseif self.bind.LuaHelper:IsLearnedEsoteric("WJ_Esoterica_A94") == true then
	level = 3;
	else
	level = 0;
	end
	target:Change2Puppet();
	target.Rate = level;
	target:SetName("【工傀】"..name)
	target.PropertyMgr:SetPropertyOverwrite("MaxHp",(2000 + 200 * level * level));
	target.PropertyMgr:ModifierProperty("MoveSpeed", (level * 2), 0, 0, 0)
	target:RestHp();
	local item = CS.XiaWorld.ItemRandomMachine.RandomItem("GONGKUI_WeaponAxeRing","Item_StarEssence",level,level,1,1)
	target.map:DropItem(item,target.Key,true,true,false,true,5);
	item:SetName("工傀环");
	target.Equip:UnEquipItem(CS.XiaWorld.g_emEquipType.Weapon,false)
	target:EquipItem(item,CS.XiaWorld.g_emEquipType.Weapon)
	target.ScaleAddIM = 0.5;
	target:AddSpecialFlag(CS.XiaWorld.g_emNpcSpecailFlag.FLAG_CANNOT_UNEQUPT)
	target:AddModifier("WJ_Esoterica_GK");
	target.JobEngine:ClearBehaviour()

	xlua.private_accessible(CS.XiaWorld.Npc)
	target:InitWorkerBehaviour()
	end
		end
	end
end