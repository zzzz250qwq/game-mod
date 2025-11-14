local Windows = GameMain:GetMod("Windows");--先注册一个新的MOD模块
local tbWindow = Windows:CreateWindow("SettingWindow");

-- fixed interfaces.
function tbWindow:OnInit()
  self.window.contentPane =  UIPackage.CreateObject("CangJingGe", "SettingWindow");--载入UI包里的窗口
  self.window.closeButton = self:GetChild("frame"):GetChild("n5");
  self:GetChild("frame").title = "设置藏经阁";
  
  self.enter = self:GetChild("n4");
  self.shenghua = self:GetChild("n2");
  self.huchi = self:GetChild("n3");
  
  self.enter.onClick:Add(function ()
    GameMain:GetMod("CangJingGe").ShengHua = self.shenghua.selected
    GameMain:GetMod("CangJingGe").HuChi = self.huchi.selected
    self:Hide()
  end);
  
  self.window:Center();
  
end

function tbWindow:OnShowUpdate()
  self.shenghua.selected = GameMain:GetMod("CangJingGe").ShengHua;
  self.huchi.selected = GameMain:GetMod("CangJingGe").HuChi;
end

function tbWindow:OnShown()
  
end

function tbWindow:OnUpdate(dt)

end


function tbWindow:OnHide()
  
end
