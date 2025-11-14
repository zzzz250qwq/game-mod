local MJJL = GameMain:GetMod("MJJL");
local tbEvent = GameMain:GetMod("_Event");

function MJJL:OnEnter()
	tbEvent:RegisterEvent(g_emEvent.ModifierEvent,MJJL.OnModifierEvent, "MJJL")
end

function MJJL:OnLeave()
	tbEvent:UnRegisterEvent(g_emEvent.ModifierEvent, "MJJL")
end

function MJJL.OnModifierEvent(t,npc,obj)
	if obj[0] == "WJ_Gong_God" then
		if npc.LuaHelper:GetGongName() == "Gong_WJ" then
			world:ShowMsgBox("[color=#D06508]只见【太古仙人的残影】也无法阻拦"..npc.Name.."的宏图霸业，此时祭品已经足够，魔界与修仙界的正式链接在了一起，空间裂缝的大小也只是时间问题，假以时日魔族将会大举进攻修仙界，第二场仙魔大战无法避免，不知修仙界的命运在何方？【魔界剧情开启(暂未开放)】[/color]","【魔界降临】")
		end
	end
end

