obj/Turfs
	Houses
		layer=6
		var/topHeight=0
		density=1
		New()
			if(src.density)
				var/icon/I=new(src.icon)
				src.bound_width=I.Width()
				src.bound_height=I.Height()-src.topHeight
			return ..()
		Wall
			icon='FrontLeft.png'
		Roof
			icon='RoofFront.png'
		RoofTop
			density=0
			icon='RoofTop.png'