local tbModifier = GameMain:GetMod("_ModifierScript"):GetModifier("MSBUFF");
local time = 0;

--进入modifier

function tbModifier:Enter(modifier, npc)

end



--modifier step

function tbModifier:Step(modifier, npc, dt)


time = time + dt
if time >= 3 then
	time = 0;
	if npc.MaxLing <= 1000000 then
		npc:AddLing( - npc.MaxLing * 0.01 )
	else
		npc:AddLing( - 20000 )
	end
	if npc.PropertyMgr:FindModifier("WJ_Esoterica_B5") ~= nil and npc.LingV <= 0.1 * npc.MaxLing then
		if time >= 20 then

				if npc.PropertyMgr:FindModifier("WJ_Esoterica_B2") ~= nil then
					npc.PropertyMgr:RemoveModifier("WJ_Esoterica_B2");
				end
				if npc.PropertyMgr:FindModifier("WJ_Esoterica_B3") ~= nil then
					npc.PropertyMgr:RemoveModifier("WJ_Esoterica_B3");
				end
				if npc.PropertyMgr:FindModifier("WJ_Esoterica_B4") ~= nil then
					npc.PropertyMgr:RemoveModifier("WJ_Esoterica_B4");
				end
				if npc.PropertyMgr:FindModifier("WJ_Esoterica_B5") ~= nil then
					npc.PropertyMgr:RemoveModifier("WJ_Esoterica_B5");
				end
				if npc.PropertyMgr:FindModifier("WJ_Esoterica_A20") ~= nil then
					npc.PropertyMgr:RemoveModifier("WJ_Esoterica_A20");
				end
				if npc.PropertyMgr:FindModifier("WJ_Esoterica_A21") ~= nil then
					npc.PropertyMgr:RemoveModifier("WJ_Esoterica_A21");
				end
				if npc.PropertyMgr:FindModifier("WJ_Esoterica_A23") ~= nil then
					npc.PropertyMgr:RemoveModifier("WJ_Esoterica_A23");
				end
				if npc.PropertyMgr:FindModifier("WJ_Esoterica_A24") ~= nil then
					npc.PropertyMgr:RemoveModifier("WJ_Esoterica_A24");
				end

		end
	end
end
end





--离开modifier

function tbModifier:Leave(modifier, npc)


end


