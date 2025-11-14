local tbModifier = GameMain:GetMod("_ModifierScript"):GetModifier("MKJH");


--进入modifier

function tbModifier:Enter(modifier, npc)
	if npc ~= nil then
		npc.ScaleAddIM = npc.ScaleAddIM + 3
	end
end


