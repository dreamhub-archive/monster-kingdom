mob/var/playerListOpen
mob/var/tmp/list/playerListText=list()

mob/verb/ShowPlayerList()
	src.playerListOpen=1
	src.CustBG(2,2,16,16,"PlayerList")
	var/headerList=list("[onlinePlayers.len] Online","","99/99 Max")
	for(var/i=1;i<=3;i++)
		var/list/thisList=list(headerList[i])
		var/startLen=13*(i-1)+1
		var/endLen=13*i
		if(onlinePlayers.len>=startLen)
			thisList+=onlinePlayers.Copy(startLen,min(endLen,onlinePlayers.len)+1)
		src.playerListText+=src.WriteList(thisList,"[(i*5)-3]:16,15:16",1)
	src.WriteHUDText(7,16,15,16,"ServerStress","100% Stress")
	spawn(-1)	while(src.playerListOpen)
		src.UpdateHUDText("ServerStress","[world.cpu]% Stress")
		sleep(1)

mob/verb/HidePlayerList()
	src.playerListOpen=0
	src.ClearBG("PlayerList")
	src.UpdateHUDText("ServerStress",null)
	for(var/v in src.playerListText)	src.UpdateHUDText(v,null)