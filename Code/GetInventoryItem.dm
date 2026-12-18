mob/proc/BattleItemList()
	var/list/battleItems=list()
	for(var/obj/Items/I in src.inventory)	if(I.battleUse)	battleItems+=I
	return battleItems

mob/proc/GetInventoryItem()
	src.CustBG(10,7,17,17,"Inventory",10)
	var/list/inventoryList=src.inventory
	if(src.inBattle)	inventoryList=src.BattleItemList()
	if(!inventoryList)	inventoryList=list()
	var/list/stockList=list()
	for(var/obj/Items/I in inventoryList)
		stockList+="[PadText("x [I.suffix]",6," ")]"
		if(stockList.len>8)	break
	var/list/listTexts=src.WriteList(stockList,"15:8,16:16",1)
	if(inventoryList.len>10)	inventoryList=inventoryList.Copy(1,10)
	var/obj/Items/itemChosen=src.CreateHUDChoices(inventoryList+cancelObj,"10,16:16",1,10,1,1)
	src.ClearItemHUD()
	src.ClearBG("Inventory")
	for(var/v in listTexts)	src.UpdateHUDText(v,null)
	return itemChosen