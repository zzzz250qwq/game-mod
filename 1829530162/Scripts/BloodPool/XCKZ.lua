local tbModifier = GameMain:GetMod("_ModifierScript"):GetModifier("XCKZ");

--进入modifier

function tbModifier:Enter(modifier, npc)
world:ShowMsgBox("由于长时间在血池浸染，"..npc.Name.."被血池中的冤魂所影响了心境，神智逐渐迷失。","神智侵蚀")
npc:SetCamp(CS.XiaWorld.Fight.g_emFightCamp.Enemy)
npc.FightBody.AutoNext = true;
npc.FightBody.IsAttacker = true;
npc.FightBody.AttackWait = 20;
npc.FightBody.AttackTime = 100;
npc.EnemyType = CS.XiaWorld.Fight.g_emEnemyType.Attacker;

end



--modifier step

function tbModifier:Step(modifier, npc, dt)



end





--离开modifier

function tbModifier:Leave(modifier, npc)

npc:SetCamp(CS.XiaWorld.Fight.g_emFightCamp.Player)
npc.FightBody.AutoNext = false;
npc.FightBody.IsAttacker = false;
npc.FightBody.AttackWait = 0;
npc.FightBody.AttackTime = 0;
npc.EnemyType = CS.XiaWorld.Fight.g_emEnemyType.None;
end

