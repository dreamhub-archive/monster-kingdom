proc/WalkRand(var/atom/movable/M,var/delay)
	var/curStep=0
	spawn(-1)	while(M)
		if(rand(1,2)==1)	curStep+=1
		if(curStep>=64/M.step_size)
			M.dir=turn(M.dir,pick(-90,90))
			curStep=0
		if(!step(M,M.dir))	step_rand(M)
		sleep(delay)

atom/proc/IsFacing(var/atom/A)
	var/list/frontDirList=list(0,src.dir,turn(src.dir,45),turn(src.dir,-45))
	if(frontDirList.Find(get_dir(src,A)))	return 1

atom/movable/proc/PixelLocate(var/atom/A,var/newDir)
	src.loc=locate(A.x,A.y,A.z)
	if(istype(A,/atom/movable))
		var/atom/movable/M=A
		src.step_x=M.step_x
		src.step_y=M.step_y
	else
		src.step_x=0
		src.step_y=0
	if(newDir)	src.dir=newDir
	if(ismob(src))
		var/mob/M=src
		if(M.activePet)	M.activePet.FollowOwner()
	src.UpdateLayer()