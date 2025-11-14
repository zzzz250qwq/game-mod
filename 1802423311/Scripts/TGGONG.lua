local TGGONG = GameMain:GetMod("TGGONG");--先注册一个新的MOD模块

function TGGONG:Hension()
me:AddMsg("[NAME]刚进入洞府，就感受到了一股强大的气息，但是感觉毫无恶意。");
me:AddMsg("“是有人来了吗...这都多久了？自从那次大战后...”")
me:AddMsg("[NAME]听见这个声音，想必是该洞府的主人，[NAME]知此人强大，保全之计只能尽可能不冒犯他，才方可安全离开。")
me:AddMsg("“晚辈无意破解禁制冒犯了老人家，请您能大人不记小人过，让晚辈离去。”")
me:AddMsg("只见洞府的云烟逐渐形成一位颇为年轻的修行者模样。")
me:AddMsg("“是你破解了禁制？不错，不错，看来这次我们还是有希望的，不知道其他人怎么样？”")
me:AddMsg("修行者一边打量着[NAME]一边自言自语道。")
me:AddMsg("[NAME]一头雾水，不知道修行者到底是敌是友，[IT]也不敢轻举妄动，只能静观其变。")
me:AddMsg("“我这里有一门上古功法，你是否愿意得到这门传承呢？”")
me:AddMsg("[NAME]内心深感疑惑，现在的功法非常弱鸡并且修炼极其之慢，倘若能得到上古功法，自身实力必定大幅提升，虽然不清楚这个修行者到底有何居心，但是试试总没什么事吧。")
me:AddMsg("“晚辈十分荣幸获得该传承，请大能传授。”")
me:AddMsg("“但是修行这门功法后，你必须要担当一份使命，不知你是否有这样的魄力？”")
me:AddMsg("“晚辈洗耳恭听！”")
me:AddMsg("“这件事要从开天辟地说起...天地开辟之间一丝鸿蒙之力传入修行界，我原本只是一个普通人，没有道根意味着无法修行任何功法，但是这鸿蒙之力无意间被我所得到，使我道根重铸，从此可以修行功法，并且实力突飞猛进，但是此时，第一次仙魔大战开启，无数真仙与巨魔陨落于此，我也不得不被卷入该次战争，凭借鸿蒙之力以及我根据该力量所创的太古鸿蒙诀，在此次战争中力挽狂澜，成功与其他几位上古仙人压制住了魔族，不幸的是，其他几位仙人在此次战争中陨落，包括上古七大族中的六族的大能也如此，魔族也因此元气大伤，关于此战所引发的烛龙苏醒我认为其中有问题，随即我便飞升上界调查真相，故将此传承留下，以防下次魔族进攻之时抵挡不住，你将作为仙界压轴的底牌，此次定要将魔族打散，切忌不要将烛龙再次唤醒，否则天下大乱！”")
me:AddMsg("[NAME]听完之后一脸懵逼，自己只是个普通人，怎么突然要拯救仙界。")
me:AddMsg("[NAME]刚想说什么，突然年轻修行者说，既然你得到传承，就要肩负责任！每层大境界你都可以来此洞府获得我的宝物传承。")
me:AddMsg("”还有一件事！记得大成之后，每年去10次合欢派惹事！这件事一定不能忘！”")
me:AddMsg("随后修行者神识化为一阵烟雾消散于空中，留下一脸懵逼的[NAME]。")
local npcmgr = me.npcObj.PropertyMgr;
local npc = me.npcObj;
npc:LeaveFlying();

npc:LeaveMapExplore();

NpcMgr:RebornNpc(npc)

npc.JobEngine:ClearJob()

npcmgr.Practice:Up2Disciple("Gong_TG")

npc:LeaveFlying();
if npc.LuaHelper:CheckFeature("WuGen") == true then
npcmgr:RemoveFeature("WuGen")
end
npcmgr:AddFeature("HongMeng");
npc.LuaHelper:AddTitle("鸿蒙传人","传说中天地开辟之初的一丝鸿蒙之气所化功法的传人！",3);
end

function TGGONG:BaoZang1()
local npc = me.npcObj.PropertyMgr;
me:AddMsg("[NAME]来到洞府面前，没想到禁制自动解开，[NAME]马上进入洞府，只见洞府琳琅满目，别有洞天。[NAME]赶紧把这层宝藏收入怀中。（仙人之魂画外音：这些丹药你拿去吧，对你修炼大有帮助。）");
me:DropAwardItem("Item_Dan_JingYuan2",10);
me:DropAwardItem("Item_Dan_CalmDown",10);
me:DropAwardItem("Item_Dan_Ling",10);
me:DropAwardItem("Item_Dan_PracticeRate",10);
me:DropAwardItem("Item_Dan_PracticeSpeed",10);
me:DropAwardItem("Item_Dan_CureJinDamage",3);
me:DropAwardItem("Item_Dan_CureMuDamage",3);
me:DropAwardItem("Item_Dan_CureShuiDamage",3);
me:DropAwardItem("Item_Dan_CureHuoDamage",3);
me:DropAwardItem("Item_Dan_CureTuDamage",3);
me:TriggerStory("Secrets_TG");
npc:SetPropertyOverwrite("NpcFight_FabaoNum",2)
world:SetWorldFlag(288,2);
end

function TGGONG:BaoZang2()
local npc = me.npcObj.PropertyMgr;
me:AddMsg("[NAME]来到洞府面前，没想到禁制自动解开，[NAME]马上进入洞府，只见洞府琳琅满目，别有洞天。[NAME]赶紧把这层宝藏收入怀中。（仙人之魂画外音：我怕你等等被别人打得太惨，给你多留点宝贝。）");
me:DropAwardItem("Item_Dan_TreeEXP",1);
me:DropAwardItem("Item_JinEssence",3);
me:DropAwardItem("Item_MuEssence",3);
me:DropAwardItem("Item_ShuiEssence",3);
me:DropAwardItem("Item_HuoEssence",3);
me:DropAwardItem("Item_TuEssence",3);
me:DropAwardItem("Item_ThunderAir",5);
npc:SetPropertyOverwrite("NpcFight_FabaoNum",3)
me:TriggerStory("Secrets_TG");
world:SetWorldFlag(288,3);
end

function TGGONG:BaoZang3()
local npc = me.npcObj.PropertyMgr;
me:AddMsg("[NAME]来到洞府面前，没想到禁制自动解开，[NAME]马上进入洞府，只见洞府琳琅满目，别有洞天。[NAME]赶紧把这层宝藏收入怀中。（仙人之魂画外音：小子，你突破会需要这些的。）");
me:DropAwardItem("Item_Dan_IncreaseLife3",3);
me:DropAwardItem("Item_Dan_ExtremeLofty",3);
me:DropAwardItem("Item_Dan_HundredRefine",3);
me:DropAwardItem("Item_SoulPearl",5);
me:DropAwardItem("Item_Dan_TreeEXP",5);
me:DropAwardItem("Item_ThunderAir",5);
npc:SetPropertyOverwrite("NpcFight_FabaoNum",4)
me:TriggerStory("Secrets_TG");
world:SetWorldFlag(288,4)
end

function TGGONG:BaoZang4()
local npc = me.npcObj.PropertyMgr;
me:AddMsg("[NAME]来到洞府面前，没想到禁制自动解开，[NAME]马上进入洞府，只见洞府琳琅满目，别有洞天。[NAME]赶紧把这层宝藏收入怀中。（仙人之魂画外音：貌似没有什么能够给你的了，也就这些剩下来的，你看着用吧。）");
me:DropAwardItem("Item_BossLong_Lin",1);
me:DropAwardItem("Item_Dan_TreeEXP",5);
me:DropAwardItem("Item_BenYuan_None",1);
me:DropAwardItem("Item_BenYuan_Jin",1);
me:DropAwardItem("Item_BenYuan_Mu",1);
me:DropAwardItem("Item_BenYuan_Shui",1);
me:DropAwardItem("Item_BenYuan_Huo",1);
me:DropAwardItem("Item_BenYuan_Tu",1);
me:DropAwardItem("Item_QieDaoGuo",1);
me:TriggerStory("Secrets_TG");
npc:SetPropertyOverwrite("NpcFight_FabaoNum",5)
world:SetWorldFlag(288,5)
end

function TGGONG:BaoZang5()
local npc = me.npcObj.PropertyMgr;
me:AddMsg("[NAME]来到洞府面前，没想到禁制自动解开，[NAME]马上进入洞府，只见洞府琳琅满目，别有洞天。[NAME]赶紧把最后一层宝藏收入怀中。没想到仙人洞府这么富，比起其他仙人的洞府好多了。（仙人之魂画外音：你见其他仙人飞升不带法宝的吗，他们飞升后连毛都不剩，我算好的了。）我这里还有一把曾经的神剑，你拿去用吧，能不能认你为主，就看你自己了。");
me:DropAwardItem("Item_Dan_TreeEXP",10);
me:DropAwardItem("Item_BenYuan_None",2);
me:DropAwardItem("Item_QieDaoGuo",2);
me:DropAwardItem("Item_TGSJ",1)
me:TriggerStory("Secrets_TG");
npc:SetPropertyOverwrite("NpcFight_FabaoNum",6);
world:SetWorldFlag(288,6);
end

function TGGONG:AgainJust()
local flag = 0;
for i = 0,ThingMgr.NpcList.Count-1,1 do

local npc= ThingMgr.NpcList[i];

if npc.IsDisciple== true and npc.Camp == g_emFightCamp.Player then
if npc.LuaHelper:GetGongName() == "Gong_TG" then
flag = 1;
end
end

end
if flag == 0 and world:GetWorldFlag(288) ~= 0 then
return true;
else
return false;
end
end