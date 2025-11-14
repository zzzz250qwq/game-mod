local ELEMENT = GameMain:GetMod("TGELEMENT");--先注册一个新的MOD模块
local element = {}

function ELEMENT:OnAfterLoad()
	if CS.XiaWorld.PracticeMgr.Instance:GetGongDef("Gong_TG") ~= nil then
		if CS.XiaWorld.PracticeMgr.Instance:GetGongDef("Gong_TG").ElementKind == CS.XiaWorld.g_emElementKind.None then
	else
		if element[0] ~= nil then
			CS.XiaWorld.PracticeMgr.Instance:GetGongDef("Gong_TG").ElementKind = element[0]
		end
	end
	end
end


function ELEMENT:OnLeave()
	if CS.XiaWorld.PracticeMgr.Instance:GetGongDef("Gong_TG") ~= nil then
		if CS.XiaWorld.PracticeMgr.Instance:GetGongDef("Gong_TG").ElementKind ~= CS.XiaWorld.g_emElementKind.None then
			element[0] = CS.XiaWorld.PracticeMgr.Instance:GetGongDef("Gong_TG").ElementKind
		else
		end
	end
end

function ELEMENT:OnSave()
	if element[0] ~= nil then
	local tbSave = element[0];
	end
	return tbSave;
end

function ELEMENT:OnLoad(tbLoad)
	if tbLoad ~= nil then
	element[0] = tbLoad;
	end
end

