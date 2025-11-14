local SJSAVE = GameMain:GetMod("SJ_Save");
local SJ = {["Fabao"] = 0, ["Skill"] = 0 , ["Barrier"] = 0}




function SJSAVE:GetSJTable(STRING)
	return SJ[STRING];
end

function SJSAVE:AddSJTable(STRING,NUM,ID)
	local npc = ThingMgr:FindThingByID(ID);
	SJ[STRING] = SJ[STRING] + NUM;
	if SJ[STRING] >= 20 then
		SJ[STRING] = SJ[STRING] - 20;
		if STRING == "Fabao" then
			npc.PropertyMgr.SkillData:AddSkillLevelOverAddion(CS.XiaWorld.g_emNpcSkillType.Fabao,1)
		elseif STRING == "Skill" then
			npc.PropertyMgr.SkillData:AddSkillLevelOverAddion(CS.XiaWorld.g_emNpcSkillType.FightSkill,1)
		else
			npc.PropertyMgr.SkillData:AddSkillLevelOverAddion(CS.XiaWorld.g_emNpcSkillType.Barrier,1)
		end
	end
end

function SJSAVE:OnSave()
	local tbSave = SJ;
	return tbSave;
end

function SJSAVE:OnLoad(tbLoad)
	SJ = tbLoad;
end