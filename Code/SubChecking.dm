proc/SubKeyCheck(var/Key2Check)
	var/CurrentDate=text2num(time2text(world.timeofday,"YYMMDD"))
	var/KeyLocation=subList.Find(Key2Check,1,0)
	if(KeyLocation)
		var/ExpDate=subList[Key2Check]
		var/Converted=copytext(ExpDate,7,11)+copytext(ExpDate,1,3)+copytext(ExpDate,4,6)
		var/ExpDateNum=text2num(Converted)
		if(ExpDateNum-CurrentDate>0)	return 1

mob/proc/SubCheck()
	SubInfo()
	var/CurrentDate=text2num(time2text(world.timeofday,"YYMMDD"))
	var/KeyLocation=subList.Find(src.key,1,0)
	if(KeyLocation)
		var/ExpDate=subList[src.key]
		var/Converted=copytext(ExpDate,7,11)+copytext(ExpDate,1,3)+copytext(ExpDate,4,6)
		var/ExpDateNum=text2num(Converted)
		if(ExpDateNum-CurrentDate>0)	src.isSub=1

mob/proc/RemoveSub()
	src.isSub=0

mob/proc/SubInfo(/**/)
	src<<""
	var/CurrentDate=text2num(time2text(world.timeofday,"YYMMDD"))
	var/KeyLocation=subList.Find(src.key,1,0)
	if(KeyLocation)
		var/ExpDate=subList[src.key]
		var/Converted=copytext(ExpDate,7,11)+copytext(ExpDate,1,3)+copytext(ExpDate,4,6)
		var/ExpDateNum=text2num(Converted)
		if(ExpDateNum-CurrentDate>0)
			src.GiveMedal("Subscriber")
			spawn(0)	if(src.client.IsByondMember())	src.GiveMedal("Sub Member")
			src<<"You are Subscribed to Stray Games"
			src<<"Your Subscription Expires on: [ExpDate]"
			src<<"Current Date: [time2text(world.timeofday,"MM-DD-YY")]"
		else
			src<<"Your Subscription to Stray Games Expired on [ExpDate]"
			src<<"Current Date: [time2text(world.timeofday,"MM-DD-YY")]"
			src<<{"<a href="http://www.angelfire.com/hero/straygames/Subscribe.html">Click here to Renew your Subscription!</a>"}
	else
		if(subList.len)
			src<<"<b><font color=red>You are not Subscribed to Stray Games..."
			src<<"<b><font color=gray>Subscribe today for special in-game rewards!"
			src<<{"<b><a href="http://www.angelfire.com/hero/straygames/Subscribe.html">Click here for more info</a>"}
		else	src<<"<b><font color=gray>The subscriber list has not been loaded yet..."
	src<<""