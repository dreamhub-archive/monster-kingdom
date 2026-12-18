obj/Moves
	Fire
		effectIcon="Fire"
		soundEffect='Fire1.ogg'
		causesEffects=list("Burn"=10)
		desc="An attack that can cause BURN."

		elementType="Fire"
		category="Special"
		power=40
		accuracy=100
		maxPP=25
		introduced="Monster Kingdom"
	Fear
		effectIcon="Fear"
		soundEffect='Monster2.ogg'
		effectsStatStages=list("attack"=-1)
		desc="Lowers an enemy's ATTACK."

		elementType="Normal"
		category="Status"
		power=0
		accuracy=100
		maxPP=40
		introduced="Monster Kingdom"
	Whiplash
		effectIcon="Swoop"
		soundEffect='Wind1.ogg'
		effectsStatStages=list("defense"=-1)
		desc="Lowers an enemy's DEFENSE."

		elementType="Normal"
		category="Status"
		power=0
		accuracy=100
		maxPP=30
		introduced="Monster Kingdom"
	Blood_Suck
		stealsLife=0.5
		effectIcon="SoulSteal"
		soundEffect='Heal4.ogg'
		desc="Steals 1/2 of the damage inflicted."

		elementType="Bug"
		category="Physical"
		power=20
		accuracy=100
		maxPP=15
		introduced="Monster Kingdom"
	Poison_Cloud
		effectIcon="PoisonCloud"
		soundEffect='Poison.ogg'
		causesEffects=list("Poison"=100)
		desc="An attack that may cause POISON."

		elementType="Poison"
		category="Status"
		power=0
		accuracy=85
		maxPP=40
		introduced="Monster Kingdom"