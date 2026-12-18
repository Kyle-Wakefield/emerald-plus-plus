cave_MapScripts::
	.byte 0


Cave_EventScript_Flash_Check::
# 4 "data/scripts/cave.pory"
	msgbox Cave_EventScript_Flash_Check_Text_0, MSGBOX_AUTOCLOSE
# 5 "data/scripts/cave.pory"
	lockall
# 6 "data/scripts/cave.pory"
	goto_if_unset FLAG_BADGE01_GET, Cave_EventScript_Flash_Check_2
# 11 "data/scripts/cave.pory"
	checkpartymove MOVE_FLASH
# 12 "data/scripts/cave.pory"
	compare VAR_RESULT, PARTY_SIZE
	goto_if_eq Cave_EventScript_Flash_Check_5
# 17 "data/scripts/cave.pory"
	msgbox Cave_EventScript_Flash_Check_Text_3, MSGBOX_YESNO
# 18 "data/scripts/cave.pory"
	compare VAR_RESULT, YES
	goto_if_eq Cave_EventScript_Flash_Check_8
# 22 "data/scripts/cave.pory"
	msgbox Cave_EventScript_Flash_Check_Text_4, MSGBOX_AUTOCLOSE
# 23 "data/scripts/cave.pory"
	call ForceLeaveCave
Cave_EventScript_Flash_Check_1:
# 27 "data/scripts/cave.pory"
	releaseall
	end

Cave_EventScript_Flash_Check_2:
# 7 "data/scripts/cave.pory"
	msgbox Cave_EventScript_Flash_Check_Text_1
# 8 "data/scripts/cave.pory"
	call ForceLeaveCave
	goto Cave_EventScript_Flash_Check_1

Cave_EventScript_Flash_Check_5:
# 13 "data/scripts/cave.pory"
	msgbox Cave_EventScript_Flash_Check_Text_2, MSGBOX_AUTOCLOSE
# 14 "data/scripts/cave.pory"
	call ForceLeaveCave
	goto Cave_EventScript_Flash_Check_1

Cave_EventScript_Flash_Check_8:
# 19 "data/scripts/cave.pory"
	call UseFlash
	goto Cave_EventScript_Flash_Check_1


ForceLeaveCave::
# 32 "data/scripts/cave.pory"
	special ForcedMovement_WalkSouth
	end


UseFlash::
# 37 "data/scripts/cave.pory"
	setvar VAR_TEMP_0, 1
# 38 "data/scripts/cave.pory"
	msgbox UseFlash_Text_0, MSGBOX_AUTOCLOSE
	end


Cave_EventScript_Flash_Check_Text_0:
# 4 "data/scripts/cave.pory"
	.string "initiate flash check$"

Cave_EventScript_Flash_Check_Text_1:
# 7 "data/scripts/cave.pory"
	.string "It's too dark to continue. You don't\nhave the required badge to use flash.$"

Cave_EventScript_Flash_Check_Text_2:
# 13 "data/scripts/cave.pory"
	.string "It's too dark to continue. You don't\nhave a Pokemon that knows flash.$"

Cave_EventScript_Flash_Check_Text_3:
# 17 "data/scripts/cave.pory"
	.string "The cave is dark. Use Flash?$"

Cave_EventScript_Flash_Check_Text_4:
# 22 "data/scripts/cave.pory"
	.string "It's too dark to continue.$"

UseFlash_Text_0:
# 38 "data/scripts/cave.pory"
	.string "insert flash implementation here$"
