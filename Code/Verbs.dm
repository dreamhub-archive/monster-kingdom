mob/verb
	ViewUpdates()
		set hidden=1
		src<<link("http://www.byond.com/forum/?post=292499")
	QuitVerb()
		set hidden=1
		if(world.port)	src<<link("http://www.byond.com/members/Falacy/forum?id=35433&single=1")
		winset(src,null,"command=.quit")
	Chat(t as text)
		set hidden=1
		if(!t)	return
		if(src.key in muteList)	return
		var/subFont
		if(src.isSub)	subFont="<b><font color=gray>"
		world<<"<b>\icon[src][src]:</b>[subFont] [copytext(html_encode(t),1,250)]"
		text2file("[time2text(world.realtime,"hhmmss")]:[src]([src.client.computer_id])[t]","ChatLogs/[time2text(world.realtime,"YYYYMMMDD")].txt")
	ShiftDown()
		set hidden=1
		src.step_size+=baseStepSize/2
		if(src.activePet)	src.activePet.step_size=src.step_size
	ShiftUp()
		set hidden=1
		src.step_size-=baseStepSize/2
		if(src.activePet)	src.activePet.step_size=src.step_size