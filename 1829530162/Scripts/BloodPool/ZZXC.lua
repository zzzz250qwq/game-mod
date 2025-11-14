local ZZXC = GameMain:GetMod("ZZXC");
local tbEvent = GameMain:GetMod("_Event");

function ZZXC:OnEnter()
	tbEvent:RegisterEvent(g_emEvent.ModifierEvent,ZZXC.OnModifierEvent, "ZZXC")
end

function ZZXC:OnLeave()
	tbEvent:UnRegisterEvent(g_emEvent.ModifierEvent, "ZZXC")
end

function ZZXC.OnModifierEvent(t,npc,obj)
	if obj[0] == "WJ_Gong_Gold" then
		if npc.LuaHelper:GetGongName() == "Gong_WJ" then
			local ID = GameMain:GetMod("BloodLUA"):GetBuildingID()
			if ID ==  0 then
				local Key = npc.Key
				local List = GridMgr:GetEllipse(GridMgr:Key2P(Key)[0] - 4 , GridMgr:Key2P(Key)[1] - 3, GridMgr:Key2P(Key)[0] + 4 ,GridMgr:Key2P(Key)[1] + 3)
				for q = 0 , List.Count - 1 , 1 do
					if Map.Things:GetThingAtGrid(List[q],2) ~= nil then
						ThingMgr:RemoveThing(Map.Things:GetThingAtGrid(List[q],2),false,false)
					end
					if Map.Things:GetThingAtGrid(List[q],3) ~= nil then
						ThingMgr:RemoveThing(Map.Things:GetThingAtGrid(List[q],3),false,false)
					end
					if Map.Things:GetThingAtGrid(List[q],4) ~= nil then
						ThingMgr:RemoveThing(Map.Things:GetThingAtGrid(List[q],4),false,false)
					end
				end
				ThingMgr:AddBuildingThing(Key,"BloodPool",nil,nil)
				npc.PropertyMgr.Practice.GoldLing = 0;
				world:ShowMsgBox(""..npc.Name.."结成金丹之后按照魔界顶级秘法将其金丹在此地化为一座血池供无极魔典修炼使用。\n[color=#D06508]【血池】：可以使用蕴养将地图所有修行者尸体收集入血池中对其进行蕴养，不同修为的修行者将消耗不同的时间来完成，当蕴养完成后将会增加血池的聚灵属性以及灵脉属性，当达到一定程度时血池将会自动浸染周围的土地为血地，同时修行者可以在血池内进行修炼获得参悟，无极魔典不受血池影响，如果功法不是无极魔典，则会有几率影响心境，当心境降低到一定程度的时候，则有可能会发生叛变。[/color]","金丹血池")
			end
		end
	end
end

