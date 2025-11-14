local tbThing = GameMain:GetMod("ThingHelper"):GetThing("BloodPool");
local BloodLUA = GameMain:GetMod("BloodLUA");
local time = 0;
local treetime =  0;
local flag = 0;
local BodyTime = {[0] = 20 , 50 , 120 , 300 , 800, 2000}
local BodyValue = {[0] = {0.1,0.1,0.0001},
		{0.25,0.25,0.0003},
		{0.5,0.5,0.0007},
		{0.85,0.85,0.0012},
		{1.4,1.4,0.0020},
		{2,2,0.005}}


function tbThing:OnStep(dt)

local id = self.it.ID;
local key = self.it.Key;
self:BodyStep(dt)
BloodLUA:UpdateRate(id)

treetime = treetime + dt;
if treetime >= 1 then
treetime = 0;
self:TreeExp()
end

time = time + dt;
if time >= 4 then
time = 0;
self:BPSetDesc();
if flag == 0 then
self.it.def.Element.Value = BloodLUA:GetSelfData()[1];
self.it.def.Ling.AddionLing = BloodLUA:GetSelfData()[2];
self.it.def.Ling.LingSource = BloodLUA:GetSelfData()[3];
flag = 1;
end
end
end

function tbThing:BodyStep(dt)
local id = self.it.ID;
local body = BloodLUA:GetTBody();
local bodyprocess = BloodLUA:GetBodyProcess();
if bodyprocess ~= nil then
if #bodyprocess ~= 0 then
for k,v in pairs(bodyprocess) do
bodyprocess[k][2] = bodyprocess[k][2] + dt;
if bodyprocess[k][2] >= BodyTime[bodyprocess[k][1]] then
body[bodyprocess[k][1]][1] = body[bodyprocess[k][1]][1] + 1;
self.it.def.Element.Value = self.it.def.Element.Value + BodyValue[bodyprocess[k][1]][1];
self.it.def.Ling.AddionLing = self.it.def.Ling.AddionLing + BodyValue[bodyprocess[k][1]][2];
self.it.def.Ling.LingSource = self.it.def.Ling.LingSource + BodyValue[bodyprocess[k][1]][3];
table.remove(bodyprocess,k)
end
end
end
end
end

function tbThing:TreeExp()
if self.it.Owners ~= nil then
	if self.it.Owners.Count ~= 0 then
		local npc = self.it.Owners[0]
		if npc.Key == self.it.Key then
			if npc.LuaHelper:GetGongName() == "Gong_WJ" then
				npc.LuaHelper:AddTreeExp(self.it.def.Ling.AddionLing  * npc.LuaHelper:GetGLevel() * self.it.Rate)
			else
				world:SetRandomSeed()
				local xcrate = npc.LuaHelper:RandomInt(0,100)
				if xcrate >= npc.LuaHelper:GetGLevel() * 6 then
				npc.PropertyMgr:AddModifier("XC_Gong_QR", self.it.Rate , false , 1 );
				end
				if npc.Needs:GetNeedValue(CS.XiaWorld.g_emNeedType.MindState) <= 30 then
				npc.PropertyMgr.Practice:ChangeMode(CS.XiaWorld.g_emPracticeBehaviourKind.Quiet)
				elseif npc.Needs:GetNeedValue(CS.XiaWorld.g_emNeedType.MindState) <= 40 and npc.PropertyMgr:FindModifier("XC_Gong_QR").Stack >= 50 then
				npc.PropertyMgr:AddModifier("XC_Gong_KZ", 1 , false , 1 );
				else
				npc.LuaHelper:AddTreeExp(self.it.def.Ling.AddionLing * 0.25 * npc.LuaHelper:GetGLevel() * self.it.Rate)
				end
			end
			if self.it.Rate == 1 then
			WorldLua:PlayEffect("Effect/A/Prefabs/Projectiles/Shadow/ShadowImpactTiny", npc.ViewPos, 1);
			elseif self.it.Rate ==3 then
			WorldLua:PlayEffect("Effect/A/Prefabs/Projectiles/Shadow/ShadowImpactSmall", npc.ViewPos, 1);
			elseif self.it.Rate == 6 then
			WorldLua:PlayEffect("Effect/A/Prefabs/Projectiles/Shadow/ShadowImpactNormal", npc.ViewPos, 1);
			elseif self.it.Rate == 9 then
			WorldLua:PlayEffect("Effect/A/Prefabs/Projectiles/Shadow/ShadowImpactMega", npc.ViewPos, 1);
			elseif self.it.Rate == 12 then
			WorldLua:PlayEffect("Effect/A/Prefabs/Pillar Blast/ShadowPillarBlast", npc.ViewPos, 1);
			else
			end
		end
	end
end
end

function tbThing:BPSetDesc()
local pool = self.it;
local body = BloodLUA:GetTBody();
if pool.Owners.Count ~= 0 then
pool:SetDesc("\n[color=#00FFFF]【已炼化】:[/color]\n[color=#00FFFF]〖凡人〗:"..body[0][1].."/"..body[0][2].."[/color]\n[color=#00FFFF]〖练气〗:"..body[1][1].."/"..body[1][2].."[/color]\n[color=#00FFFF]〖结丹〗:"..body[2][1].."/"..body[2][2].."[/color]\n[color=#00FFFF]〖金丹〗:"..body[3][1].."/"..body[3][2].."[/color]\n[color=#00FFFF]〖元神〗:"..body[4][1].."/"..body[4][2].."[/color]\n[color=#00FFFF]〖真仙〗:"..body[5][1].."/"..body[5][2].."[/color]");
else
pool:SetDesc("\n[color=#00FFFF]【请添加归属者】[/color]\n[color=#00FFFF]【已炼化】:[/color]\n[color=#00FFFF]〖凡人〗:"..body[0][1].."/"..body[0][2].."[/color]\n[color=#00FFFF]〖练气〗:"..body[1][1].."/"..body[1][2].."[/color]\n[color=#00FFFF]〖结丹〗:"..body[2][1].."/"..body[2][2].."[/color]\n[color=#00FFFF]〖金丹〗:"..body[3][1].."/"..body[3][2].."[/color]\n[color=#00FFFF]〖元神〗:"..body[4][1].."/"..body[4][2].."[/color]\n[color=#00FFFF]〖真仙〗:"..body[5][1].."/"..body[5][2].."[/color]");
end
pool.def.Ling.AddionLing = body[0][1] * BodyValue[0][1] + body[1][1] * BodyValue[1][1] + body[2][1] * BodyValue[2][1] + body[3][1] * BodyValue[3][1] + body[4][1] * BodyValue[4][1] + body[5][1] * BodyValue[5][1]
pool.def.Element.Value =  body[0][1] * BodyValue[0][2] + body[1][1] * BodyValue[1][2] + body[2][1] * BodyValue[2][2] + body[3][1] * BodyValue[3][2] + body[4][1] * BodyValue[4][2] + body[5][1] * BodyValue[5][2]
pool.def.Ling.LingSource = body[0][1] * BodyValue[0][3] + body[1][1] * BodyValue[1][3] + body[2][1] * BodyValue[2][3] + body[3][1] * BodyValue[3][3] + body[4][1] * BodyValue[4][3] + body[5][1] * BodyValue[5][3]
end






