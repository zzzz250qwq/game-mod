local tbTable = GameMain:GetMod("_SkillScript");
local tbSkill = tbTable:GetSkill("MXHZJ");



--技能释放的时候
function tbSkill:Cast(skilldef, from)

end

--技能在key点生效
function tbSkill:Apply(skilldef, key, from)

end

--技能在fightbody身上生效
function tbSkill:FightBodyApply(skilldef, fightbody, from)
	local npc = from;
	if npc.LuaHelper:GetGongName() == "Gong_WJ" then
			if npc.PropertyMgr:FindModifier("WJ_Esoterica_Core") ~= nil then
				if npc.PropertyMgr:FindModifier("WJ_Esoterica_Core").Stack >= 1 then
					npc.PropertyMgr:FindModifier("WJ_Esoterica_Core"):UpdateStack(-1);
					npc:AddLing(0.08 * npc.MaxLing )
				end
			end
	end
end

--技能产生的子弹在pos点爆炸
function tbSkill:MissileBomb(skilldef, pos, from)
	print("OnMissileBomb")
end

--数值加值
function tbSkill:GetValueAddv(skilldef, fightbody, from)
	print("OnGetValueAddv")
end

function tbSkill:FlyCheck(skilldef, keys, from)
	print("FlyCheck")
	return 0;
end