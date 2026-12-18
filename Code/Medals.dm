mob/var/tmp/medalShowing
mob/proc/GiveMedal(var/thisMedal)
	spawn(0)
		if(world.GetMedal(thisMedal,src.key))	return
		while(src.medalShowing)	sleep(1)
		src.medalShowing=1
		if(world.SetMedal(thisMedal,src.key))
			ShowToolTip(src,"Medal",1,15,7,17,"Medal Earned!\n[thisMedal]")
			world<<"<B><font color=yellow>[src] (Medal) [thisMedal]!"
			src<<sound('BleepBloop.ogg')
		spawn(30)
			HideToolTip(src,"Medal")
			src.medalShowing=0
		return 1