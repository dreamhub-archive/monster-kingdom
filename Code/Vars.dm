var
	visualDelay=0.5
	gameVersion=11
	baseZs=2
	list/onlinePlayers=list()
	const/mainMusic='Town2.mid'
	const/myEFFECTS_LAYER=EFFECTS_LAYER*10
	list/blankPetTypes=list(/mob/Pets,/mob/Pets/Pokemon,/mob/Pets/RPGMaker)

mob/var/tmp
	menuLayer=1
	list/inventory
	list/petsHeld
	list/petStorage
	stepsUntilBattle=25
	mob/Pets/activePet
	curMusic=mainMusic
	zoneMusic=mainMusic
	iconSize=32
	musicOn=1
	curGold=2000
	curZone="Estate"
	battleBG="GrassLand"
	encounterRate=1

	caveLoc
	caveLevel
	obj/CaveEntrance/caveObj