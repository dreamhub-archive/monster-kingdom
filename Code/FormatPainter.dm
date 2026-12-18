obj/FormatPainters
	density=0
	invisibility=1
	icon='Other.dmi'
	layer=myEFFECTS_LAYER
	icon_state="FormatPainter"
	RandomOffsets
		New()
			for(var/obj/O in src.loc)
				O.step_x+=rand(-4,4)
				O.step_y+=rand(0,4)
				O.UpdateLayer()
			return ..()