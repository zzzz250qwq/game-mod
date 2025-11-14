local MLTX = GameMain:GetMod("MLTX");
local tbEvent = GameMain:GetMod("_Event");

function MLTX:OnEnter()
	tbEvent:RegisterEvent(g_emEvent.ModifierEvent,MLTX.OnModifierEvent, "MLTX")
end

function MLTX:OnLeave()
	tbEvent:UnRegisterEvent(g_emEvent.ModifierEvent, "MLTX")
end

function MLTX.OnModifierEvent(t,npc,obj)
	if obj[0] == "WJ_Gong_Thunder3" then
		if npc.LuaHelper:GetGongName() == "Gong_WJ" then
			world:ShowMsgBox("[color=#D06508]"..npc.Name.."渡过九重雷劫后，其实力大增，脑海中浮现出一些想法，他决定沟通魔界，修行界天下大乱，这样会有更多的祭品来提升自己的实力。【魔乱天下突破剧情线开启】[/color]","【魔乱天下】")
		end
	end
end

