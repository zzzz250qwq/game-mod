local tbTable = GameMain:GetMod("MagicHelper");
local tbMagic = tbTable:GetMagic("WJ_YSCQ");



function tbMagic:EnableCheck(npc)
	if npc.LuaHelper:GetGongName() == "Gong_WJ" then
		if npc.PropertyMgr:FindModifier("WJ_Esoterica_Core") ~= nil then
			if npc.PropertyMgr:FindModifier("WJ_Esoterica_Core").Stack >= 15 then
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

function tbMagic:TargetCheck(key, t)
	return true;
end

function tbMagic:MagicEnter(IDs, IsThing)
end

function tbMagic:MagicStep(dt, duration)
	self:SetProgress(duration/self.magic.Param1);
	if Map.Things:GetThingAtGrid(self.bind.Key+1,4) == nil then
		print("不在血池")
		return -1;
	elseif Map.Things:GetThingAtGrid(self.bind.Key+1,4).def.ThingName == "血池" then
	else
		print("不在血池")
		return -1;
	end
	if duration >=self.magic.Param1  then
		return 1;
	end
	return 0;
end

function tbMagic:MagicLeave(success)
	if success == true then
	world:ShowMsgBox("[color=#D06508]【魔界内容正在制作】[/color]","【暂未开放】")
	end
end