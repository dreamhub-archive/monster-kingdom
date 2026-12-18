//Used for listing prices in shops and such
mob/proc/WriteList(var/list/thisList,var/startLoc,var/ySpacing)
	var/screenLocs=UseableScreenLocs(startLoc)
	var/thisY=screenLocs["y"]
	var/list/theseIDs=list()
	for(var/v in thisList)
		var/thisScreenLoc="[screenLocs["x"]]:[screenLocs["pixel_x"]],[thisY]:[screenLocs["pixel_y"]]"
		var/thisTextID="WriteList[thisScreenLoc]"
		src.WriteHUDText(screenLocs["x"],screenLocs["pixel_x"],thisY,screenLocs["pixel_y"]+2,thisTextID,"XOXOXOXOXOXO",11)
		src.UpdateHUDText(thisTextID,"[v]")
		theseIDs+=thisTextID
		thisY-=ySpacing
	return theseIDs