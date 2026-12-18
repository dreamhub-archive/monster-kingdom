var/list/muteList=list()

mob/verb/ShowVerbs()
	set hidden=1
	if(src.key=="Falacy")	winset(src,"VerbsWindow","is-visible=true")

mob/GM/verb
	Reboot()
		set category="GM"
		if(alert("Reboot the Server?","Reboot","Reboot","Cancel")=="Reboot")
			world<<"<b><font color=red>[src] is Rebooting the Server!"
			spawn(1)	world.Reboot()
	Reset_Log()
		set category="GM"
		world.log=null
		fdel("Log.txt")
		world.log=file("Log.txt")
		src<<"Reset world.log"
	CheckIP()
		set category="GM"
		var/mob/mob2Check=input("Player","Player") as null|anything in onlinePlayers
		if(!mob2Check)	return
		src<<"<B>Key:</B> [mob2Check.key]"
		src<<"<B>IP:</B> [mob2Check.client.address]"
		src<<"<B>CID:</B> [mob2Check.client.computer_id]"
	Mute()
		set category="GM"
		var/muteKey=input("Input Key to Mute","Mute Player") as text
		if(!muteKey)	return
		muteList+=muteKey
		src<<"[muteKey] Muted..."
	Download_File()
		set category="GM"
		var/fileName=input("Input a file path/name to download from the server:","Download File","ChatLogs/[time2text(world.realtime,"YYYYMMMDD")].txt") as text
		src<<ftp(file(fileName))