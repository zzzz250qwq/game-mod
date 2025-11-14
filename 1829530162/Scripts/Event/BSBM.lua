local BSBM = GameMain:GetMod("BSBM");
local tbEvent = GameMain:GetMod("_Event");

function BSBM:OnEnter()
	tbEvent:RegisterEvent(g_emEvent.SelectNpc,BSBM.OnSelectNpc, "BSBM")
end

function BSBM:OnLeave()
	tbEvent:UnRegisterEvent(g_emEvent.SelectNpc, "BSBM")
end

function BSBM.OnSelectNpc(obj,t)
	--print("测试死亡")
	if t.IsDisciple == true and t.IsDeath == true and t.CorpseTime > 0 then
	local gong = t.PropertyMgr.Practice.Gong
	--print(gong.Name)
		if gong ~= nil then
		if gong.Name == "Gong_WJ" then
			if t.LuaHelper:IsLearnedEsoteric("WJ_Esoterica_A92") == true then
				if t.PropertyMgr:FindModifier("WJ_Esoterica_Core") ~= nil then
					if t.PropertyMgr:FindModifier("WJ_Esoterica_Core").Stack >= 50 then
						t.PropertyMgr:FindModifier("WJ_Esoterica_Core"):UpdateStack(-50);
						local save = t.PropertyMgr:GetSaveData();

						save.BodyData.Dead = false

						save.BodyData.Dying = false

						save.BodyData.HealthValue = 1
						save.BodyData.DID = 1
						save.BodyData.Damages:Clear()

						save.BodyData.RemoveParts:Clear()

						t.PropertyMgr.BodyData:AfterLoad(save)
						t.DieCause = nil
						t.CorpseTime = 0;
						t.PropertyMgr.BodyData:RemoveAllDamange();
						t.PropertyMgr.BodyData:BuildBody();
						t:AddMemery("老子又复活啦！！！哈哈哈哈哈哈");
					end
				end
			end
		end
	end
end
end

