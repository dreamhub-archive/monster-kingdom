atom/movable/proc/UpdateLayer()
	if(src.pixel_z)
		src.density=0
		src.step_y-=src.pixel_z
		src.pixel_z+=src.pixel_z
	if(src.layer==TURF_LAYER || src.layer==myEFFECTS_LAYER)	return
	if(src.y)	src.layer=(world.maxy*world.icon_size)-(src.y*world.icon_size+(src.step_y+src.bound_y))+initial(src.layer)

turf/proc/UpdateTurfLayer()
	src.layer=(world.maxy*world.icon_size)-(src.y*world.icon_size+(-4))

atom/movable/New()
	.=..()
	src.UpdateLayer()

atom/movable/Move()
	.=..()
	src.UpdateLayer()