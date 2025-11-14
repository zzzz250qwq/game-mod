local WJGONG = GameMain:GetMod("WJGONG");
local flag = 0;
local time = 0;

function WJGONG:OnStep(dt)
if flag == 0 then
time = time + dt;
if time >= 5 then
ThingMgr:GetDef(CS.XiaWorld.g_emThingType.Item,"JieCloud").LingMax = 1000000000;
flag = 1;
end
end
end

function WJGONG:Hension()
me:AddMsg("[NAME]向前探索，心境逐渐紊乱起来，但[NAME]丝毫没有畏惧深渊对他的影响。")
me:AddMsg("突然深渊中传来一阵怪异的声音......")
me:AddMsg("“想不到又有人前来此处进行给我打牙祭！”")
me:AddMsg("[NAME]停下了脚步，不敢轻举妄动，却由于实力过差，当即晕倒。")
me:AddMsg("“奇怪？怎么我感觉到这股气息与我魔界中人有点接近，难道你是魔界的人？”")
me:AddMsg("只见深渊中传来一股吸力将[NAME]吸入深渊......")
me:AddMsg("原来是有我魔族血脉之人，看来这次的计划要靠你来实现了......")
me:AddMsg("当[NAME]醒来后，发现自己已经身处门派，但自己的力量开始与修仙界截然不同。")
me:AddMsg("[NAME]脑海中出现了一些奇怪的画面，同时也得知自己获得了一份顶级传承。")
me:AddMsg("[NAME]血脉中的力量开始激活，但[NAME]不能轻易暴露。")
local npcmgr = me.npcObj.PropertyMgr;
local npc = me.npcObj;
npc:LeaveFlying();

npc:LeaveMapExplore();

NpcMgr:RebornNpc(npc)

npc.JobEngine:ClearJob()

npcmgr.Practice:Up2Disciple("Gong_WJ")

npc:LeaveFlying();
if npc.LuaHelper:CheckFeature("DemonBlood") == true then
npcmgr:RemoveFeature("DemonBlood")
end
npcmgr:AddFeature("MoShen");
npc.LuaHelper:AddTitle("魔神传人","传说中魔界之主魔神至高无上的顶级传承——【无极魔典】的传人！",3);
end

function WJGONG:AgainJust()
local flag = 0;
for i = 0,ThingMgr.NpcList.Count-1,1 do

local npc= ThingMgr.NpcList[i];

if npc.IsDisciple== true and npc.Camp == g_emFightCamp.Player then
if npc.LuaHelper:GetGongName() == "Gong_WJ" then
flag = 1;
end
end

end
if flag == 0 and world:GetWorldFlag(292) ~= 0 then
return true;
else
return false;
end
end

function WJGONG:BrokenOne()
local zj = me.npcObj;
zj:LeaveMapExplore();

zj:LeaveFlying();
local npc = CS.XiaWorld.NpcRandomMechine.RandomNpc("Human");

NpcMgr:AddNpc(npc,500,Map,CS.XiaWorld.Fight.g_emFightCamp.Enemy);

ThingMgr:EquptNpc(npc,9,CS.XiaWorld.g_emNpcRichLable.Richest);

npc:AddTitle("傀尸宗弟子",0,CS.XiaWorld.g_emNpcTitleType.Normal,3)
npc:AddLing(9999999);
npc.FightBody.AutoNext = true;
npc.FightBody.IsAttacker = true;
npc.FightBody.AttackWait = 10;
npc.FightBody.AttackTime = 10000;
npc.TargetMode = 2;
npc.EnemyType = CS.XiaWorld.Fight.g_emEnemyType.Attacker;
for i=0,6,1 do
local npc = CS.XiaWorld.NpcRandomMechine.RandomNpc("Human");

NpcMgr:AddNpc(npc,500 + 50*i,Map,CS.XiaWorld.Fight.g_emFightCamp.Enemy);

ThingMgr:EquptNpc(npc,5,CS.XiaWorld.g_emNpcRichLable.Normal);

npc:SetName("[尸傀]·"..npc:GetName())
npc.BodyColor = 4;
npc:AddLing(9999999);
npc.FightBody.AutoNext = true;
npc.FightBody.IsAttacker = true;
npc.FightBody.AttackWait = 10;
npc.FightBody.AttackTime = 10000;
npc.TargetMode = 2;
npc.EnemyType = CS.XiaWorld.Fight.g_emEnemyType.Attacker;
end
end


function WJGONG:Broken1()--周围城镇修士前来
local zj = me.npcObj;
zj:LeaveMapExplore();

zj:LeaveFlying();
for i=1,12,1 do
local npc = CS.XiaWorld.NpcRandomMechine.RandomNpc("Human");

NpcMgr:AddNpc(npc,500 + 50*i,Map,CS.XiaWorld.Fight.g_emFightCamp.Enemy);

ThingMgr:EquptNpc(npc, i ,CS.XiaWorld.g_emNpcRichLable.Poorest);

npc:AddTitle("附近散修",0,CS.XiaWorld.g_emNpcTitleType.Normal,0)
npc:AddLing(9999999);
npc.FightBody.AutoNext = true;
npc.FightBody.IsAttacker = true;
npc.FightBody.AttackWait = 10;
npc.FightBody.AttackTime = 10000;
npc.TargetMode = 2;
npc.EnemyType = CS.XiaWorld.Fight.g_emEnemyType.Attacker;
end
end

function WJGONG:Broken2()--周围普通弟子前来
local zj = me.npcObj;
local pai = {1,2,4,5,6,7}
zj:LeaveMapExplore();

zj:LeaveFlying();
for i=1,6,1 do
for k=1,3,1 do
local npc = CS.XiaWorld.NpcRandomMechine.RandomNpc("Human");

local schoolname = world:GetSchoolName(pai[i])
NpcMgr:AddNpc(npc,500 + 50 * i + 20 * k,Map,CS.XiaWorld.Fight.g_emFightCamp.Enemy);

ThingMgr:EquptNpc(npc,7,CS.XiaWorld.g_emNpcRichLable.Poor);

npc:AddTitle(schoolname.."弟子",0,CS.XiaWorld.g_emNpcTitleType.Normal,1)
npc:AddLing(9999999);
npc.FightBody.AutoNext = true;
npc.FightBody.IsAttacker = true;
npc.FightBody.AttackWait = 10;
npc.FightBody.AttackTime = 10000;
npc.TargetMode = 2;
npc.EnemyType = CS.XiaWorld.Fight.g_emEnemyType.Attacker;
end
end
end

function WJGONG:Broken3()--周围门派精英前来
local zj = me.npcObj;
local pai = {1,2,4,5,6,7}
zj:LeaveMapExplore();

zj:LeaveFlying();
for i=1,6,1 do
for k=1,2,1 do
local npc = CS.XiaWorld.NpcRandomMechine.RandomNpc("Human");

local schoolname = world:GetSchoolName(pai[i])
NpcMgr:AddNpc(npc,500 + 50* i + 50 * k ,Map,CS.XiaWorld.Fight.g_emFightCamp.Enemy);

ThingMgr:EquptNpc(npc,9,CS.XiaWorld.g_emNpcRichLable.Normal);

npc:AddTitle(schoolname.."精英",0,CS.XiaWorld.g_emNpcTitleType.Normal,2)
npc:AddLing(9999999);
npc.FightBody.AutoNext = true;
npc.FightBody.IsAttacker = true;
npc.FightBody.AttackWait = 10;
npc.FightBody.AttackTime = 10000;
npc.TargetMode = 2;
npc.EnemyType = CS.XiaWorld.Fight.g_emEnemyType.Attacker;
end
end
end

function WJGONG:Broken4()--周围大弟子前来
local zj = me.npcObj;
local pai = {1,2,4,5,6,7}
zj:LeaveMapExplore();

zj:LeaveFlying();
for i=1,6,1 do
local npc = CS.XiaWorld.NpcRandomMechine.RandomNpc("Human");

local schoolname = world:GetSchoolName(pai[i])
NpcMgr:AddNpc(npc,500 + 50*i,Map,CS.XiaWorld.Fight.g_emFightCamp.Enemy);

ThingMgr:EquptNpc(npc,11,CS.XiaWorld.g_emNpcRichLable.Rich);

npc:AddTitle(schoolname.."大弟子",0,CS.XiaWorld.g_emNpcTitleType.Normal,4)
npc.PropertyMgr:AddModifier("Gong_Thunder3")

npc:AddLing(9999999);
npc.FightBody.AutoNext = true;
npc.FightBody.IsAttacker = true;
npc.FightBody.AttackWait = 10;
npc.FightBody.AttackTime = 10000;
npc.TargetMode = 2;
npc.EnemyType = CS.XiaWorld.Fight.g_emEnemyType.Attacker;
end
for i=1,6,1 do
local npc = CS.XiaWorld.NpcRandomMechine.RandomNpc("Human");

local schoolname = world:GetSchoolName(pai[i])
NpcMgr:AddNpc(npc,500 + 55*i,Map,CS.XiaWorld.Fight.g_emFightCamp.Enemy);

ThingMgr:EquptNpc(npc,10,CS.XiaWorld.g_emNpcRichLable.Rich);

npc:AddTitle(schoolname.."二弟子",0,CS.XiaWorld.g_emNpcTitleType.Normal,3)
npc.PropertyMgr:AddModifier("Gong_Thunder2")

npc:AddLing(9999999);
npc.FightBody.AutoNext = true;
npc.FightBody.IsAttacker = true;
npc.FightBody.AttackWait = 10;
npc.FightBody.AttackTime = 10000;
npc.TargetMode = 2;
npc.EnemyType = CS.XiaWorld.Fight.g_emEnemyType.Attacker;
end
for i=1,6,1 do
local npc = CS.XiaWorld.NpcRandomMechine.RandomNpc("Human");

local schoolname = world:GetSchoolName(pai[i])
NpcMgr:AddNpc(npc,500 + 60*i,Map,CS.XiaWorld.Fight.g_emFightCamp.Enemy);

ThingMgr:EquptNpc(npc,9,CS.XiaWorld.g_emNpcRichLable.Rich);

npc:AddTitle(schoolname.."三弟子",0,CS.XiaWorld.g_emNpcTitleType.Normal,3)
npc.PropertyMgr:AddModifier("Gong_Thunder1")

npc:AddLing(9999999);
npc.FightBody.AutoNext = true;
npc.FightBody.IsAttacker = true;
npc.FightBody.AttackWait = 10;
npc.FightBody.AttackTime = 10000;
npc.TargetMode = 2;
npc.EnemyType = CS.XiaWorld.Fight.g_emEnemyType.Attacker;
end
end

function WJGONG:Broken5()--周围长老前来
local zj = me.npcObj;
local pai = {1,2,4,5,6,7}
zj:LeaveMapExplore();

zj:LeaveFlying();
for i=1,6,1 do
for k=1,4,1 do
local npc = CS.XiaWorld.NpcRandomMechine.RandomNpc("Human");

local schoolname = world:GetSchoolName(pai[i])
NpcMgr:AddNpc(npc,500 + 50 * i + 50 * k,Map,CS.XiaWorld.Fight.g_emFightCamp.Enemy);

ThingMgr:EquptNpc(npc,12,CS.XiaWorld.g_emNpcRichLable.Rich);

npc:AddTitle(schoolname.."长老",0,CS.XiaWorld.g_emNpcTitleType.Normal,3)
npc.PropertyMgr:AddModifier("Gong_Thunder3")

npc:AddLing(9999999);
npc.FightBody.AutoNext = true;
npc.FightBody.IsAttacker = true;
npc.FightBody.AttackWait = 10;
npc.FightBody.AttackTime = 10000;
npc.TargetMode = 2;
npc.EnemyType = CS.XiaWorld.Fight.g_emEnemyType.Attacker;
end
end
end

function WJGONG:Broken6()--周围掌门前来
local zj = me.npcObj;
local pai = {1,2,4,5,6,7}
zj:LeaveMapExplore();

zj:LeaveFlying();
for i=1,6,1 do
local npc = CS.XiaWorld.NpcRandomMechine.RandomNpc("Human");

npc.PropertyMgr.Practice.GodCount = 1
local schoolname = world:GetSchoolName(pai[i])
local name = CS.XiaWorld.SchoolGlobleMgr.Instance:GetSchoolData(pai[i]).GMaster
NpcMgr:AddNpc(npc,500 + 50*i,Map,CS.XiaWorld.Fight.g_emFightCamp.Enemy);

ThingMgr:EquptNpc(npc,12,CS.XiaWorld.g_emNpcRichLable.Richest);

npc:AddTitle(schoolname.."掌门",0,CS.XiaWorld.g_emNpcTitleType.Normal,4)
npc.PropertyMgr:AddModifier("Modifier_SpNpc_BasePropertie")

npc.PropertyMgr:AddModifier("Modifier_SpNpc_BaseFightPropertie");

npc:SetName(name)
npc:AddLing(9999999);
npc.FightBody.AutoNext = true;
npc.FightBody.IsAttacker = true;
npc.FightBody.AttackWait = 10;
npc.FightBody.AttackTime = 10000;
npc.TargetMode = 2;
npc.EnemyType = CS.XiaWorld.Fight.g_emEnemyType.Attacker;
end
end

function WJGONG:Broken71()--【真仙难度】
local zj = me.npcObj;
zj:LeaveMapExplore();

zj:LeaveFlying();
local npc = CS.XiaWorld.NpcRandomMechine.RandomNpc("Human");
npc.PropertyMgr:SetSex(CS.XiaWorld.g_emNpcSex.Male)
NpcMgr:AddNpc(npc,2600,Map,CS.XiaWorld.Fight.g_emFightCamp.Enemy);
ThingMgr:EquptNpc(npc,12,CS.XiaWorld.g_emNpcRichLable.Richest,false,false,10,10000000);
npc:ChangeRank(CS.XiaWorld.g_emNpcRank.Normal)
npc.PropertyMgr.Practice:ChangeGong("Gong_TG");
npc.PropertyMgr.Practice.GodCount = 1
while(npc.LuaHelper:GetGLevel() ~= 12)
do
npc.PropertyMgr.Practice:AddPractice(9999999)
npc.PropertyMgr.Practice:BrokenNeck();
if npc.LuaHelper:GetGLevel() == 12 then
while(npc.PropertyMgr.Practice.StageValue ~= npc.PropertyMgr.Practice.CurStage.Value)
do
npc.PropertyMgr.Practice:AddPractice(20000000)
npc.PropertyMgr.Practice:BrokenNeck();
end
end
end
npc.PropertyMgr.Practice:MakeGold(25000000);
npc.PropertyMgr.Practice:RandomTree();
npc.PropertyMgr.Practice.GodCount = 9
npc:AddTitle("太古仙人残影")
npc:SetName("卓文")
npc.PropertyMgr:AddFeature("WuGen");
npc.PropertyMgr:AddModifier("Modifier_SpNpc_BasePropertie")

npc.PropertyMgr:AddModifier("Modifier_SpNpc_BaseFightPropertie");

npc.PropertyMgr:AddModifier("Modifier_SpNpc_Ling");

npc.PropertyMgr:AddModifier("Modifier_SpNpc_Shield");

npc.PropertyMgr:AddModifier("Modifier_SpNpc_FabaoAtk");

npc.PropertyMgr:AddModifier("Modifier_SpNpc_FabaoSpeed");

npc.PropertyMgr:AddModifier("Modifier_SpNpc_FabaoDisp");

npc.PropertyMgr:AddModifier("Modifier_SpNpc_FabaoNum");

npc.PropertyMgr:AddModifier("Modifier_SpNpc_FightSkillCD");
npc:AddMaxAge(99999)
npc:AddLing(99999999);
npc.PropertyMgr:SetPropertyOverwrite("NpcFight_FabaoNum",6)
npc.Equip:UnEquipItem(CS.XiaWorld.g_emEquipType.AtkFabao,false)
local fabaoname = {"四象真火剑","天龙涅槃剑","天外星罗剑","金刚紫雾剑","青龙爆碎剑","紫霄炼狱剑"}
for i=1,6,1 do
local item =CS.XiaWorld.ItemRandomMachine.RandomFabao(CS.XiaWorld.g_emItemLable.FightFabao,0,12,100,"Item_WeaponSword","Item_StarEssence",10)
npc.map:DropItem(item,npc.Key,true,true,false,true,5);
item:SetName(fabaoname[i]);
item.Fabao:SetProperty(CS.XiaWorld.Fight.g_emFaBaoP.AttackPower,250)
item.Fabao:SetProperty(CS.XiaWorld.Fight.g_emFaBaoP.Scale,2)
item.Fabao:SetProperty(CS.XiaWorld.Fight.g_emFaBaoP.LingRecover,10000)
item.Fabao:SetProperty(CS.XiaWorld.Fight.g_emFaBaoP.MaxLing,100000)
item:SetDesc("[size=11][color=#41F202]           【六把法器之一】            [/size][/color][size=12][color=#FF9C0A][/size][/color]   传说中太古仙人留下的六把法器之一，每一把的威力都极强无比，没想到竟然没有带到上界，反而留下在修仙界中的残影手里。");
npc:EquipItem(item,CS.XiaWorld.g_emEquipType.None)
end
npc.FightBody.AutoNext = true;
npc.FightBody.IsAttacker = true;
npc.FightBody.AttackWait = 20;
npc.FightBody.AttackTime = 100;
npc.TargetMode = 2;
npc.EnemyType = CS.XiaWorld.Fight.g_emEnemyType.Attacker;
end

function WJGONG:Broken72()--【困难难度】
local zj = me.npcObj;
zj:LeaveMapExplore();

zj:LeaveFlying();
local npc = CS.XiaWorld.NpcRandomMechine.RandomNpc("Human");
npc.PropertyMgr:SetSex(CS.XiaWorld.g_emNpcSex.Male)
NpcMgr:AddNpc(npc,2600,Map,CS.XiaWorld.Fight.g_emFightCamp.Enemy);
ThingMgr:EquptNpc(npc,12,CS.XiaWorld.g_emNpcRichLable.Richest,false,false,5);
npc:ChangeRank(CS.XiaWorld.g_emNpcRank.Normal)
npc.PropertyMgr.Practice:ChangeGong("Gong_TG");
npc.PropertyMgr.Practice.GodCount = 1
while(npc.LuaHelper:GetGLevel() ~= 12)
do
npc.PropertyMgr.Practice:AddPractice(9999999)
npc.PropertyMgr.Practice:BrokenNeck();
if npc.LuaHelper:GetGLevel() == 12 then
while(npc.PropertyMgr.Practice.StageValue ~= npc.PropertyMgr.Practice.CurStage.Value)
do
npc.PropertyMgr.Practice:AddPractice(20000000)
npc.PropertyMgr.Practice:BrokenNeck();
end
end
end
npc.PropertyMgr.Practice:MakeGold(10000000);
npc.PropertyMgr.Practice:RandomTree();
npc.PropertyMgr.Practice.GodCount = 9
npc:AddTitle("太古仙人残影")
npc:SetName("卓文")
npc.PropertyMgr:AddFeature("WuGen");
npc.PropertyMgr:AddModifier("Modifier_SpNpc_BasePropertie")

npc.PropertyMgr:AddModifier("Modifier_SpNpc_BaseFightPropertie");

npc.PropertyMgr:AddModifier("Modifier_SpNpc_Ling");

npc.PropertyMgr:AddModifier("Modifier_SpNpc_Shield");

npc:AddMaxAge(99999)
npc:AddLing(99999999);
npc.PropertyMgr:SetPropertyOverwrite("NpcFight_FabaoNum",6)
npc.Equip:UnEquipItem(CS.XiaWorld.g_emEquipType.AtkFabao,false)
local fabaoname = {"四象真火剑","天龙涅槃剑","天外星罗剑","金刚紫雾剑","青龙爆碎剑","紫霄炼狱剑"}
for i=1,6,1 do
local item =CS.XiaWorld.ItemRandomMachine.RandomFabao(CS.XiaWorld.g_emItemLable.FightFabao,0,12,100,"Item_WeaponSword","Item_StarEssence",10)
npc.map:DropItem(item,npc.Key,true,true,false,true,5);
item:SetName(fabaoname[i]);
item.Fabao:SetProperty(CS.XiaWorld.Fight.g_emFaBaoP.AttackPower,180)
item.Fabao:SetProperty(CS.XiaWorld.Fight.g_emFaBaoP.Scale,2)
item.Fabao:SetProperty(CS.XiaWorld.Fight.g_emFaBaoP.LingRecover,5000)
item.Fabao:SetProperty(CS.XiaWorld.Fight.g_emFaBaoP.MaxLing,50000)
item:SetDesc("[size=11][color=#41F202]           【六把法器之一】            [/size][/color][size=12][color=#FF9C0A][/size][/color]   传说中太古仙人留下的六把法器之一，每一把的威力都极强无比，没想到竟然没有带到上界，反而留下在修仙界中的残影手里。");
npc:EquipItem(item,CS.XiaWorld.g_emEquipType.None)
end
npc.FightBody.AutoNext = true;
npc.FightBody.IsAttacker = true;
npc.FightBody.AttackWait = 20;
npc.FightBody.AttackTime = 100;
npc.TargetMode = 2;
npc.EnemyType = CS.XiaWorld.Fight.g_emEnemyType.Attacker;
end

function WJGONG:Broken73()--【普通难度】
local zj = me.npcObj;
zj:LeaveMapExplore();

zj:LeaveFlying();
local npc = CS.XiaWorld.NpcRandomMechine.RandomNpc("Human");
npc.PropertyMgr:SetSex(CS.XiaWorld.g_emNpcSex.Male)
NpcMgr:AddNpc(npc,2600,Map,CS.XiaWorld.Fight.g_emFightCamp.Enemy);
ThingMgr:EquptNpc(npc,12,CS.XiaWorld.g_emNpcRichLable.Richest,false,false,3);
npc:ChangeRank(CS.XiaWorld.g_emNpcRank.Normal)
npc.PropertyMgr.Practice:ChangeGong("Gong_TG");
npc.PropertyMgr.Practice.GodCount = 1
while(npc.LuaHelper:GetGLevel() ~= 12)
do
npc.PropertyMgr.Practice:AddPractice(9999999)
npc.PropertyMgr.Practice:BrokenNeck();
if npc.LuaHelper:GetGLevel() == 12 then
while(npc.PropertyMgr.Practice.StageValue ~= npc.PropertyMgr.Practice.CurStage.Value)
do
npc.PropertyMgr.Practice:AddPractice(20000000)
npc.PropertyMgr.Practice:BrokenNeck();
end
end
end
npc.PropertyMgr.Practice:MakeGold(10000000);
npc.PropertyMgr.Practice:RandomTree();
npc.PropertyMgr.Practice.GodCount = 9
npc:AddTitle("太古仙人残影")
npc:SetName("卓文")
npc.PropertyMgr:AddFeature("WuGen");
npc:AddMaxAge(99999)
npc:AddLing(99999999);
npc.PropertyMgr:SetPropertyOverwrite("NpcFight_FabaoNum",6)
npc.Equip:UnEquipItem(CS.XiaWorld.g_emEquipType.AtkFabao,false)
local fabaoname = {"四象真火剑","天龙涅槃剑","天外星罗剑","金刚紫雾剑","青龙爆碎剑","紫霄炼狱剑"}
for i=1,6,1 do
local item =CS.XiaWorld.ItemRandomMachine.RandomFabao(CS.XiaWorld.g_emItemLable.FightFabao,0,12,100,"Item_WeaponSword","Item_StarEssence",10)
npc.map:DropItem(item,npc.Key,true,true,false,true,5);
item:SetName(fabaoname[i]);
item.Fabao:SetProperty(CS.XiaWorld.Fight.g_emFaBaoP.AttackPower,120)
item.Fabao:SetProperty(CS.XiaWorld.Fight.g_emFaBaoP.Scale,2)
item.Fabao:SetProperty(CS.XiaWorld.Fight.g_emFaBaoP.LingRecover,2500)
item.Fabao:SetProperty(CS.XiaWorld.Fight.g_emFaBaoP.MaxLing,25000)
item:SetDesc("[size=11][color=#41F202]           【六把法器之一】            [/size][/color][size=12][color=#FF9C0A][/size][/color]   传说中太古仙人留下的六把法器之一，每一把的威力都极强无比，没想到竟然没有带到上界，反而留下在修仙界中的残影手里。");
npc:EquipItem(item,CS.XiaWorld.g_emEquipType.None)
end
npc.FightBody.AutoNext = true;
npc.FightBody.IsAttacker = true;
npc.FightBody.AttackWait = 20;
npc.FightBody.AttackTime = 100;
npc.TargetMode = 2;
npc.EnemyType = CS.XiaWorld.Fight.g_emEnemyType.Attacker;
end


function WJGONG:Broken74()--【简单难度】
local zj = me.npcObj;
zj:LeaveMapExplore();

zj:LeaveFlying();
local npc = CS.XiaWorld.NpcRandomMechine.RandomNpc("Human");
npc.PropertyMgr:SetSex(CS.XiaWorld.g_emNpcSex.Male)
NpcMgr:AddNpc(npc,2600,Map,CS.XiaWorld.Fight.g_emFightCamp.Enemy);
ThingMgr:EquptNpc(npc,12,CS.XiaWorld.g_emNpcRichLable.Richest);
npc:ChangeRank(CS.XiaWorld.g_emNpcRank.Normal)
npc.PropertyMgr.Practice:ChangeGong("Gong_TG");
npc.PropertyMgr.Practice.GodCount = 1
while(npc.LuaHelper:GetGLevel() ~= 12)
do
npc.PropertyMgr.Practice:AddPractice(9999999)
npc.PropertyMgr.Practice:BrokenNeck();
if npc.LuaHelper:GetGLevel() == 12 then
while(npc.PropertyMgr.Practice.StageValue ~= npc.PropertyMgr.Practice.CurStage.Value)
do
npc.PropertyMgr.Practice:AddPractice(20000000)
npc.PropertyMgr.Practice:BrokenNeck();
end
end
end
npc.PropertyMgr.Practice:MakeGold(10000000);
npc.PropertyMgr.Practice:RandomTree();
npc.PropertyMgr.Practice.GodCount = 9
npc:AddTitle("太古仙人残影")
npc:SetName("卓文")
npc.PropertyMgr:AddFeature("WuGen");
npc:AddMaxAge(99999)
npc:AddLing(99999999);
npc.PropertyMgr:SetPropertyOverwrite("NpcFight_FabaoNum",6)
npc.Equip:UnEquipItem(CS.XiaWorld.g_emEquipType.AtkFabao,false)
local fabaoname = {"四象真火剑","天龙涅槃剑","天外星罗剑","金刚紫雾剑","青龙爆碎剑","紫霄炼狱剑"}
for i=1,6,1 do
local item =CS.XiaWorld.ItemRandomMachine.RandomFabao(CS.XiaWorld.g_emItemLable.FightFabao,0,12,100,"Item_WeaponSword","Item_StarEssence",10)
npc.map:DropItem(item,npc.Key,true,true,false,true,5);
item:SetName(fabaoname[i]);
item.Fabao:SetProperty(CS.XiaWorld.Fight.g_emFaBaoP.AttackPower,80)
item.Fabao:SetProperty(CS.XiaWorld.Fight.g_emFaBaoP.Scale,2)
item.Fabao:SetProperty(CS.XiaWorld.Fight.g_emFaBaoP.LingRecover,1000)
item.Fabao:SetProperty(CS.XiaWorld.Fight.g_emFaBaoP.MaxLing,10000)
item:SetDesc("[size=11][color=#41F202]           【六把法器之一】            [/size][/color][size=12][color=#FF9C0A][/size][/color]   传说中太古仙人留下的六把法器之一，每一把的威力都极强无比，没想到竟然没有带到上界，反而留下在修仙界中的残影手里。");
npc:EquipItem(item,CS.XiaWorld.g_emEquipType.None)
end
npc.FightBody.AutoNext = true;
npc.FightBody.IsAttacker = true;
npc.FightBody.AttackWait = 20;
npc.FightBody.AttackTime = 100;
npc.TargetMode = 2;
npc.EnemyType = CS.XiaWorld.Fight.g_emEnemyType.Attacker;
end


function WJGONG:DayEnmey(stage,score,goldling,num)
local enemy = CS.XiaWorld.NpcRandomMechine.RandomNpc("Human");

NpcMgr:AddNpc(enemy, 600 ,Map,CS.XiaWorld.Fight.g_emFightCamp.Enemy);

ThingMgr:EquptNpc(enemy,stage,CS.XiaWorld.g_emNpcRichLable.Richest,false,false,3,score * 0.5 + goldling * 0.1 );

if num == 2 then
enemy:AddTitle("【正派人士】",0,CS.XiaWorld.g_emNpcTitleType.Normal,3)
else
enemy:AddTitle("【邪派人士】",0,CS.XiaWorld.g_emNpcTitleType.Normal,3)
end
enemy.PropertyMgr.Practice:MakeGold(goldling * 0.1);
enemy:AddLing(9999999);
enemy.FightBody.AutoNext = true;
enemy.FightBody.IsAttacker = true;
enemy.FightBody.AttackWait = 10;
enemy.FightBody.AttackTime = 10000;
enemy.TargetMode = 2;
enemy.EnemyType = CS.XiaWorld.Fight.g_emEnemyType.Attacker;
end

function WJGONG:DayFriend(stage,score,goldling,num)
local enemy = CS.XiaWorld.NpcRandomMechine.RandomNpc("Human");

NpcMgr:AddNpc(enemy, 600 ,Map,CS.XiaWorld.Fight.g_emFightCamp.Friend);

ThingMgr:EquptNpc(enemy,stage,CS.XiaWorld.g_emNpcRichLable.Richest,false,false,3,score * 0.5 + goldling * 0.1 );

if num == 2 then
enemy:AddTitle("【邪派人士】",0,CS.XiaWorld.g_emNpcTitleType.Normal,3)
else
enemy:AddTitle("【正派人士】",0,CS.XiaWorld.g_emNpcTitleType.Normal,3)
end
enemy.PropertyMgr.Practice:MakeGold(goldling * 0.1);
enemy:ChangeRank(CS.XiaWorld.g_emNpcRank.Disciple)
enemy.PropertyMgr:AddModifier("SysVistorModifier");
enemy.PropertyMgr:FindModifier("SysVistorModifier").Duration = 1500
enemy:AddLing(9999999);
end

function WJGONG:StageEnemy(stage,score,goldling)
for i=0,5,1 do
local enemy = CS.XiaWorld.NpcRandomMechine.RandomNpc("Human");

NpcMgr:AddNpc(enemy, 600 + 50 * i ,Map,CS.XiaWorld.Fight.g_emFightCamp.Enemy);

ThingMgr:EquptNpc(enemy,stage,CS.XiaWorld.g_emNpcRichLable.Richest,false,false,3,score * 0.5 + goldling * 0.1 );

enemy:AddTitle("【正义人士】",0,CS.XiaWorld.g_emNpcTitleType.Normal,4)
if goldling >= 200000 then
enemy.PropertyMgr.Practice:MakeGold(200000);
else
enemy.PropertyMgr.Practice:MakeGold(0.4 * goldling );
end
enemy.PropertyMgr:AddModifier("Gong_Thunder3")

enemy:AddLing(9999999);
enemy.FightBody.AutoNext = true;
enemy.FightBody.IsAttacker = true;
enemy.FightBody.AttackWait = 10;
enemy.FightBody.AttackTime = 10000;
enemy.TargetMode = 2;
enemy.EnemyType = CS.XiaWorld.Fight.g_emEnemyType.Attacker;
end
end

function WJGONG:GuXiuEnemy(goldling)
local enemy = CS.XiaWorld.NpcRandomMechine.RandomNpc("Human");

enemy.PropertyMgr:SetPropertyOverwrite("NpcFight_FabaoNum",6);
NpcMgr:AddNpc(enemy, 600 ,Map,CS.XiaWorld.Fight.g_emFightCamp.Enemy);

ThingMgr:EquptNpc(enemy,12,CS.XiaWorld.g_emNpcRichLable.Richest,false,false, 4 , goldling );

enemy:AddTitle("【神秘古修】",0,CS.XiaWorld.g_emNpcTitleType.Normal,4)
enemy.PropertyMgr.Practice.GodCount = 1
enemy.PropertyMgr.Practice:MakeGold(goldling * 0.1);
enemy.PropertyMgr:AddModifier("Gong_Thunder3")
;
enemy.PropertyMgr:AddModifier("Modifier_SpNpc_BasePropertie")

enemy.PropertyMgr:AddModifier("Modifier_SpNpc_BaseFightPropertie");

enemy.PropertyMgr:AddModifier("Modifier_SpNpc_Ling");

enemy.PropertyMgr:AddModifier("Modifier_SpNpc_Shield");

enemy:AddLing(99999999);
enemy.FightBody.AutoNext = true;
enemy.FightBody.IsAttacker = true;
enemy.FightBody.AttackWait = 10;
enemy.FightBody.AttackTime = 10000;
enemy.TargetMode = 2;
enemy.EnemyType = CS.XiaWorld.Fight.g_emEnemyType.Attacker;
end

function WJGONG:LingStone()
if me.npcObj.IsDisciple== true then
if me.npcObj.PropertyMgr:FindModifier("WJ_LingStone_Wait") == nil then
me.npcObj.PropertyMgr.Practice:AddPractice(8000);
me.npcObj.PropertyMgr.Practice:AddTreeExp(300);
me.npcObj:AddModifier("WJ_LingStone_Wait");
end
end
end