local tbTable = GameMain:GetMod("MagicHelper");
local tbMagic = tbTable:GetMagic("WJ_MKWZ");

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
		return true;
	else
		return false;
	end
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
		local npc = ThingMgr:FindThingByID(self.targetId);
		if npc ~= nil then
local Rate = npc.Rate;
npc.Equip:UnEquipItem(CS.XiaWorld.g_emEquipType.Weapon,false)
npc.Equip:UnEquipItem(CS.XiaWorld.g_emEquipType.AtkFabao,false)
npc.Equip:UnEquipItem(CS.XiaWorld.g_emEquipType.Clothes,false)
npc.Equip:UnEquipItem(CS.XiaWorld.g_emEquipType.Trousers,false)
local item1 =CS.XiaWorld.ItemRandomMachine.RandomFabao(CS.XiaWorld.g_emItemLable.FightFabao,Rate,Rate,100,"Item_WeaponAxeRing","Item_StarEssence",Rate)
local item2 = CS.XiaWorld.ItemRandomMachine.RandomItem("MOKUI_WeaponAxeRing","Item_StarEssence",Rate,Rate,1,1)
local item3 = CS.XiaWorld.ItemRandomMachine.RandomItem("Item_PracticeClothes","Item_BlackCloth",Rate,Rate,1,1)
local item4 = CS.XiaWorld.ItemRandomMachine.RandomItem("Item_PracticeTrousers","Item_BlackCloth",Rate,Rate,1,1)
npc.map:DropItem(item1,npc.Key,true,true,false,true,5);
npc.map:DropItem(item2,npc.Key,true,true,false,true,5);
npc.map:DropItem(item3,npc.Key,true,true,false,true,5);
npc.map:DropItem(item4,npc.Key,true,true,false,true,5);
item1:SetName("魔傀法宝");
item1:SetDesc("[size=11][color=#41F202]           【魔傀武装】            [/size][/color]");
item2:SetName("魔傀武器");
item2:SetDesc("[size=11][color=#41F202]           【魔傀武装】            [/size][/color]");
item3:SetName("魔傀上衣");
item3:SetDesc("[size=11][color=#41F202]           【魔傀武装】            [/size][/color]");
item4:SetName("魔傀下衣");
item4:SetDesc("[size=11][color=#41F202]           【魔傀武装】            [/size][/color]");
npc:EquipItem(item1,CS.XiaWorld.g_emEquipType.None)
npc:EquipItem(item2,CS.XiaWorld.g_emEquipType.None)
npc:EquipItem(item3,CS.XiaWorld.g_emEquipType.None)
npc:EquipItem(item4,CS.XiaWorld.g_emEquipType.None)
	end
end
end