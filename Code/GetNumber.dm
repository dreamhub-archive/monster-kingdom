mob/var/tmp/gettingNumber
mob/proc/GetNumber(var/thisMsg,var/defaultNum=1)
	src.gettingNumber=1
	src.CustBG(6,8,13,12,"NumInputBG")
	src.WriteHUDText(7,0,11,24,"NumInputMsg","Amount: 9999999")
	var/list/numKeys=list("7","8","9","0","4","5","6","Clear","1","2","3","Done")
	var/curAmt="[defaultNum]"
	var/lastSelection="Done"
	while(1)
		src.UpdateHUDText("NumInputMsg","Amount: [curAmt]")
		lastSelection=src.CreateHUDChoices(numKeys,"6,10:16",4,3,1,1,thisMsg,lastSelection)
		switch(lastSelection)
			if(null)	{curAmt=0;break}
			if("Backspace")
				curAmt=copytext(curAmt,1,length(curAmt))
				if(text2num(curAmt)<=0)	curAmt="0"
			if("Clear")	curAmt="0"
			if("Done")	break
			else
				if(text2num(curAmt)<=0)	curAmt=lastSelection
				else	curAmt+=lastSelection
				if(length(curAmt)>6)	curAmt=copytext(curAmt,1,7)
	src.UpdateHUDText("NumInputMsg",null)
	src.ClearBG("NumInputBG")
	src.gettingNumber=0
	return text2num(curAmt)