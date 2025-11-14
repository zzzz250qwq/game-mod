local Save = GameMain:GetMod("WJMK_Save");
local MKtable = {}

function Save:AddTable(ID)
	MKtable[ID] = {}
	MKtable[ID]["Rate"] = 0
	MKtable[ID]["Level"] = 0
	MKtable[ID]["Skill"] ={ ["Skill1"] = 0 , ["Skill2"] = 0 , ["Skill3"] = 0 , ["Skill4"] = 0}
end

function Save:GetTable(ID)
	return MKtable[ID];
end

function Save:RemoveTable(ID)
	table.remove(MKtable,ID)
end

function Save:GetRate(Rate)
	if Rate == 0 or Rate == 1 or Rate == 2 then
	return "[color=#FFFF00]【黄】[/color]"
	elseif Rate == 3 or Rate == 4 or Rate == 5 then
	return "[color=#0000FF]【玄】[/color]"
	elseif Rate == 6 or Rate == 7 or Rate == 8 then
	return "[color=#FF00FF]【地】[/color]"
	elseif Rate == 9 or Rate == 10 or Rate == 11 then
	return "[color=#FFA500]【天】[/color]"
	else
	return "[color=#FF0000]【圣】[/color]"
	end
end

function Save:GetLevel(Level)
	if Level == 0 then
	return "[color=#FFFF00]✰[/color]"
	elseif Level == 1 then
	return "[color=#FFFF00]★[/color]"
	elseif Level == 2 then
	return "[color=#FFFF00]★✰[/color]"
	elseif Level == 3 then
	return "[color=#FFFF00]★★[/color]"
	elseif Level == 4 then
	return "[color=#FFFF00]★★✰[/color]"
	elseif Level == 5 then
	return "[color=#FFFF00]★★★[/color]"
	elseif Level == 6 then
	return "[color=#FFFF00]★★★✰[/color]"
	elseif Level == 7 then
	return "[color=#FFFF00]★★★★[/color]"
	elseif Level == 8 then
	return "[color=#FFFF00]★★★★☆[/color]"
	else
	return "[color=#FFFF00]★★★★★[/color]"
	end
end

function Save:GetSkill(number)
	if number == 1 then
	return "[color=#FF4500]【嗜血】[/color]"
	elseif number == 2 then
	return "[color=#FF4500]【强击】[/color]"
	elseif number == 3 then
	return "[color=#FF4500]【击落】[/color]"
	elseif number == 4 then
	return "[color=#FF4500]【巨化】[/color]"
	elseif number == 5 then
	return "[color=#FF4500]【坚硬】[/color]"
	elseif number == 6 then
	return "[color=#FF4500]【反甲】[/color]"
	elseif number == 7 then
	return "[color=#FF4500]【雷电】[/color]"
	elseif number == 8 then
	return "[color=#FF4500]【火焰】[/color]"
	elseif number == 9 then
	return "[color=#FF4500]【冰爆】[/color]"
	elseif number == 10 then
	return "[color=#FF4500]【地炸】[/color]"
	else
	return "[color=#FF4500]【无】[/color]"
	end
end

function Save:MKSetDesc(ID)
	local npc = ThingMgr:FindThingByID(ID)
	local Mod = GameMain:GetMod("WJMK_Save")
	local table = Mod:GetTable(ID)
	local Rate  =  table["Rate"]
	local Level = table["Level"]
	local Skill1 = table["Skill"]["Skill1"]
	local Skill2 = table["Skill"]["Skill2"]
	local Skill3 = table["Skill"]["Skill3"]
	local Skill4 = table["Skill"]["Skill4"]
	local rate = Mod:GetRate(Rate)
	local level = Mod:GetLevel(Level)
	local skill1 = Mod:GetSkill(Skill1)
	local skill2 = Mod:GetSkill(Skill2)
	local skill3 = Mod:GetSkill(Skill3)
	local skill4 = Mod:GetSkill(Skill4)
	npc:SetDesc("[color=#00FFFF]〖阶级〗[/color]："..rate.."\n[color=#00FFFF]〖星级〗[/color]："..level.."\n[color=#00FFFF]〖特技〗[/color]："..skill1.."\n[color=#00FFFF]〖特技〗[/color]："..skill2.."\n[color=#00FFFF]〖特技〗[/color]："..skill3.."\n[color=#00FFFF]〖特技〗[/color]："..skill4.."")
end

function Save:OnSave()
	local tbSave = MKtable;
	return tbSave;
end

function Save:OnLoad(tbLoad)
	MKtable = tbLoad;
end