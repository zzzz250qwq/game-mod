local BloodLUA = GameMain:GetMod("BloodLUA");
local Body = {[0] = {0,0} , [1] = {0,0} , [2] = {0,0} , [3] = {0,0} , [4] = {0,0} , [5] = {0,0}}
local BodyProcess = {}
local POOLKEY = {0}
local value = 0;
local addionling = 0;
local lingsource = 0;
local buildingid = 0;

function BloodLUA:GetBody(id)
local Pool = ThingMgr:FindThingByID(id)
local Count = ThingMgr.NpcList.Count
for i=0,Count - 1,1 do
	if ThingMgr.NpcList[i].Camp ~= CS.XiaWorld.Fight.g_emFightCamp.Player and ThingMgr.NpcList[i].IsDeath == true then
	world:FlyLineEffect(ThingMgr.NpcList[i].Pos, Pool.Pos ,5,function(p)WorldLua:PlayEffect("Effect/A/Prefabs/Projectiles/Fire/FireProjectileNormal",Pool.Pos, 3);end
		, "#DC143C80", nil, nil, "Effect/A/Prefabs/Projectiles/Fire/FireProjectileSmall");
			if ThingMgr.NpcList[i].PropertyMgr.Practice.GongStateLevel == CS.XiaWorld.g_emGongStageLevel.God2 then
			BloodLUA:AddTBody(5)
			elseif ThingMgr.NpcList[i].PropertyMgr.Practice.GongStateLevel == CS.XiaWorld.g_emGongStageLevel.God then
			BloodLUA:AddTBody(4)
			elseif ThingMgr.NpcList[i].PropertyMgr.Practice.GongStateLevel == CS.XiaWorld.g_emGongStageLevel.Dan2 then
			BloodLUA:AddTBody(3)
			elseif ThingMgr.NpcList[i].PropertyMgr.Practice.GongStateLevel == CS.XiaWorld.g_emGongStageLevel.Dan1 then
			BloodLUA:AddTBody(2)
			elseif ThingMgr.NpcList[i].PropertyMgr.Practice.GongStateLevel == CS.XiaWorld.g_emGongStageLevel.Qi then
			BloodLUA:AddTBody(1)
			else
			BloodLUA:AddTBody(0)
			end
	ThingMgr.NpcList[i].Equip:UnEquipAll()
	ThingMgr:RemoveThing(ThingMgr.NpcList[i])
	end
end
end

--GameMain:GetMod("BloodLUA"):UpdateSoil(world:GetSelectThing().Key,3)
function BloodLUA:UpdateSoil(Key,R)
local List = GridMgr:GetEllipse(GridMgr:Key2P(Key)[0] - R , GridMgr:Key2P(Key)[1] - R, GridMgr:Key2P(Key)[0] + R ,GridMgr:Key2P(Key)[1] + R)
for k,v in pairs(List) do
Map.Terrain:FullTerrain(v,"BloodSoil");
end
local List2 = GridMgr:GetEllipse(GridMgr:Key2P(Key)[0] - R + 2 , GridMgr:Key2P(Key)[1] - R + 2 , GridMgr:Key2P(Key)[0] + R - 2 ,GridMgr:Key2P(Key)[1] + R - 2)
for k,v in pairs(List2) do
Map.Terrain:FullTerrain(v,"DeepBloodSoil");
end
--[[
local List3 = GridMgr:GetEllipse(GridMgr:Key2P(Key)[0] - R + 2 , GridMgr:Key2P(Key)[1] - R + 2 , GridMgr:Key2P(Key)[0] + R - 2 ,GridMgr:Key2P(Key)[1] + R - 2)
for k,v in pairs(List3) do
Map.Terrain:FullTerrain(v,"DeepBloodSoil");
end

local List4 = GridMgr:GetEllipse(GridMgr:Key2P(Key)[0] - R + 2 , GridMgr:Key2P(Key)[1] - R + 2 , GridMgr:Key2P(Key)[0] + R - 2 ,GridMgr:Key2P(Key)[1] + R - 2)
for k,v in pairs(List4) do
Map.Terrain:FullTerrain(v,"DeepBloodSoil");
end

local List5 = GridMgr:GetEllipse(GridMgr:Key2P(Key)[0] - R + 2 , GridMgr:Key2P(Key)[1] - R + 2 , GridMgr:Key2P(Key)[0] + R - 2 ,GridMgr:Key2P(Key)[1] + R - 2)
for k,v in pairs(List5) do
Map.Terrain:FullTerrain(v,"DeepBloodSoil");
end
]]--
end

--world:GetSelectThing().def.Ling.AddionLing =1000
--GameMain:GetMod("BloodLUA"):UpdateRate(world:GetSelectThing().ID)
function BloodLUA:UpdateRate(id)
local Pool = ThingMgr:FindThingByID(id)
local CurLing = Pool.def.Ling.AddionLing;
local rate = Pool.Rate;
local lingv = Pool.LingV;
value = Pool.def.Element.Value;
addionling = Pool.def.Ling.AddionLing;
lingsource = Pool.def.Ling.LingSource;
POOLKEY[1] = Pool.Key;

if (CurLing >= 5 and rate == 0) then
Pool:BuildFinish()
ThingMgr:RemoveThing(Pool)
local ID = ThingMgr:AddBuildingThing(POOLKEY[1],"BloodPool1",nil,nil).ID
BloodLUA:GETDATA(ID,2,lingv,value,addionling,lingsource)

elseif (CurLing >= 50 and rate == 1) then
Pool:BuildFinish()
ThingMgr:RemoveThing(Pool)
local ID = ThingMgr:AddBuildingThing(POOLKEY[1],"BloodPool2",nil,nil).ID
BloodLUA:GETDATA(ID,4,lingv,value,addionling,lingsource)


elseif (CurLing >= 100 and rate == 3) then
Pool:BuildFinish()
ThingMgr:RemoveThing(Pool)
local ID = ThingMgr:AddBuildingThing(POOLKEY[1],"BloodPool3",nil,nil).ID
BloodLUA:GETDATA(ID,6,lingv,value,addionling,lingsource)

elseif (CurLing >= 250 and rate == 6) then
Pool:BuildFinish()
ThingMgr:RemoveThing(Pool)
local ID = ThingMgr:AddBuildingThing(POOLKEY[1],"BloodPool4",nil,nil).ID
BloodLUA:GETDATA(ID,8,lingv,value,addionling,lingsource)

elseif (CurLing >= 500 and rate == 9) then
Pool:BuildFinish()
ThingMgr:RemoveThing(Pool)
local ID = ThingMgr:AddBuildingThing(POOLKEY[1],"BloodPool5",nil,nil).ID
BloodLUA:GETDATA(ID,10,lingv,value,addionling,lingsource)

else
end

end

function BloodLUA:GETDATA(id,R,lingv,value,addionling,lingsource)
local pool = ThingMgr:FindThingByID(id)
buildingid = id;
pool:AddLing(lingv)
pool.def.Element.Value = value
pool.def.Ling.AddionLing = addionling
pool.def.Ling.LingSource = lingsource
BloodLUA:UpdateSoil(pool.Key,R)
end

function BloodLUA:GetTBody()
	return Body;
end

function BloodLUA:AddTBody(index)
	Body[index][2] = Body[index][2] + 1;
	table.insert(BodyProcess,1,{index,0})
end

function BloodLUA:GetBodyProcess()
	return BodyProcess;
end

function BloodLUA:GetSelfData()
	local data = {value , addionling , lingsource}
	return data;
end

function BloodLUA:GetBuildingID()
	return buildingid;
end

function BloodLUA:OnSave()
	if buildingid ~= 0 then
	local pool = ThingMgr:FindThingByID(buildingid)
	local tbSave = {["Index0"] = Body , ["Index1"] = BodyProcess , ["Index2"] = pool.def.Element.Value , ["Index3"] = pool.def.Ling.AddionLing , ["Index4"] = pool.def.Ling.LingSource  , ["Index5"] = buildingid};
	return tbSave;
	end
end

function BloodLUA:OnLoad(tbLoad)
	if tbLoad ~= nil then
	Body = tbLoad["Index0"];
	BodyProcess = tbLoad["Index1"];
	value = tbLoad["Index2"];
	addionling = tbLoad["Index3"];
	lingsource = tbLoad["Index4"];
	buildingid = tbLoad["Index5"];
	end
end