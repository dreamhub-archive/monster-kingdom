mob/var/tmp/goldShown
mob/proc
	AddGold(var/amt)
		src.curGold+=amt
		if(src.curGold>999999)	src.curGold=999999
		if(src.goldShown)	src.ShowGold()
	TakeGold(var/amt)
		if(src.curGold<amt)	return
		src.curGold-=amt
		if(src.curGold<0)	src.curGold=0
		if(src.goldShown)	src.ShowGold()
		return 1
	ShowGold()
		src.HideGold()
		src.goldShown=1
		src.CustBG(1,15,5,17,"GoldBG")
		src.WriteHUDText(1,16,17,-16,"GoldMsg1","You Have")
		src.WriteHUDText(1,16,16,-16,"GoldMsg2","9999999 Gold")
		src.UpdateHUDText("GoldMsg1","You Have")
		src.UpdateHUDText("GoldMsg2","[src.curGold] Gold")
	HideGold()
		src.goldShown=0
		src.ClearBG("GoldBG")
		src.UpdateHUDText("GoldMsg1",null)
		src.UpdateHUDText("GoldMsg2",null)