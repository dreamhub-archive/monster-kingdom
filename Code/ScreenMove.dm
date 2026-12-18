atom/movable/proc/ScreenMove(var/moveDir,var/moveDist)
	var/list/splitLoc=Split(src.screen_loc,",")
	var/screenX=text2num(splitLoc[1])
	var/screenXO=0;if(findtext(splitLoc[1],":"))	screenXO=text2num(Split(splitLoc[1],":")[2])
	var/screenY=text2num(splitLoc[2])
	var/screenYO=0;if(findtext(splitLoc[2],":"))	screenYO=text2num(Split(splitLoc[2],":")[2])
	var/stepSize=2	//Larger is slower
	for(var/i=1; i<=moveDist*stepSize; i++)
		switch(moveDir)
			if(NORTH)	screenYO+=32/stepSize
			if(SOUTH)	screenYO-=32/stepSize
			if(EAST)	screenXO+=32/stepSize
			if(WEST)	screenXO-=32/stepSize
		if(screenYO>=32)	{screenYO-=32;screenY+=1}
		if(screenYO<0)	{screenYO+=32;screenY-=1}
		if(screenXO>=32)	{screenXO-=32;screenX+=1}
		if(screenXO<0)	{screenXO+=32;screenX-=1}
		src.screen_loc="[screenX]:[screenXO],[screenY]:[screenYO]"
		sleep(visualDelay)