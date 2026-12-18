var/list/subList=list()
mob/var/tmp/isSub

world/New()
	spawn(0)	LoadSubs(1)
	return ..()
proc/LoadSubs(var/Loop=1)
	var/http[]=world.Export("http://www.angelfire.com/hero/straygames/Subscribers.txt")
	if(!http)	//Site could not be contacted
		if(Loop)	spawn(600)	LoadSubs()
		return
	var/F=file2text(http["CONTENT"])
	if(copytext(F,1,2)!="B")	//Invalid site reached?
		if(Loop)	spawn(600)	LoadSubs()
		return
	subList=list()
	var/counter=1
	while(findtext(F,"\n",counter,0))
		var/SubLine=copytext(F,counter,findtext(F,"\n",counter,0))
		var/list/SplitList=Split(SubLine,"/")
		subList+=SplitList[1]
		subList[SplitList[1]]=SplitList[2]
		counter=findtext(F,"\n",counter,0)+1
	//world<<"<b><font color=green>Server Info:</font> Subscriber List Successfully Loaded"
	ProcessSubscribers()
	if(Loop)	spawn(36000)	LoadSubs()

proc/ProcessSubscribers()
	for(var/mob/M in onlinePlayers)
		if(M.isSub)		if(!SubKeyCheck(M.key))
			M.RemoveSub();world<<"[M]'s Subscription Expired =("
		else	if(SubKeyCheck(M.key))
			M.SubCheck();world<<"[M]'s Subscription is now Active =D"