var/obj/Supplemental/NameDisplay/AddNameObject=new()
obj/Supplemental/NameDisplay
	icon='Text.dmi'
	layer=FLOAT_LAYER

atom/movable/proc/AddName(var/Name2Add)
	if(!Name2Add)	Name2Add=src.name
	for(var/I in src.overlays)	if(I && I:name=="NameDisplay")	src.overlays-=I
	var/PixelSpace=6;var/ThisLetter;var/CurPos=0
	var/px=((1*PixelSpace)-(length(Name2Add)*PixelSpace)/2)-PixelSpace
	while(CurPos<length(Name2Add))
		CurPos+=1;ThisLetter=copytext(Name2Add,CurPos,CurPos+1)
		if(SlimLetter(ThisLetter))	px+=2
	CurPos=0
	while(src)
		CurPos+=1;ThisLetter=copytext(Name2Add,CurPos,CurPos+1)
		if(!ThisLetter)	return
		px+=PixelSpace
		global.AddNameObject.pixel_x=px+9
		global.AddNameObject.pixel_y=-12+src.bound_y
		global.AddNameObject.icon_state=ThisLetter
		if(SlimLetter(ThisLetter))	px-=4
		src.overlays+=global.AddNameObject

proc/SlimLetter(var/L)
	if(L=="i"||L=="l"||L==","||L=="."||L=="'"||L=="!"||L==":")	return 1
	else	return 0