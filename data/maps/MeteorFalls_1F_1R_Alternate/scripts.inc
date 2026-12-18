MeteorFalls_1F_1R_Alternate_MapScripts::
	.byte 0


MeteorFalls_1F_1R_Alternate_EventScript_Congratulations_Sign::
# 4 "data/maps/MeteorFalls_1F_1R_Alternate/scripts.pory"
	lockall
# 5 "data/maps/MeteorFalls_1F_1R_Alternate/scripts.pory"
	msgbox MeteorFalls_1F_1R_Alternate_EventScript_Congratulations_Sign_Text_0
# 6 "data/maps/MeteorFalls_1F_1R_Alternate/scripts.pory"
	releaseall
	return


MeteorFalls_1F_1R_Alternate_EventScript_Congratulations_Sign_Text_0:
# 5 "data/maps/MeteorFalls_1F_1R_Alternate/scripts.pory"
	.string "Congratulations!\pYou failed the puzzle.$"
