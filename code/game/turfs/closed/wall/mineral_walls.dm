/turf/closed/wall/mineral
	icon = 'icons/turf/walls.dmi'
	baseturfs = /turf/open/floor/dirt/road
	wallclimb = TRUE
	explosion_block = 10
	damage_deflection = 0

	smoothing_flags = NONE
	smoothing_groups = null
	smoothing_list = null

	var/last_event = 0
	var/active = null

/turf/closed/wall/mineral/examine()
	. += ..()
	if(uses_integrity)
		var/healthpercent = (atom_integrity / max_integrity) * 100
		switch(healthpercent)
			if(80 to 99)
				. += "It almost looks intact."
			if(70 to 80)
				. += "It looks slightly damaged."
			if(60 to 70)
				. += "It looks damaged."
			if(40 to 60)
				. += "It looks quite damaged."
			if(25 to 40)
				. += "It appears heavily damaged."
			if(10 to 25)
				. += "It appears heavily damaged and crumbling!"
			if(1 to 10)
				. +=  "<span class='warning'>It's falling apart!</span>"
