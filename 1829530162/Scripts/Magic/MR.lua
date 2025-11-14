local tbTable = GameMain:GetMod("MagicHelper");
local tbMagic = tbTable:GetMagic("WJ_MR");
local scale1 = 1;
local scale2 = 1;
local scale3 = 1;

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
	if duration >=self.magic.Param1  then
		return 1;
	end
	return 0;
end

function tbMagic:MagicLeave(success)
	if success == true then		
			if self.bind.PropertyMgr:FindModifier("WJ_Esoterica_B1") ~= nil or self.bind.PropertyMgr:FindModifier("WJ_Esoterica_B5") ~= nil then
			if self.bind.PropertyMgr:FindModifier("WJ_Esoterica_B1") ~= nil then
			self.bind.PropertyMgr:RemoveModifier("WJ_Esoterica_B1");
			end
			if self.bind.PropertyMgr:FindModifier("WJ_Esoterica_B2") ~= nil then
			self.bind.PropertyMgr:RemoveModifier("WJ_Esoterica_B2");
			end
			if self.bind.PropertyMgr:FindModifier("WJ_Esoterica_B3") ~= nil then
			self.bind.PropertyMgr:RemoveModifier("WJ_Esoterica_B3");
			end
			if self.bind.PropertyMgr:FindModifier("WJ_Esoterica_B4") ~= nil then
			self.bind.PropertyMgr:RemoveModifier("WJ_Esoterica_B4");
			end
			if self.bind.PropertyMgr:FindModifier("WJ_Esoterica_B5") ~= nil then
			self.bind.PropertyMgr:RemoveModifier("WJ_Esoterica_B5");
			end
			if self.bind.PropertyMgr:FindModifier("WJ_Esoterica_A20") ~= nil then
			self.bind.PropertyMgr:RemoveModifier("WJ_Esoterica_A20");
			end
			if self.bind.PropertyMgr:FindModifier("WJ_Esoterica_A21") ~= nil then
			self.bind.PropertyMgr:RemoveModifier("WJ_Esoterica_A21");
			end
			if self.bind.PropertyMgr:FindModifier("WJ_Esoterica_A23") ~= nil then
			self.bind.PropertyMgr:RemoveModifier("WJ_Esoterica_A23");
			end
			if self.bind.PropertyMgr:FindModifier("WJ_Esoterica_A24") ~= nil then
			self.bind.PropertyMgr:RemoveModifier("WJ_Esoterica_A24");
			end
			else
			if self.bind.LuaHelper:IsLearnedEsoteric("WJ_Esoterica_A18") == true then
			self.bind.PropertyMgr:AddModifier("WJ_Esoterica_B5");
			else
			self.bind.PropertyMgr:AddModifier("WJ_Esoterica_B1");
			end
			if self.bind.PropertyMgr:FindModifier("WJ_Esoterica_Core") ~= nil then
			local count = self.bind.PropertyMgr:FindModifier("WJ_Esoterica_Core").Stack
			if self.bind.LuaHelper:IsLearnedEsoteric("WJ_Esoterica_A18") == true then
			scale1 = 12;
			self.bind.PropertyMgr:AddModifier("WJ_Esoterica_B2",scale1,false,count);
			elseif self.bind.LuaHelper:IsLearnedEsoteric("WJ_Esoterica_A11") == true then
			scale1 = 8;
			self.bind.PropertyMgr:AddModifier("WJ_Esoterica_B2",scale1,false,count);
			elseif self.bind.LuaHelper:IsLearnedEsoteric("WJ_Esoterica_A10") == true then
			scale1 = 3;
			self.bind.PropertyMgr:AddModifier("WJ_Esoterica_B2",scale1,false,count);
			elseif self.bind.LuaHelper:IsLearnedEsoteric("WJ_Esoterica_A9") == true then
			scale1 = 1;
			self.bind.PropertyMgr:AddModifier("WJ_Esoterica_B2",scale1,false,count);
			else
			end
			if self.bind.LuaHelper:IsLearnedEsoteric("WJ_Esoterica_A18") == true then
			scale2 = 12;
			self.bind.PropertyMgr:AddModifier("WJ_Esoterica_B3",scale2,false,count);
			elseif self.bind.LuaHelper:IsLearnedEsoteric("WJ_Esoterica_A14") == true then
			scale2 = 8;
			self.bind.PropertyMgr:AddModifier("WJ_Esoterica_B3",scale2,false,count);
			elseif self.bind.LuaHelper:IsLearnedEsoteric("WJ_Esoterica_A13") == true then
			scale2 = 3;
			self.bind.PropertyMgr:AddModifier("WJ_Esoterica_B3",scale2,false,count);
			elseif self.bind.LuaHelper:IsLearnedEsoteric("WJ_Esoterica_A12") == true then
			scale2 = 1;
			self.bind.PropertyMgr:AddModifier("WJ_Esoterica_B3",scale2,false,count);
			else
			end
			if self.bind.LuaHelper:IsLearnedEsoteric("WJ_Esoterica_A18") == true then
			scale3 = 12;
			self.bind.PropertyMgr:AddModifier("WJ_Esoterica_B4",scale3,false,count);
			elseif self.bind.LuaHelper:IsLearnedEsoteric("WJ_Esoterica_A17") == true then
			scale3 = 8;
			self.bind.PropertyMgr:AddModifier("WJ_Esoterica_B4",scale3,false,count);
			elseif self.bind.LuaHelper:IsLearnedEsoteric("WJ_Esoterica_A16") == true then
			scale3 = 3;
			self.bind.PropertyMgr:AddModifier("WJ_Esoterica_B4",scale3,false,count);
			elseif self.bind.LuaHelper:IsLearnedEsoteric("WJ_Esoterica_A15") == true then
			scale3 = 1;
			self.bind.PropertyMgr:AddModifier("WJ_Esoterica_B4",scale3,false,count);
			else
			end
			if self.bind.LuaHelper:IsLearnedEsoteric("WJ_Esoterica_A20") == true then
			self.bind.PropertyMgr:AddModifier("WJ_Esoterica_A20");
			end
			if self.bind.LuaHelper:IsLearnedEsoteric("WJ_Esoterica_A21") == true then
			self.bind.PropertyMgr:AddModifier("WJ_Esoterica_A21");
			end
			if self.bind.LuaHelper:IsLearnedEsoteric("WJ_Esoterica_A23") == true then
			self.bind.PropertyMgr:AddModifier("WJ_Esoterica_A23");
			end
			if self.bind.LuaHelper:IsLearnedEsoteric("WJ_Esoterica_A24") == true then
			self.bind.PropertyMgr:AddModifier("WJ_Esoterica_A24");
			end
		end
	end
end
end