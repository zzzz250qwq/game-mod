local RQBH = GameMain:GetMod("RQBH");
local tbEvent = GameMain:GetMod("_Event");
local WJGONG = GameMain:GetMod("WJGONG");

function RQBH:OnEnter()
	tbEvent:RegisterEvent(g_emEvent.DayChange,RQBH.OnDayChange, "RQBH")
end

function RQBH:OnLeave()
	tbEvent:UnRegisterEvent(g_emEvent.DayChange, "RQBH")
end

function RQBH.OnDayChange(t,obj)
	for i = 0,ThingMgr.NpcList.Count-1,1 do

		local npc= ThingMgr.NpcList[i];

		if npc.IsDisciple== true and npc.Camp == g_emFightCamp.Player then
			if npc.LuaHelper:GetGongName() == "Gong_WJ" then
				world:SetRandomSeed()
				local rate = npc.LuaHelper:RandomInt(0,100)
				local value = 0;
				local score = CS.XiaWorld.SchoolMgr.Instance.Score;
				local good = CS.XiaWorld.SchoolMgr.Instance.GoodScore;
				local bad = CS.XiaWorld.SchoolMgr.Instance.BadScore;
				local goldling = npc.PropertyMgr.Practice.GoldLing;
				local stage = npc.PropertyMgr.Practice.LogicStage;
					if CS.XiaWorld.SchoolMgr.Instance.FengShui == CS.XiaWorld.g_emFengshuiRank.Best then
					value = 20;
					elseif CS.XiaWorld.SchoolMgr.Instance.FengShui == CS.XiaWorld.g_emFengshuiRank.VeryGood then
					value = 12;
					elseif CS.XiaWorld.SchoolMgr.Instance.FengShui == CS.XiaWorld.g_emFengshuiRank.Good then
					value = 8;
					elseif CS.XiaWorld.SchoolMgr.Instance.FengShui == CS.XiaWorld.g_emFengshuiRank.Bad then
					value = 8;
					elseif CS.XiaWorld.SchoolMgr.Instance.FengShui == CS.XiaWorld.g_emFengshuiRank.VeryBad then
					value = 12;
					elseif CS.XiaWorld.SchoolMgr.Instance.FengShui == CS.XiaWorld.g_emFengshuiRank.Worst then
					value = 20;
					else
					value = 0;
					end
				rate = rate + value;
				if rate >= 95 then
					if npc.PropertyMgr.Practice.CurNeck ~= nil then

					if npc.PropertyMgr.Practice.CurNeck.DisplayName == "魔乱天下" then
						world:ShowMsgBox("[color=#D06508]"..npc.Name.."作恶多端，许多【正义人士】自告奋勇，前来讨伐"..npc.Name.."！[/color]","【正义人士】")
						WJGONG:StageEnemy(stage,score,goldling)
					elseif npc.PropertyMgr.Practice.CurNeck.DisplayName == "魔神降临" then
						world:ShowMsgBox("[color=#D06508]"..npc.Name.."作恶多端，来自上古时期的正义大能苏醒后看到整个修仙界民不聊生后，愤怒得寻找到"..npc.Name.."的门派，上前讨伐！[/color]","【古修讨伐】")
						WJGONG:GuXiuEnemy(goldling)
					else
						if good >= bad then
						world:ShowMsgBox("[color=#D06508]某位正派修行者路过此地，发现这里有一股邪恶的气息，他决定斩草除根，于是上前讨伐"..npc.Name.."的门派！[/color]","【正派路过】")
						WJGONG:DayEnemy(stage,score,goldling)
						else
						world:ShowMsgBox("[color=#D06508]某位邪派修行者路过此地，发现这里有一股弱者的气息，他决定前来调戏，于是上前拜访"..npc.Name.."的门派！[/color]","【邪派路过】")
						WJGONG:DayFriend(stage,score,goldling)
						end
					end


					elseif npc.PropertyMgr.Practice.NextNeck ~= nil then
					if npc.PropertyMgr.Practice.NextNeck.DisplayName == "魔乱天下" then
						world:ShowMsgBox("[color=#D06508]"..npc.Name.."作恶多端，许多【正义人士】自告奋勇，前来讨伐"..npc.Name.."！[/color]","【正义人士】")
						WJGONG:StageEnemy(stage,score,goldling)
					elseif npc.PropertyMgr.Practice.NextNeck.DisplayName == "魔神降临" then
						world:ShowMsgBox("[color=#D06508]"..npc.Name.."作恶多端，来自上古时期的正义大能苏醒后看到整个修仙界民不聊生后，愤怒得寻找到"..npc.Name.."的门派，上前讨伐！[/color]","【古修讨伐】")
						WJGONG:GuXiuEnemy(goldling)
					else
						world:SetRandomSeed()
						local nT = npc.LuaHelper:RandomInt(1,2)
						if good >= bad then
						if nT == 1 then
						world:ShowMsgBox("[color=#D06508]某位正派修行者路过此地，发现这里有一个不错的门派，他决定上门拜访，于是上前拜访"..npc.Name.."的门派！[/color]","【正派路过】")
						WJGONG:DayFriend(stage,score,goldling,1)
						else
						world:ShowMsgBox("[color=#D06508]某位邪派修行者路过此地，发现这里有一股正义的气息，他决定前来搞事，于是上前讨伐"..npc.Name.."的门派！[/color]","【邪派路过】")
						WJGONG:DayEnmey(stage,score,goldling,1)
						end
						else
						if nT == 1 then
						world:ShowMsgBox("[color=#D06508]某位正派修行者路过此地，发现这里有一股邪恶的气息，他决定斩草除根，于是上前讨伐"..npc.Name.."的门派！[/color]","【正派路过】")
						WJGONG:DayEnmey(stage,score,goldling,2)
						else
						world:ShowMsgBox("[color=#D06508]某位邪派修行者路过此地，发现这里有一股弱者的气息，他决定前来调戏，于是上前拜访"..npc.Name.."的门派！[/color]","【邪派路过】")
						WJGONG:DayFriend(stage,score,goldling,2)
						end
						end
					end
					else
					end
				end
			end

		end
	end
end