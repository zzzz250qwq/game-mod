local tbModifier = GameMain:GetMod("_ModifierScript"):GetModifier("MKSTOP");

local time = {};

--进入modifier

function tbModifier:Enter(modifier, npc)



end



--modifier step

function tbModifier:Step(modifier, npc, dt)


	local id = npc.ID;
	if time[id] == nil then
	time[id] = 0;
	end

	if npc.FightBody.IsFighting == true then
		if npc.FightBody.Target ~= nil then
			if npc.FightBody.Target.Camp == CS.XiaWorld.Fight.g_emFightCamp.Player then
				npc.FightBody:InterruptFight();
				npc.FightBody.RunAway = 180;
			end
		end
	end

time[id] = time[id] + dt
	if time[id] >= 4 then
	time[id] = 0;
	npc:AddLing(0.01 * npc.MaxLing)
	local Npclist = Map.Things:GetActiveNpcs()
		for k,v in pairs(Npclist) do
			if v.Camp == g_emFightCamp.Enemy and v.FightBody.IsFighting == true then
					npc:FightWith(v,true);
			end
		end
	end
end





--离开modifier

function tbModifier:Leave(modifier, npc)


end

