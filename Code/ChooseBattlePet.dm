mob/proc/ChooseBattlePet()
	var/list/livingPets=list()
	for(var/mob/Pets/P in src.petsHeld)	if(P.HP>0)	livingPets+=P
	var/mob/Pets/swapPet
	if(livingPets.len)
		swapPet=src.CreateHUDChoices(livingPets,"2,6:16",3,2,5,1)
		HideToolTip(src,"BattleStats")
	return swapPet