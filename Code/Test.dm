mob/Test/verb
	AddZ()
		world.maxz+=1
		src<<"Map Added"
	Cave_Gen()
		GenerateCave(src)
	Change_View()
		src.client.view=input("client.view:","Change View",src.client.view) as num
	Turfs()
		for(var/turf/T in oview())	world<<T
	Test_Locate()
		src.x=input("x","x",src.x) as num
		src.y=input("y","y",src.y) as num
		src.z=input("z","z",src.z) as num
	TransparentIcon(var/I as icon)
		if(!isicon(I))	return
		var/obj/O=new
		O.icon=I
		O.icon+=rgb(0,0,0,100)
		src<<ftp(O.icon,"[I]")
	TransMsg()
		ShowMsg(src,"Text Location Test",2,5,16,7)
	Outfit()
		src.icon_state=input("Select an Outfit","Change Outfit") as null|anything in icon_states(src.icon)
	Icon_States(var/F as file)
		if(!isicon(F))	return
		for(var/v in icon_states(F))	world<<v
	FlipIcon(var/F as file)
		var/icon/I=new(F)
		I.Flip(WEST)
		src<<ftp(I,"[I]")
	Level_Pet()
		var/mob/Pets/P=input("Level Pet","Level Pet") as null|anything in src.petsHeld
		if(!P)	return
		P.level=input("New Level","New Level",P.level) as num
		P.level-=1
		P.exp=P.expRequired
		P.LevelCheck()
	MaxExp()
		var/mob/Pets/P=input("Level Pet","Level Pet") as null|anything in src.petsHeld
		if(!P)	return
		P.exp=P.expRequired
	Add_Item()
		var/theseChoices=typesof(/obj/Items)
		var/thisChoice=input("Choose","Choose") as null|anything in theseChoices
		if(thisChoice)	src.AddItem(new thisChoice,1)
	ClearEMacro()
		winset(src,"ID.E","parent=macro;name=E;command='Dance'")
		winset(src,"ID.E","parent=macro;name=E;command='Dance1'")
	Change_Fog(var/fogAmt as num)
		var/obj/O=new
		O.icon='001-Fog01.png'
		O.icon+=rgb(0,0,50,fogAmt)
		for(var/obj/Fogs/F in world)	F.icon=O.icon
	Start_Battle()
		var/petTypes=typesof(/mob/Pets)-blankPetTypes
		var/chosenOpponent=input("Choose Opponent","Choose Opponent") as null|anything in petTypes
		if(!chosenOpponent)	return
		src.StartBattleAgainst(new chosenOpponent(1))
	Add_Pet()
		var/petTypes=typesof(/mob/Pets)-blankPetTypes
		var/newPet=input("Choose Pet","Choose Pet") as null|anything in petTypes
		if(newPet)	src.AddPet(new newPet(1))
	Choice_Test()
		src<<src.CreateHUDChoices(list("Close","Close Harder!"),"1,3",2,1,3,1)
	Baby_Pet()
		if(src.activePet)
			var/icon/I=new(src.activePet.icon)
			I.Scale(I.Width()*0.75,I.Height()*0.75)
			src<<"[I.Width()],[I.Height()]"
			src.activePet.icon=I
	Grown_Pet()
		if(src.activePet)	src.activePet.icon=initial(src.activePet.icon)
	Setup_ScreenShot()
		src.client.screen=null
		src.activePet.loc=null
		src.dir=SOUTH
		src.PixelLocate(locate(100,99,1))
		if(src.activePet)	src.activePet.loc=null
	Toggle_Density()
		src.density=!src.density
		src.activePet.density=src.density
	Host()
		winset(src,null,"command=.host")
	Profile()
		winset(src,null,"command=.profile")
	Pet_Icons()
		for(var/v in typesof(/mob/Pets)-blankPetTypes)
			var/mob/Pets/P=new v(1)
			src<<P
			src<<P.battleFront
			sleep(1)
	Add_Gold(var/amt as num)
		src.AddGold(amt)