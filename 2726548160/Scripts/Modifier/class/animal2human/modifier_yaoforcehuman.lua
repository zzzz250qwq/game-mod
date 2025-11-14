local tbTable = GameMain:GetMod("_ModifierScript");
local tbModifier = tbTable:GetModifier("modifier_yaoforcehuman");

function tbModifier:Step(modifier, npc)
	if (npc.AnimalHumanFrom.bodyType == 1) then
		if (npc.NpcMods == nil or npc.NpcMods.Count == 0) then
			npc:AddNpcModPath("Mod/Npc/LsDragonAdult/Base");
		end
	else
		if (npc.NpcMods ~= nil and npc.NpcMods.Count > 0) then
			npc:RemoveNpcModPath("Mod/Npc/LsDragonAdult/Base")
		end
	end
end
