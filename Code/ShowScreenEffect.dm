var/list/screenEffects=list()
proc/PopulateScreenEffects()
	for(var/i=1; i<=500; i++)
		screenEffects+=new/obj/ScreenEffect

obj/ScreenEffect
	icon='ScreenEffects.dmi'
	layer=12*10000

mob/proc/ShowScreenEffect(var/obj/effectLoc,var/effect2Show,var/screen_y=0)
	var/obj/ScreenEffect/E=screenEffects[1]
	screenEffects-=E;screenEffects+=E
	var/list/locList=UseableScreenLocs(effectLoc.screen_loc)
	var/icon/effectI=new(E.icon)
	var/icon/locI=new(effectLoc.icon)
	var/centerOffset=round((effectI.Width()/2)-(locI.Width()/2))
	E.screen_loc="[locList["x"]]:[locList["pixel_x"]-centerOffset],[locList["y"]]:[(-24-screen_y)+locList["pixel_y"]]"
	src.client.screen+=E
	flick("[effect2Show]",E)
	spawn(50)	src.client.screen-=E