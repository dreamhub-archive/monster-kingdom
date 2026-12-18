mob/var/tmp/menuSoundHeard
mob/proc
	FakeQuest()
		ShowMsg(src,"Active Quest: Find and Explore the Cave Systems!")
	PlayMenuSound(var/sound2Play='ButtonSelect(by)CabeenoRossley.ogg',var/forcePlay=0)
		if(!src.menuSoundHeard || forcePlay)
			src.menuSoundHeard=1
			spawn(2)	src.menuSoundHeard=0
			src<<sound(sound2Play)
	ZoneMusic(var/sound/newMusic)
		src.zoneMusic=newMusic
		src.ChangeMusic(newMusic,1)
	ChangeMusic(var/sound/newMusic,var/loopMusic=1)
		src.curMusic=newMusic
		if(src.musicOn)	src<<sound(src.curMusic,loopMusic,channel=1)