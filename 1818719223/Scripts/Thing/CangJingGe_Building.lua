local tbThing = GameMain:GetMod("ThingHelper"):GetThing("CangJingGe_Building");


local FENGSHUI_EFFECT = {
  [g_emFengshuiRank.None] = 0,
  [g_emFengshuiRank.Best] = 3,
  [g_emFengshuiRank.VeryGood] = 1,
  [g_emFengshuiRank.Good] = 0,
  [g_emFengshuiRank.Bad] = -2,
  [g_emFengshuiRank.VeryBad] = -4,
  [g_emFengshuiRank.Worst] = -6,
};
local IT_EFFECT = 0.02;
local MAT_EFFECT = 0.02;
local ROOM_EFFECT = 0.08;

local CommandMgr = CS.XiaWorld.CommandMgr.Instance;

--fixed interfaces.
function tbThing:OnInit()
  self.eso_list = self.eso_list or {};
  self.canwu_mult = self.canwu_mult or 1;
end

function tbThing:OnFlag(flag)
  
end

function tbThing:OnGetSaveData()
  local result = {};
  if self.eso_list then
    result["EsoList"] = self.eso_list;
  end
  if self.canwu_mult then
    result["CanwuMult"] = self.canwu_mult;
  end
  return result;
end

function tbThing:OnLoadData(tbData)
  tbData = tbData or {};
  self.eso_list = tbData.EsoList or {};
  self.canwu_mult = tbData.CanwuMult or 1;
end

function tbThing:OnStep(dt)
  self.canwu_mult = self:GetMultiplier();
end

function tbThing:OnAfterLoad(dt)

end

function tbThing:OnDeath()
  local mod = GameMain:GetMod("CangJingGe");
  mod:StoreList(self.it.ID, self.eso_list);
  world:PlayEffect(90015, self.it.Key);
  local ts = GameMain:GetMod("_TimeScript");
  ts:AddWaitScript(5, string.format("GameMain:GetMod('CangJingGe'):SpawnBook(%d, %d)", self.it.ID, self.it.Key));
end

function tbThing:OnPutDown()
  self.it:RemoveBtnData("收藏", "res/Sprs/ui/icon_ronglian01", "bind.luaclass:GetTable():StoreEsoterica()", "收藏地图上的秘籍", nil);
  self.it:AddBtnData("收藏", "res/Sprs/ui/icon_ronglian01", "bind.luaclass:GetTable():StoreEsoterica()", "收藏地图上的秘籍", nil);
  
  self.it:RemoveBtnData("标记", "res/Sprs/ui/icon_moveto", "bind.luaclass:GetTable():SelectEsoterica()", "标记地图上符合条件的秘籍", "SysFlagCommand");
  self.it:AddBtnData("标记", "res/Sprs/ui/icon_moveto", "bind.luaclass:GetTable():SelectEsoterica()", "标记地图上符合条件的秘籍", "SysFlagCommand");
  
  self.it:RemoveBtnData("使用", nil, "bind.luaclass:GetTable():SelectNpc2Use()", "使用藏经阁", nil);
  self.it:AddBtnData("使用", nil, "bind.luaclass:GetTable():SelectNpc2Use()", "使用藏经阁", nil);

  --根据品阶更新canwu_mult数值。
  self.canwu_mult = self:GetMultiplier();
  
end

function tbThing:OnPickUp()
  
end

--custom methods.
function tbThing:GetMultiplier()
  local result = 1;
  local school_fengshui = CS.XiaWorld.SchoolMgr.Instance.FengShui;
  if school_fengshui == g_emFengshuiRank.Worst then
    result = 0;
  end
  local it_fengshui = 0;
  local room_fengshui = 0;
  local material = 1;
  if self.it then
    it_fengshui = FENGSHUI_EFFECT[self.it.FengShui];
    if self.it.AtRoom then
      local room = self.it.AtRoom;
      room_fengshui = FENGSHUI_EFFECT[room.FengShui];
    end
    material = self.it.StuffDef.Item.BeMaterial.RateWhenBeMain or 1;
  end
  result = result * (1 - it_fengshui * IT_EFFECT) * (1 - room_fengshui * ROOM_EFFECT) * (1 - (material - 1) * MAT_EFFECT);
  return result;
end



function tbThing:SelectNpc2Use()
  CS.Wnd_SelectNpc.Instance:Select(
		WorldLua:GetSelectNpcCallback(function(rs)
			if (rs == nil or rs.Count == 0) then
				return
			end
			self:UseCangJingGe(ThingMgr:FindThingByID(rs[0]))
		end), 
	g_emNpcRank.Disciple, 1, 1, nil, nil, "指定使用角色");
end

function tbThing:UseCangJingGe(npc)
  local cjWindow = GameMain:GetMod("Windows"):GetWindow("CangJingWindow");
  cjWindow:Hide();
	cjWindow:SetUpData(npc, self);
	cjWindow:Show();
end

function tbThing:SelectEsoterica()
  local cjWindow = GameMain:GetMod("Windows"):GetWindow("SelectWindow");
  cjWindow:Hide();
  cjWindow:SetupCaller(self);
  cjWindow:Show();
end

--为了绕开游戏的限制，代码真的很难看。。。原游戏如果设置了cmd和lua的代码，则进入时只会执行lua代码而不会添加cmd，所以必须自己添加。
--取消时则只要有cmd就立即取消，不会执行lua代码。因此圈圈绕的办法就是：自己添加cmd，然后给cmd添加一个onEventFinished回调，在回调中执行取消时想做的事。。。
function tbThing:MarkEsoterica(eso_items)
  self.command = self.it:AddCommandIfNotExist("SysFlagCommand");
  self.command.EventOnFinished = function (del)
    if self.effects then
      for _,v in pairs(self.effects) do
        v:Kill();
      end
      self.effects = {};
    end
    if self.eso_items then
      for _,v in pairs(self.eso_items) do
        --v.View:HideItemRay();
      end
      self.eso_items = {};
    end
  end;
  self.effects = {};
  self.eso_items = eso_items;
  for _,v in pairs(self.eso_items) do
    local effect = world:PlayEffect(90025, v.Key, 0);
    --v.View:ShowItemRay(CS.UnityEngine.Color(1,0,0));
    table.insert(self.effects, effect);
  end
end

function tbThing:StoreEsoterica()
  if self.effects and self.eso_items then
    for _,v in pairs(self.effects) do
      v:Kill();
    end
    for _,v in pairs(self.eso_items) do
      table.insert(self.eso_list, v.EsotericaID);
      world:FlyLineEffect(v.Key, self.it.Key, 1);
      ThingMgr:RemoveThing(v, true, false);
    end
  end
  self.it:RemoveCommand("SysFlagCommand", false);
  table.sort(self.eso_list);
end