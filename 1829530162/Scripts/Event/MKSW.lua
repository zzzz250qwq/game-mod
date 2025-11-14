local MKSW = GameMain:GetMod("MKSW");
local tbEvent = GameMain:GetMod("_Event");

function MKSW:OnEnter()
	tbEvent:RegisterEvent(g_emEvent.NpcDeath, MKSW.OnNpcDeath, "MKSW")
end

function MKSW:OnLeave()
	tbEvent:UnRegisterEvent(g_emEvent.NpcDeath, "MKSW")
end

function MKSW.OnNpcDeath(obj,t)
	if t.IsZombie == true and t.IsDeath == true and t.Camp ~= CS.XiaWorld.Fight.g_emFightCamp.Player then
		local ID = t.ID
		if GameMain:GetMod("WJMK_Save"):GetTable(ID)["ID"] == ID  then
			GameMain:GetMod("WJMK_Save"):RemoveTable(ID)
		end
	end
end

