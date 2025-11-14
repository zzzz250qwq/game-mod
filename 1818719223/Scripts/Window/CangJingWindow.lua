local Windows = GameMain:GetMod("Windows");--先注册一个新的MOD模块
local tbWindow = Windows:CreateWindow("CangJingWindow");
local CangJingGe = GameMain:GetMod("CangJingGe");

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
  print("cangjingwindow initializing!");
  self.window.contentPane =  UIPackage.CreateObject("CangJingGe", "CangJingWindow");--载入UI包里的窗口
  self.window.closeButton = self:GetChild("frame"):GetChild("n5");
  
  self.learned_btn = self:GetChild("learned_btn");
  self.kept_btn = self:GetChild("kept_btn");
  self.canwu_num = self:GetChild("canwu_num");
  self.learned_list = self:GetChild("learned");
  self.kept_list = self:GetChild("kept");
  self.user_name = self:GetChild("user_name");
  self.element = self.window.contentPane:GetController("element");
  self.jingjie_combo = self:GetChild("jingjie");
  self.element_combo = self:GetChild("element");
  self.haslearned_combo = self:GetChild("haslearned");
  self.shanchu = self:GetChild("shanchu");
  self.quchu = self:GetChild("quchu");
  self.select_all_kept = self:GetChild("select_all_k");
  self.select_all_learned = self:GetChild("select_all_l");
  self.ljingjie_combo = self:GetChild("l_jingjie");
  self.lelement_combo = self:GetChild("l_element");
  
  self.kept_input = self:GetChild("kept_input");
  self.learned_input = self:GetChild("learned_input");
  
  
  self.hidden = true;
  
  --添加回调函数。
  self.learned_list.data = self;
  self.learned_btn.data = self;
  self.learned_list.onClickItem:Add(SelectLearnedItem);
  self.learned_btn.onClick:Add(ClickLearnedBtn);
  
  self.kept_list.data = self;
  self.kept_btn.data = self;
  self.kept_list.onClickItem:Add(SelectKeptItem);
  self.kept_btn.onClick:Add(ClickKeptBtn);
  
  self.jingjie_combo.data = self;
  self.element_combo.data = self;
  self.haslearned_combo.data = self;
  self.jingjie_combo.onChanged:Add(ComboChanged);
  self.element_combo.onChanged:Add(ComboChanged);
  self.haslearned_combo.onChanged:Add(ComboChanged);
  
  self.ljingjie_combo.data = self;
  self.lelement_combo.data = self;
  self.ljingjie_combo.onChanged:Add(LComboChanged);
  self.lelement_combo.onChanged:Add(LComboChanged);
  
  self.shanchu.data = self;
  self.shanchu.onClick:Add(ClickShanchuBtn);
  
  self.quchu.data = self;
  self.quchu.onClick:Add(ClickQuchuBtn);
  
  self.select_all_learned.data = self;
  self.select_all_learned.onClick:Add(ClickSALearnedBtn);
  self.select_all_kept.data = self;
  self.select_all_kept.onClick:Add(ClickSAKeptBtn);
  
  self.kept_input.onChanged:Add(function ()
    self:UpdateKeptDisplay()
  end);
  self.learned_input.onChanged:Add(function ()
    self:UpdateLearnedDisplay()
  end);
end

function tbWindow:OnShowUpdate()
  print("cangjingwindow showing or updating!");
  if self.storage and self.storage.it then
    self:GetChild("frame").title = self.storage.it:GetName(); --把窗口标题设置为藏经阁建筑的名字。
    self.element.selectedIndex = ELEMENT[self.storage.it.ElementKind]; --把窗口旁边的属性显示设置为这个藏经阁建筑的属性。
  end
  if self.npc then
    self.user_name.text = self.npc:GetName(); --把user_name文本框的显示设置为当前使用的人物名。
  end
  
  self:InitKeptData(); -- kept必须在前，因为learned要比对。
  self:InitLearnedData();
  
  self:UpdateKeptDisplay();
  self:UpdateLearnedDisplay();
  
  self:UpdateCanwu(); --更新参悟值的显示。
end

function tbWindow:OnShown()
  
end

function tbWindow:OnUpdate(dt)

end

-- 关闭窗口时，将新的kept_data的key（即秘籍的名称）保存为storage.eso_list。
function tbWindow:OnHide()
  if self.kept_data and self.storage then
    self.storage.eso_list = {};
    for key, _ in pairs(self.kept_data) do
      table.insert(self.storage.eso_list, key);
    end
  end
end

-- custom methods.
function tbWindow:SetUpData(npc, storage)
  self.npc = npc;
  self.storage = storage;
end

--现阶段的参悟计算方法：
--基础倍率由藏经阁建筑决定，每个建筑的倍率不同。具体计算方法请参照那边的脚本。
--而每个秘籍的倍率根据藏经阁的属性而发生改变，具体参照本脚本最开始处定义的恒量表格。
function tbWindow:UpdateCanwu()
  local selected = self.kept_list:GetSelection();
  local needed = 0;
  local accum_daoheng = 0;
  if selected and selected.Count > 0 then
    --尝试寻找秘籍并且计算所需参悟。
    for _, index in pairs(selected) do
      local item = self.kept_list:GetChildAt(index);
      if item  and not item.grayed then --选择的项目不能为灰色。灰色不计算，选择灰色只是为了管理。
        local eso = CS.XiaWorld.EsotericaMgr.Instance:GetEsoterica(item.name);
        if eso and self.npc and self.npc.PropertyMgr.Practice and self.storage and self.storage.it then
          local canwu, daoheng = CalculateCanWu(eso, self.npc.PropertyMgr.Practice, accum_daoheng);
          local mult = self:CalculateMultiplier(eso.Element);
          needed = needed + canwu * mult;
          accum_daoheng = accum_daoheng + daoheng;
        end
      end
    end
  end
  needed = math.floor(needed);
  local avail_canwu = 0;
  if self.npc then
    avail_canwu = math.floor(self.npc.LuaHelper:GetTreeExp());
  end
  local text = string.format("%d / %d", needed, avail_canwu);
  self.canwu_num.text = text;
  if needed > avail_canwu or avail_canwu == 0 then
    self.canwu_num.color = CS.UnityEngine.Color.red;
    return false;
  else
    self.canwu_num.color = CS.UnityEngine.Color.black;
    return true;
  end
end

--用于打开窗口时的初始化，从角色载入所有秘籍。
--采用完整保存策略，仅在显示时保证重复的不出现。
--保存EsotericaData而不是Template以应对系统随机生成的蓝色秘籍。
function tbWindow:InitLearnedData()
  self.learned_data = {}; -- data是EsotericaDef的列表。
  -- 读取使用藏经阁的人的所有已学秘籍。
  if self.npc then
    -- 功法树里的秘籍。
    local learned_tree = self.npc.PropertyMgr.Practice.LearnedTreeV;
    if learned_tree and learned_tree.Count > 0 then
      for k, _ in pairs(learned_tree) do
        local def = CS.XiaWorld.PracticeMgr.Instance.SkillTree:GetDef(k);
        if def then
          local sys_eso = CS.XiaWorld.EsotericaMgr.Instance:GetSysEsoterica(def.Esoterica);
          if sys_eso then
            self.learned_data[sys_eso.Name] = sys_eso;
          end
        end
      end
    end
    -- 额外的秘籍。筛除游记类书本。
    local extra_eso = self.npc.PropertyMgr.Practice.EsotericaV;
    if extra_eso and extra_eso.Count > 0 then
      for value, _ in pairs(extra_eso) do
        if not string.match(value, "^YouJi.+") and not string.match(value, "^QunXianLu.+") and not string.match(value, "^ShangGuYiWen.+") and value ~= "NanGongYiCe" then
          local eso =  CS.XiaWorld.EsotericaMgr.Instance:GetEsoterica(value);
          if eso then
            self.learned_data[eso.Name] = eso;
          end
        end
      end
    end
  end
  -- 最后按字母排序。
  table.sort(self.learned_data);
end

--应对0.9527更新：不再显示hide=2的升华秘籍。
function tbWindow:UpdateLearnedDisplay()
  self.learned_list:RemoveChildrenToPool();
  if self.learned_data then
    table.sort(self.learned_data);
    for key, eso in pairs(self.learned_data) do
      --只显示kept_data内没有的秘籍。
      local not_learned = self.kept_data ~= nil and self.kept_data[key] == nil;
      local jingjie_match = (self.ljingjie_combo.selectedIndex == 0) or (self.ljingjie_combo.selectedIndex == GLEVEL[eso.GLevel]); --选0是显示所有，选其他则对应相应境界。
      local element_match = (self.lelement_combo.selectedIndex == 0) or (self.lelement_combo.selectedIndex - 1 == ELEMENT[eso.Element]); --选0是显示所有，选其他则索引减一是元素的索引。
      local name_match = string.find(eso.DisplayName, self.learned_input.text);
      if jingjie_match and element_match and not_learned and name_match ~= nil then
        local eso_temp = CS.XiaWorld.EsotericaMgr.Instance:GetEsotericaTemplate(eso.TID);
        local eso_show = CangJingGe.ShengHua or eso_temp.Hide ~= 2;
        if eso_temp and eso_show then
          local desc = eso_temp.Desc or "";
          local effect_desc = eso_temp:GetEffectDesc(eso, nil) or "";
          local display_name = eso.DisplayName or eso.Name or "";
          local daoheng = eso.Difficulty or 0;
          local cur_item = self.learned_list:AddItemFromPool();
          cur_item.name = eso.Name;
          cur_item.icon = eso_temp:GetIcon();
          cur_item.title = display_name;
          cur_item.tooltips = string.format("[%s]\n需要道行：%s\n%s\n<font color=#9e6404 size=10>%s</font>\n", display_name, daoheng, desc, effect_desc);
          cur_item:GetController("element").selectedIndex = ELEMENT[eso.Element];
        end
      end
    end
  end
end

--用于打开窗口时的初始化，从传递来的storage对象的eso_list里读取秘籍名称，并且建立kept_data列表。
--由于藏经阁的列表应该保持完整，所以此处采取不筛除策略。仅在后续的UpdateDisplay中将重复的项目给disable掉（变灰）。
-- 现在改为储存EsotericaData而不是EsotericaTemplate，这样可以储存系统随机的蓝色秘籍。
function tbWindow:InitKeptData()
  self.kept_data = {};
  if self.storage and self.storage.eso_list then
    for _, name in pairs(self.storage.eso_list) do
      local eso =  CS.XiaWorld.EsotericaMgr.Instance:GetEsoterica(name);
      if eso then
        self.kept_data[eso.Name] = eso;
      end
    end
  end
  -- 最后按字母排序。
  table.sort(self.kept_data);
end

-- 遍历kept_data列表，并且与learned_data列表比对，重复或者境界需求太高的则变灰（仍然可选，方便删除的管理）。
-- 同时调用三个COMBOBOX的数据，筛除不需要显示的东西。
--应对0.9527更新：不再显示hide=2的升华秘籍。
function tbWindow:UpdateKeptDisplay()
  self.kept_list:RemoveChildrenToPool();
  local gong_level = 0;
  if self.npc and self.npc.PropertyMgr.Practice then
    gong_level = GLEVEL[self.npc.PropertyMgr.Practice.GongStateLevel];
  end
  if self.kept_data then
    table.sort(self.kept_data);
    for key, eso in pairs(self.kept_data) do
      local learned = self.learned_data ~= nil and self.learned_data[key] ~= nil;
      local jingjie_match = (self.jingjie_combo.selectedIndex == 0) or (self.jingjie_combo.selectedIndex == GLEVEL[eso.GLevel]); --选0是显示所有，选其他则对应相应境界。
      local element_match = (self.element_combo.selectedIndex == 0) or (self.element_combo.selectedIndex - 1 == ELEMENT[eso.Element]); --选0是显示所有，选其他则索引减一是元素的索引。
      local name_match = string.find(eso.DisplayName, self.kept_input.text);
      local haslearned_match = false;
      if self.haslearned_combo.selectedIndex == 0 then --选项是所有，因此所有都会显示。
        haslearned_match = true;
      elseif self.haslearned_combo.selectedIndex == 1 then --选项是已学，因此只显示已学的。
        haslearned_match = learned;
      else --选项是未学，因此只显示未学的。
        haslearned_match = not learned;
      end
      if jingjie_match and element_match and haslearned_match and name_match ~= nil then --只显示combobox里选择的内容。
        local eso_temp = CS.XiaWorld.EsotericaMgr.Instance:GetEsotericaTemplate(eso.TID);
        local grayed = false;
        if learned or GLEVEL[eso.GLevel] > gong_level then --这里判定人物是否已学或境界不够，学习过或者境界超出的会变灰。
          grayed = true;
        end
        if self.npc and not CangJingGe.HuChi and eso_temp.Mutex then
          for _, v in pairs(eso_temp.Mutex) do
            if self.npc.PropertyMgr.Practice:CheckIsLearnedEsoteric(v) then
              grayed = true;
              break;
            end
          end
        end
        local eso_show = CangJingGe.ShengHua or eso_temp.Hide ~= 2;
        if eso_temp and eso_show then
          local desc = eso_temp.Desc or "";
          local effect_desc = eso_temp:GetEffectDesc(eso, nil) or "";
          local display_name = eso.DisplayName or eso.Name or "";
          local mult = 1;
          local color_string = "000000";
          if self.storage and self.storage.it then
            mult = self:CalculateMultiplier(eso.Element);
            color_string = GetColorString(mult);
          end
          local daoheng = eso.Difficulty or 0;
          local cur_item = self.kept_list:AddItemFromPool();
          cur_item.name = eso.Name;
          cur_item.icon = eso_temp:GetIcon();
          cur_item.title = display_name;
          cur_item.tooltips = string.format("[%s]\n<font color=#%s size=11>参悟倍率：%4.2fx</font>\n需要道行：%s\n%s\n<font color=#9e6404 size=10>%s</font>\n", display_name, color_string, mult, daoheng, desc, effect_desc);
          cur_item.grayed = grayed;
          cur_item:GetController("element").selectedIndex = ELEMENT[eso.Element];
        end
      end
    end
  end
end

--根据秘籍的属性来计算参悟需求的倍率值。
function tbWindow:CalculateMultiplier(eso_element)
  local storage_element = self.storage.it.ElementKind;
  local relation = CS.XiaWorld.GameDefine.CheckElementRelation(eso_element, storage_element);
  local result = self.storage.canwu_mult;
  if storage_element == CS.XiaWorld.g_emElementKind.None or eso_element == CS.XiaWorld.g_emElementKind.None then
    result = result * 1; -- 任意一边是无属性都不能享受加成，当然也不会受惩罚。
  elseif relation == CS.XiaWorld.g_emElementRelation.Same then
    result = result * 0.8; -- 帮关系可以享受八折。
  elseif relation == CS.XiaWorld.g_emElementRelation.Born then
    result = result * 0.6; -- 生关系可以六折。
  elseif relation == CS.XiaWorld.g_emElementRelation.Contrary then
    result = result * 1.5; -- 克关系则要多消耗50%参悟。
  else
    result = result * 1.2; -- 节约时间，耗泄关系都会受到20%参悟消耗的惩罚。
  end
  return result;
end

-- callback functions.
function SelectLearnedItem(context)
  local self = context.sender.data;
  local selected = self.learned_list:GetSelection();
  if selected and selected.Count > 0 then
    self.learned_btn.enabled = true;
  else
    self.learned_btn.enabled = false;
  end
end

function SelectKeptItem(context)
  local self = context.sender.data;
  local selected = self.kept_list:GetSelection();
  self.kept_btn.enabled = self:UpdateCanwu() and selected and selected.Count > 0;
end

function ClickLearnedBtn(context)
  local self = context.sender.data;
  local selected = self.learned_list:GetSelection();
  if selected and selected.Count > 0 then
    for _, index in pairs(selected) do
      local item = self.learned_list:GetChildAt(index);
      if item then
        local eso = CS.XiaWorld.EsotericaMgr.Instance:GetEsoterica(item.name);
        if eso then
          self.kept_data[eso.Name] = eso;
        end
      end
    end
  end
  
  self.learned_list:ClearSelection();
  self.learned_btn.enabled = false;
  self.select_all_learned.selected = false;

  self:UpdateLearnedDisplay();
  self:UpdateKeptDisplay();
end

--按下学习秘籍的按钮，真实学习秘籍的方法。
function ClickKeptBtn(context)
  local self = context.sender.data;
  local selected = self.kept_list:GetSelection();
  if selected and selected.Count > 0 then
    for _, index in pairs(selected) do
      local item = self.kept_list:GetChildAt(index);
      if item and not item.grayed and self.npc and self.npc.PropertyMgr.Practice then --灰色的就算选了也不做数。选择灰色的只是为了管理。
        local eso = CS.XiaWorld.EsotericaMgr.Instance:GetEsoterica(item.name);
        if eso then
          --实际学习的代码。LuaHelper:LearnEsoteric居然不减参悟还不能设置。。。这东西啥用。。。
          --因此我改成自己用practice的接口了。
          if self.storage and self.storage.it then
            local mult = self:CalculateMultiplier(eso.Element);
            LearnEsotericaEx(self.npc, eso.Name, mult);
          end
          --并且更新学习过的列表。
          self.learned_data[eso.Name] = eso;
        end
      end
    end
  end
  
  self.kept_list:ClearSelection();
  self.kept_btn.enabled = false;
  self.select_all_kept.selected = false;
  self:UpdateCanwu();

  self:UpdateLearnedDisplay();
  self:UpdateKeptDisplay();
end

--筛选的下拉列表改变时，我们仅仅只是更新display。
function ComboChanged(context)
  context.sender.data:UpdateKeptDisplay();
end
function LComboChanged(context)
  context.sender.data:UpdateLearnedDisplay();
end

--删除选中的项目。
function ClickShanchuBtn(context)
  local self = context.sender.data;
  local selected = self.kept_list:GetSelection();
  if selected and selected.Count > 0 then
     for _, index in pairs(selected) do
      local item = self.kept_list:GetChildAt(index);
      self.kept_data[item.name] = nil; --从kept_data表格中删除。
    end
  end
  self.kept_list:ClearSelection();
  self.kept_btn.enabled = false;
  self.select_all_kept.selected = false;
  self:UpdateCanwu();

  self:UpdateLearnedDisplay();
  self:UpdateKeptDisplay();
end

function ClickQuchuBtn(context)
  local self = context.sender.data;
  local selected = self.kept_list:GetSelection();
  if self.storage.it and selected and selected.Count > 0 then
    for _, index in pairs(selected) do
      local item = self.kept_list:GetChildAt(index);
      local itemThing = ThingMgr:AddSysEsotericaItem(0, item.name, Map);
      if itemThing then
        Map:DropItem(itemThing, self.storage.it.Key, true);
        self.kept_data[item.name] = nil; --从kept_data表格中删除。
      end
    end
  end
  self.kept_list:ClearSelection();
  self.kept_btn.enabled = false;
  self.select_all_kept.selected = false;
  self:UpdateCanwu();

  self:UpdateLearnedDisplay();
  self:UpdateKeptDisplay();
end

function ClickSALearnedBtn(context)
  local self = context.sender.data;
  if context.sender.selected then
    self.learned_list:SelectAll();
    self.learned_btn.enabled = true;
  else
    self.learned_list:SelectNone();
    self.learned_btn.enabled = false;
  end
end

function ClickSAKeptBtn(context)
  local self = context.sender.data;
  if context.sender.selected then
    self.kept_list:SelectAll();
    self.kept_btn.enabled = self:UpdateCanwu() and self.kept_list:GetSelection() and self.kept_list:GetSelection().Count > 0;
  else
    self.kept_list:SelectNone();
    self.kept_btn.enabled = self:UpdateCanwu() and self.kept_list:GetSelection() and self.kept_list:GetSelection().Count > 0;
  end
end

-- utility functions.
--三个参数分别是EsotericaData，NpcPractice，和此次预测累计增加的道行（没有计入practice里的）。
--返回两个值，第一个是计算得的参悟值，第二个是此次增加的道行。
function CalculateCanWu(eso, practice, accum_daoheng)
  accum_daoheng = accum_daoheng or 0;
  if eso and practice then
    local diff_add = 1 + GameEventMgr:GetCurDriver().TreeExpAddtion;
    local prospective_daoheng = practice:GetDaoHang() + accum_daoheng;
    local real_daoheng = eso:GetRealDifficulty(practice.Gong.ElementKind);
    local result = real_daoheng * (400 + 2 * prospective_daoheng * prospective_daoheng) * diff_add;
    return result,real_daoheng;
  else
    return 0,0;
  end
end

function GetColorString(mult)
  if mult > 1 then
    return "ff0000";
  elseif mult == 1 then
    return "000000";
  elseif mult > 0.5 then
    return "996600";
  else
    return "006600";
  end
end

function LearnEsotericaEx(npc, id, mult)
  this = npc.PropertyMgr.Practice;
  PracticeMgr = CS.XiaWorld.PracticeMgr;
  EsotericaMgr = CS.XiaWorld.EsotericaMgr;
  gongTree = PracticeMgr.Instance.SkillTree:GetGongTree(this.Gong.Name);
  if gongTree then
    for _, name in pairs(gongTree) do
      def = PracticeMgr.Instance.SkillTree:GetDef(name);
      if def.Esoterica == id then
        if not this:IsLearnedTreeUnit(name) then
          this:LearnTreeNode(def, mult, true, false);
          return;
        end
      end
    end
  end
  sysEsoterica = EsotericaMgr.Instance:GetSysEsoterica(id);
  EsotericaMgr.Instance:EsotericaFinish(npc, id, true, true);
  num = this:GetTreeExpNeed(sysEsoterica:GetRealDifficulty(this.Gong.ElementKind)) * mult;
  this:AddTreeExp(-num, false);
  this:AddDaoHang(sysEsoterica:GetRealDifficulty(this.Gong.ElementKind));
  this:AddEsotericaList(id);
end
