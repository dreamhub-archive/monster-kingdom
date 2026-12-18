obj/HUD/BattleBGs
	layer=8*10000
	screen_loc="2,7:16"
	BattleTextBG
		layer=8*10000+1
		screen_loc="2,5"
		icon='BattleTextBG.png'
	GrassLand
		icon='GrassLand.jpg'
	Cave
		icon='Cave.jpg'

var/list/battleBGs=list()
proc/PopulateBattleBGs()
	for(var/v in typesof(/obj/HUD/BattleBGs)-/obj/HUD/BattleBGs)
		var/obj/HUD/BattleBGs/newBG=new v
		battleBGs+=newBG.name
		battleBGs[newBG.name]=newBG