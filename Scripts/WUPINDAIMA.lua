--[[local WUPINDAIMA = GameMain:GetMod("WUPINDAIMA");

--必须在OnBeforeInit中执行，这个时候系统只初始化了ThingDef。但是还没初始化所有物品的实体。StorageRing要改成你自己的名称
function WUPINDAIMA:OnBeforeInit()
	local CostItems = {};
	local newitem = CS.XiaWorld.ItemCostData() 
	newitem.name = "Item_LingStone";
	newitem.count = 1;

	local zaohuayulu = ThingMgr:GetDef(CS.XiaWorld.g_emThingType.Item, "Item_ZaoHuaYuLu") 
	local wupin = {zaohuayulu}
	for k,v in pairs(wupin) do
		if not v.Item then
			v.Item = CS.XiaWorld.ItemData();
		end
		if not v.Item.BeMade then
			v.Item.BeMade = CS.XiaWorld.ItemBeMadeData();
		end
		v.Item.BeMade.CostItems:Add(newitem)
	end
end
]]--

local JYS = GameMain:GetMod("JYS");

local function AddCostItem(ItemName,CostItemName,CostItemCount)
	local ThingDef = CS.XiaWorld.ThingMgr.Instance:GetDef(CS.XiaWorld.g_emThingType.Item, ItemName);
	if not ThingDef then
		print("不存在的物品：" .. ItemName)
	end
	if not CS.XiaWorld.ThingMgr.Instance:GetDef(CS.XiaWorld.g_emThingType.Item, CostItemName) then
		print("不存在的需求物品：" .. CostItemName)
	end
	--修复重新加载存档导致的重复修改的bug。
	if ThingDef.Item and ThingDef.Item.BeMade and ThingDef.Item.BeMade.CostItems then
		for k,v in pairs(ThingDef.Item.BeMade.CostItems) do
			if v.name == CostItemName then
				return;
			end
		end
	end

	local newitem = CS.XiaWorld.ItemCostData()
	newitem.name = CostItemName;
	newitem.minlevel = 1;
	newitem.maxlevel = 99999;
	newitem.count = CostItemCount;

	if not ThingDef.Item then
		ThingDef.Item = CS.XiaWorld.ItemData();
	end
	--手动处理DrugBase子类别的BUG。检测 如果DrugBase的子类别的BeMade是一致的，重新创建一个空白的。
	if ThingDef.Parent == "DrugBase" then
		local ParentDef = CS.XiaWorld.ThingMgr.Instance:GetDef(CS.XiaWorld.g_emThingType.Item, "DrugBase");
		if ThingDef.Item.BeMade == ParentDef.Item.BeMade then
			ThingDef.Item.BeMade = CS.XiaWorld.ThingBeMadeData();
			ThingDef.Item.BeMade.WorkToMake = 100;
			ThingDef.Item.BeMade.CostStuffCount = 0;
		end
	end
	
	if not ThingDef.Item.BeMade then
		ThingDef.Item.BeMade = CS.XiaWorld.ThingBeMadeData();
	end
	if not ThingDef.Item.BeMade.CostItems then
		ThingDef.Item.BeMade.CostItems = CS.System.Collections.Generic["List`1[XiaWorld.ItemCostData]"]()
	end
	ThingDef.Item.BeMade.CostItems:Add(newitem)
end

function JYS:OnBeforeInit()
	AddCostItem("Item_Wood","Item_LingStone", 10);--原木--
	AddCostItem("Item_HardWood","Item_LingStone", 5);--金丝木--
	AddCostItem("Item_LingWood","Item_LingStone", 80);--灵木--
	AddCostItem("Item_ParasolWood","Item_LingStone", 2000);--梧桐木--
	AddCostItem("Item_Healroot","Item_LingStone", 20);--药草--
	AddCostItem("Item_IronRock","Item_LingStone", 10);--铁矿--
	AddCostItem("Item_CopperRock","Item_LingStone", 20);--火铜矿石--
	AddCostItem("Item_SilverRock","Item_LingStone", 20);--寒晶矿石--
	AddCostItem("Item_DarksteelRock","Item_LingStone", 100);--玄铁--
	AddCostItem("Item_StarEssence","Item_LingStone", 1800);--星髓--
	AddCostItem("Item_BrownRock","Item_LingStone", 20);--棕石--
	AddCostItem("Item_Marble","Item_LingStone", 5);--大理石--
	AddCostItem("Item_Jade","Item_LingStone", 10);--玉石--
	AddCostItem("Item_God_JieHui","Item_LingStone", 30);
	AddCostItem("Item_StoneEssence","Item_LingStone", 30);--石髓--
	AddCostItem("Item_JadeEssence","Item_LingStone", 80);--玉髓--
	AddCostItem("Item_SkyStone","Item_LingStone", 2000);--天柱石--
	AddCostItem("Item_ExtremeJade","Item_LingStone", 5000);--千棱神玉--
	AddCostItem("Item_SoulCrystalYou","Item_LingStone", 85);--幽珀--
	AddCostItem("Item_SoulCrystalLing","Item_LingStone", 85);--灵珀--
	AddCostItem("Item_SoulCrystalNing","Item_LingStone", 30);--宁珀--
	AddCostItem("Item_SoulCrystalYuanLing","Item_LingStone", 7500);--元灵之珀--
	AddCostItem("Item_Yao_CatSoul","Item_LingStone", 2000);--猫妖之珀--
	AddCostItem("Item_Cotton","Item_LingStone", 20);--棉花--
	AddCostItem("Item_Yao_RabbitLuck","Item_LingStone", 500);--兔妖的脚--
	AddCostItem("Item_Yao_WolfAtk","Item_LingStone", 500);--妖狼的尖牙--
	AddCostItem("Item_Yao_SnakeHanLin","Item_LingStone", 500);--妖蛇的寒鳞--
	AddCostItem("Item_Yao_BearPiMao","Item_LingStone", 500);--熊妖的脖颈毛--
	AddCostItem("Item_Yao_TurtleKe","Item_LingStone", 500);--巨龟的坚甲--
	AddCostItem("Item_DragonShit","Item_LingStone", 300);--天龙砂--
	AddCostItem("Item_DragonScale","Item_LingStone", 3000);--脱落的龙鳞--
	AddCostItem("Item_ZaoHuaYuLu","Item_LingStone", 10000);--造化玉露--
	AddCostItem("Item_HuoEssence","Item_LingStone", 5000);--朱果--
	AddCostItem("Item_ShuiEssence","Item_LingStone", 5000);--五色金莲--
	AddCostItem("Item_MuEssence","Item_LingStone", 5000);--木枯藤--
	AddCostItem("Item_JinEssence","Item_LingStone", 5000);--琅琊果--
	AddCostItem("Item_TuEssence","Item_LingStone", 5000);--赭黄精--
	AddCostItem("Item_EarthEssence","Item_LingStone", 1500);--地母灵液--
	AddCostItem("Item_LifeStream","Item_LingStone", 1500);--长生泉--
	AddCostItem("Item_SoulPearl","Item_LingStone", 1500);--玄牝珠--
	AddCostItem("Item_MonsterBlood","Item_LingStone", 300);--妖灵血
	AddCostItem("Item_SnakeGallbladder","Item_LingStone", 5);--蛇胆--
	AddCostItem("Item_BearGallbladder","Item_LingStone", 5);--熊胆--
	AddCostItem("Item_Cinnabar","Item_LingStone", 2);--朱砂--
	AddCostItem("Item_LingMuXueJie","Item_LingStone",500);--灵木血竭--
	AddCostItem("Item_EarthEssence_1","Item_LingStone", 2000);--灵髓脂--
	AddCostItem("Item_YuanHunLu","Item_LingStone", 5000);--元魂露--
	AddCostItem("Item_YanDaoGuo","Item_LingStone", 10000);--演道果--
	AddCostItem("Item_EarthEssence1","Item_LingStone", 1500);--邪脉血泉--
	AddCostItem("Item_EarthEssence1_1","Item_LingStone", 2000);--血髓脂--
	AddCostItem("Item_XieHunLu","Item_LingStone", 5000);--邪魂露--
	AddCostItem("Item_QieDaoGuo","Item_LingStone", 9999);--窃道果--
	AddCostItem("Item_Wheat","Item_LingStone", 20);--小麦--
	AddCostItem("Item_FishMeat","Item_LingStone", 20);--鱼肉--
	AddCostItem("Item_Fruit","Item_LingStone", 20);--龙涎果--
	AddCostItem("Item_GanodermaLucidum","Item_LingStone", 20);--芝草--
	AddCostItem("Item_PurpleGanodermaLucidum","Item_LingStone", 80);--紫芝--
	AddCostItem("Item_Ginseng","Item_LingStone", 20);--人参--
	AddCostItem("Item_RedGinseng","Item_LingStone", 80);--赤参--
	AddCostItem("Item_MagicHerb","Item_LingStone", 80);--灵仙草--
	AddCostItem("Item_Mint","Item_LingStone", 80);--清心草--
	AddCostItem("Item_BossLong_Meat","Item_LingStone", 800);--蛟龙的血肉--
	AddCostItem("Item_Yao_BoarMeat","Item_LingStone", 80);--猪妖的精肉
	AddCostItem("Item_BossZhuLong_Meat","Item_LingStone", 800);--原初血肉--
	AddCostItem("Item_BossFeng_Meat","Item_LingStone", 800);
	AddCostItem("Item_LingWater","Item_LingStone", 10);
	AddCostItem("Item_ZaoHuaYuZi","Item_LingStone", 10000);
	AddCostItem("Item_BenYuan_Jin","Item_LingStone", 5000);
	AddCostItem("Item_BenYuan_Shui","Item_LingStone", 5000);
	AddCostItem("Item_BenYuan_Huo","Item_LingStone", 5000);
	AddCostItem("Item_BenYuan_Tu","Item_LingStone", 5000);
	AddCostItem("Item_BenYuan_Mu","Item_LingStone", 5000);
	AddCostItem("Item_BenYuan_None","Item_LingStone", 5000);
	AddCostItem("Item_ThunderAir","Item_LingStone", 10000);
	AddCostItem("Item_StoneBox2","Item_LingStone", 999);
	AddCostItem("Item_XianBone","Item_LingStone", 10000);
	AddCostItem("Item_XianBoneBall","Item_LingStone", 10000);
	AddCostItem("Item_XianDaoShenNian","Item_LingStone", 5000);
	AddCostItem("Item_XianDaoXieNian","Item_LingStone", 5000);
	AddCostItem("Item_BossFeng_HuoYu","Item_LingStone", 3000);
	AddCostItem("Item_BossFeng_GangYu","Item_LingStone", 3000);
	AddCostItem("Item_BossFeng_TouYu","Item_LingStone", 5000);
	AddCostItem("Item_BossFeng_WeiYu","Item_LingStone", 5000);
	AddCostItem("Item_BossFeng_Gu","Item_LingStone", 3000);
	AddCostItem("Item_BossFeng_HongYu","Item_LingStone", 8000);
	AddCostItem("Item_BossLong_Jiao","Item_LingStone", 5000);
	AddCostItem("Item_BossLong_Zhua","Item_LingStone", 3000);
	AddCostItem("Item_BossLong_Lin","Item_LingStone", 3000);
	AddCostItem("Item_BossLong_NiLin","Item_LingStone", 8000);
	AddCostItem("Item_BossLong_Jing","Item_LingStone", 5000);
	AddCostItem("Item_BossZhuLong_BaiLin","Item_LingStone", 3000);
	AddCostItem("Item_BossZhuLong_HeiLin","Item_LingStone", 3000);
	AddCostItem("Item_BossZhuLong_Eye","Item_LingStone", 5000);
	AddCostItem("Item_BossZhuLong_TianLin","Item_LingStone", 8000);
	AddCostItem("Item_BossZhuLong_LongYu","Item_LingStone", 8000);
	AddCostItem("Item_yaoqinghan","Item_LingStone", 300);
	AddCostItem("Item_MillVell","Item_LingStone", 150);
	AddCostItem("Item_SewingDefender","Item_LingStone", 150);
	AddCostItem("Item_StoneCutter","Item_LingStone", 150);
	AddCostItem("Item_WhiteHair","Item_LingStone", 698);
	AddCostItem("Item_GodPractice_MiJuan","Item_LingStone", 2000);
	AddCostItem("Item_Yao_CattleJiao","Item_LingStone", 500);
	AddCostItem("Item_Yao_ChickenGuan","Item_LingStone", 500);
	AddCostItem("Item_Yao_TigerZhui","Item_LingStone", 500);

end