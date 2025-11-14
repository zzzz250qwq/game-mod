local tbTable = GameMain:GetMod("MagicHelper");

local tbMagic = tbTable:GetMagic("Magic_LH23");








function tbMagic:TargetCheck(IDs, IsThing)
	
return true;

end


function tbMagic:EnableCheck(npc)

	return true;

end



function tbMagic:MagicEnter(IDs, IsThing)

	self.curIndex = 0;

	self.grids = IDs;

	self.jump = 0;

	self.bind:EnterFlying();
end



function tbMagic:MagicStep(dt, duration)

	self:SetProgress(self.curIndex/self.grids.Count);
	self.jump = self.jump + dt;
	if self.jump >= 0.2 then
	local key = self.grids[self.curIndex];

	if self:UPUPUP23(key) then

	self.jump = 0;
	end
	
self.curIndex = self.curIndex + 1;

	end
	if self.curIndex >= self.grids.Count then

	return 1;

	end

	return 0;

end



function tbMagic:UPUPUP23(key)

		local target = Map.Things:GetThingAtGrid(key, 1);

		if target ~= nil then

		if target.IsDeath == true and target.LuaHelper:GetFlag(43423) ~= 1 then

				self.bind.PropertyMgr:AddModifier("WJ_Esoterica_Core")

				WorldLua:PlayEffect("Effect/gsq/Prefab/long/fx_long002_fanshi_01", target.ViewPos, 1);
	
				target.LuaHelper:SetFlag(43423,1);
				target:DropSoulCrystal()
		end
		end

	return true;

end



function tbMagic:MagicLeave(success)

	self.grids = nil;

	self.bind:LeaveFlying();
end



function tbMagic:OnGetSaveData()

	return {
Index = self.curIndex
,Jump = self.jump};

end



function tbMagic:OnLoadData(tbData,IDs, IsThing)	

	self.grids = IDs;

	self.curIndex = tbData.Index or 0;

	self.jump = tbData.Jump or 0;
end

