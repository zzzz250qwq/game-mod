local tbTable = GameMain:GetMod("MagicHelper");
local tbMagic = tbTable:GetMagic("WJ_MXH");
local value1 = 0;
local value2 = 0;
local time = 0;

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



function tbMagic:MagicStep(dt, duration)
	self:SetProgress(duration/self.magic.Param1);
	if self.bind.LingV == self.bind.MaxLing then
	return 1;
	else
	time = time + dt;
	if time >= 2 then
	time = 0;

	if self.bind.LuaHelper:IsLearnedEsoteric("WJ_Esoterica_A27") == true then
	value1 = 12;
	value2 = 0.01;
	end
	if self.bind.LuaHelper:IsLearnedEsoteric("WJ_Esoterica_A28") == true then
	value1 = 35;
	value2 = 0.03;
	end
	if self.bind.LuaHelper:IsLearnedEsoteric("WJ_Esoterica_A29") == true then
	value1 = 45;
	value2 = 0.05;
	end
	if self.bind.LuaHelper:IsLearnedEsoteric("WJ_Esoterica_A30") == true then
	value1 = 80;
	value2 = 0.1;
	end
		if self.bind.MaxAge <= value1 then
			return -1;
		else
			self.bind:AddLing(self.bind.MaxLing * value2);
			self.bind:AddMaxAge(-value1);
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

	end
end