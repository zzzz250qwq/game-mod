local Windows = GameMain:GetMod("Windows");--先注册一个新的MOD模块
local tbWindow = Windows:CreateWindow("SelectWindow");

--境界的ENUM转数字的索引表格。
local GLEVEL = {
  [CS.XiaWorld.g_emGongStageLevel.None] = 0,
  [CS.XiaWorld.g_emGongStageLevel.Qi] = 1,
  [CS.XiaWorld.g_emGongStageLevel.Dan1] = 2,
  [CS.XiaWorld.g_emGongStageLevel.Dan2] = 3,
  [CS.XiaWorld.g_emGongStageLevel.God] = 4,
  [CS.XiaWorld.g_emGongStageLevel.God2] = 5,
};
  
--属性的ENUM转数字。
local ELEMENT = {
  [CS.XiaWorld.g_emElementKind.None] = 0,
  [CS.XiaWorld.g_emElementKind.Jin] = 1,
  [CS.XiaWorld.g_emElementKind.Mu] = 2,
  [CS.XiaWorld.g_emElementKind.Shui] = 3,
  [CS.XiaWorld.g_emElementKind.Huo] = 4,
  [CS.XiaWorld.g_emElementKind.Tu] = 5,
};

-- fixed interfaces.
function tbWindow:OnInit()
  self.window.contentPane =  UIPackage.CreateObject("CangJingGe", "SelectWindow");--载入UI包里的窗口
  self.window.closeButton = self:GetChild("frame"):GetChild("n5");
  self:GetChild("frame").title = "请选择秘籍筛选条件";
  
  self.enter = self:GetChild("enter");
  
  self.rc = self:GetChild("rc");
  self.ec = self:GetChild("ec");
  self.lc = self:GetChild("lc");
  
  self.rc_index = 0;
  self.ec_index = 0;
  self.lc_index = 0;
  
  local onComboChanged = function ()
    self.rc_index = self.rc.selectedIndex
    self.ec_index = self.ec.selectedIndex
    self.lc_index = self.lc.selectedIndex
  end
  
  self.rc.onChanged:Add(onComboChanged);
  self.ec.onChanged:Add(onComboChanged);
  self.lc.onChanged:Add(onComboChanged);
  
  self.enter.data = self;
  self.enter.onClick:Add(onEnterClick);
  self.window:Center();
  
end

function tbWindow:OnShowUpdate()
  
end

function tbWindow:OnShown()
  
end

function tbWindow:OnUpdate(dt)

end

-- 关闭窗口时，将新的kept_data的key（即秘籍的名称）保存为storage.eso_list。
function tbWindow:OnHide()
  
end

-- custom methods.
function tbWindow:SetupCaller(caller)
  self.caller = caller;
end

--callback.
function onEnterClick(context)
  local self = context.sender.data;
  local things = ThingMgr:GetThingList(g_emThingType.Item);
  local esos = {};
  for _,v in pairs(things) do
    if v.def.Name == "Item_Esoterica" and v.AtG and v.EsotericaID then
      local eso = CS.XiaWorld.EsotericaMgr.Instance:GetSysEsoterica(v.EsotericaID);
      if eso then
        local e_match = self.ec_index == 0 or ELEMENT[eso.Element] == self.ec_index - 1;
        local l_match = self.lc_index == 0 or GLEVEL[GLevel] == self.lc_index - 1;
        local r_match = (self.rc_index == 0 and eso.IsSys) or (self.rc_index == 1 and not eso.IsSys);
        local not_youji = not string.match(eso.Name, "^YouJi.+") and not string.match(eso.Name, "^QunXianLu.+") and not string.match(eso.Name, "^ShangGuYiWen.+") and eso.Name ~= "NanGongYiCe";
        if e_match and l_match and r_match and not_youji then
          table.insert(esos, v);
        end
      end
    end
  end
  self.caller:MarkEsoterica(esos);
  self:Hide();
end