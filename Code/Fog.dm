obj/Fogs
	mouse_opacity=0
	layer=myEFFECTS_LAYER

proc/AddClouds()
	var/obj/O=new
	O.icon='001-Fog01.png'
	O.icon+=rgb(0,0,50,50)
	for(var/x=1; x<=world.maxx; x+=8)
		for(var/y=1; y<=world.maxy; y+=8)
			var/obj/Fogs/F=new(locate(x,y,1))
			F.icon=O.icon