# 1 "data/maps/LittlerootTown/scripts.pory"

# 2 "data/maps/LittlerootTown/scripts.pory"
LittlerootTown_MapScripts::
# 3 "data/maps/LittlerootTown/scripts.pory"
	map_script MAP_SCRIPT_ON_TRANSITION, LittlerootTown_OnTransition
# 4 "data/maps/LittlerootTown/scripts.pory"
	map_script MAP_SCRIPT_ON_FRAME_TABLE, LittlerootTown_OnFrame
# 5 "data/maps/LittlerootTown/scripts.pory"
	map_script MAP_SCRIPT_ON_WARP_INTO_MAP_TABLE, LittlerootTown_OnWarp
# 6 "data/maps/LittlerootTown/scripts.pory"
	.byte 0
# 7 "data/maps/LittlerootTown/scripts.pory"

# 8 "data/maps/LittlerootTown/scripts.pory"
	@ State descriptions for VAR_LITTLEROOT_TOWN_STATE
# 9 "data/maps/LittlerootTown/scripts.pory"
	@ 1: Met Rival
# 10 "data/maps/LittlerootTown/scripts.pory"
	@ 2: Saving Birch
# 11 "data/maps/LittlerootTown/scripts.pory"
	@ 3: Received Pokedex
# 12 "data/maps/LittlerootTown/scripts.pory"
	@ 4: Received Running Shoes
# 13 "data/maps/LittlerootTown/scripts.pory"

# 14 "data/maps/LittlerootTown/scripts.pory"
	@ State descriptions for VAR_LITTLEROOT_INTRO_STATE
# 15 "data/maps/LittlerootTown/scripts.pory"
	@ 1: In truck male
# 16 "data/maps/LittlerootTown/scripts.pory"
	@ 2: In truck female
# 17 "data/maps/LittlerootTown/scripts.pory"
	@ 3: Entered house
# 18 "data/maps/LittlerootTown/scripts.pory"
	@ 4: Told to go set clock
# 19 "data/maps/LittlerootTown/scripts.pory"
	@ 5: Entered 2F to set clock
# 20 "data/maps/LittlerootTown/scripts.pory"
	@ 6: Set clock
# 21 "data/maps/LittlerootTown/scripts.pory"
	@ 7: Told to go meet rival
# 22 "data/maps/LittlerootTown/scripts.pory"

# 23 "data/maps/LittlerootTown/scripts.pory"
	@ State descriptions for VAR_LITTLEROOT_HOUSES_STATE_MAY
# 24 "data/maps/LittlerootTown/scripts.pory"
	@                    and VAR_LITTLEROOT_HOUSES_STATE_BRENDAN
# 25 "data/maps/LittlerootTown/scripts.pory"
	@ 1: On Truck (and is corresponding gender)
# 26 "data/maps/LittlerootTown/scripts.pory"
	@ 2: Met Rival's Mom (and is corresponding gender)
# 27 "data/maps/LittlerootTown/scripts.pory"
	@ 3: Entered Hall of Fame
# 28 "data/maps/LittlerootTown/scripts.pory"
	@ 4: Completed Lati TV / SS Ticket event
# 29 "data/maps/LittlerootTown/scripts.pory"
	@ 5: Exited house after above event
# 30 "data/maps/LittlerootTown/scripts.pory"

# 31 "data/maps/LittlerootTown/scripts.pory"
	@ State descriptions for VAR_LITTLEROOT_RIVAL_STATE
# 32 "data/maps/LittlerootTown/scripts.pory"
	@ 1: Never occurs
# 33 "data/maps/LittlerootTown/scripts.pory"
	@ 2: Entered Rival's bedroom
# 34 "data/maps/LittlerootTown/scripts.pory"
	@ 3: Met Rival
# 35 "data/maps/LittlerootTown/scripts.pory"
	@ 4: Received Pokedex
# 36 "data/maps/LittlerootTown/scripts.pory"

# 37 "data/maps/LittlerootTown/scripts.pory"

# 38 "data/maps/LittlerootTown/scripts.pory"
LittlerootTown_OnTransition:
# 39 "data/maps/LittlerootTown/scripts.pory"
	setflag FLAG_VISITED_LITTLEROOT_TOWN
# 40 "data/maps/LittlerootTown/scripts.pory"
	call Common_EventScript_SetupRivalGfxId
# 41 "data/maps/LittlerootTown/scripts.pory"
	call_if_eq VAR_LITTLEROOT_INTRO_STATE, 2, LittlerootTown_EventScript_MoveMomToMaysDoor
# 42 "data/maps/LittlerootTown/scripts.pory"
	call_if_unset FLAG_RESCUED_BIRCH, LittlerootTown_EventScript_SetTwinPos
# 43 "data/maps/LittlerootTown/scripts.pory"
	call_if_eq VAR_LITTLEROOT_TOWN_STATE, 3, LittlerootTown_EventScript_SetMomStandingInFrontOfDoorPos
# 44 "data/maps/LittlerootTown/scripts.pory"
	call_if_eq VAR_LITTLEROOT_HOUSES_STATE_MAY, 4, LittlerootTown_EventScript_SetExitedHouseAfterLatiSSTicketEvent
# 45 "data/maps/LittlerootTown/scripts.pory"
	call_if_eq VAR_LITTLEROOT_HOUSES_STATE_BRENDAN, 4, LittlerootTown_EventScript_SetExitedHouseAfterLatiSSTicketEvent
# 46 "data/maps/LittlerootTown/scripts.pory"
	call_if_eq VAR_OLDALE_RIVAL_STATE, 1, LittlerootTown_EventScript_MoveRivalFromOldale
# 47 "data/maps/LittlerootTown/scripts.pory"
	call_if_eq VAR_LITTLEROOT_RIVAL_STATE, 3, LittlerootTown_EventScript_SetRivalLeftForRoute103
# 48 "data/maps/LittlerootTown/scripts.pory"
	call_if_eq VAR_DEX_UPGRADE_JOHTO_STARTER_STATE, 1, LittlerootTown_EventScript_HideMapNamePopup
# 49 "data/maps/LittlerootTown/scripts.pory"
	call_if_eq VAR_DEX_UPGRADE_JOHTO_STARTER_STATE, 2, LittlerootTown_EventScript_LeftLabAfterDexUpgrade
# 50 "data/maps/LittlerootTown/scripts.pory"
	end
# 51 "data/maps/LittlerootTown/scripts.pory"

# 52 "data/maps/LittlerootTown/scripts.pory"
LittlerootTown_EventScript_LeftLabAfterDexUpgrade::
# 53 "data/maps/LittlerootTown/scripts.pory"
	setvar VAR_DEX_UPGRADE_JOHTO_STARTER_STATE, 3
# 54 "data/maps/LittlerootTown/scripts.pory"
	return
# 55 "data/maps/LittlerootTown/scripts.pory"

# 56 "data/maps/LittlerootTown/scripts.pory"
LittlerootTown_EventScript_HideMapNamePopup::
# 57 "data/maps/LittlerootTown/scripts.pory"
	setflag FLAG_HIDE_MAP_NAME_POPUP
# 58 "data/maps/LittlerootTown/scripts.pory"
	return
# 59 "data/maps/LittlerootTown/scripts.pory"

# 60 "data/maps/LittlerootTown/scripts.pory"
LittlerootTown_EventScript_SetRivalLeftForRoute103::
# 61 "data/maps/LittlerootTown/scripts.pory"
	setflag FLAG_RIVAL_LEFT_FOR_ROUTE103
# 62 "data/maps/LittlerootTown/scripts.pory"
	return
# 63 "data/maps/LittlerootTown/scripts.pory"

# 64 "data/maps/LittlerootTown/scripts.pory"
LittlerootTown_EventScript_MoveRivalFromOldale::
# 65 "data/maps/LittlerootTown/scripts.pory"
	setvar VAR_OLDALE_RIVAL_STATE, 2
# 66 "data/maps/LittlerootTown/scripts.pory"
	setflag FLAG_HIDE_OLDALE_TOWN_RIVAL
# 67 "data/maps/LittlerootTown/scripts.pory"
	return
# 68 "data/maps/LittlerootTown/scripts.pory"

# 69 "data/maps/LittlerootTown/scripts.pory"
LittlerootTown_EventScript_SetExitedHouseAfterLatiSSTicketEvent::
# 70 "data/maps/LittlerootTown/scripts.pory"
	setvar VAR_LITTLEROOT_HOUSES_STATE_MAY, 5
# 71 "data/maps/LittlerootTown/scripts.pory"
	setvar VAR_LITTLEROOT_HOUSES_STATE_BRENDAN, 5
# 72 "data/maps/LittlerootTown/scripts.pory"
	return
# 73 "data/maps/LittlerootTown/scripts.pory"

# 74 "data/maps/LittlerootTown/scripts.pory"
LittlerootTown_EventScript_MoveMomToMaysDoor::
# 75 "data/maps/LittlerootTown/scripts.pory"
	setobjectxyperm LOCALID_LITTLEROOT_MOM, 14, 8
# 76 "data/maps/LittlerootTown/scripts.pory"
	return
# 77 "data/maps/LittlerootTown/scripts.pory"

# 78 "data/maps/LittlerootTown/scripts.pory"
LittlerootTown_EventScript_SetTwinPos::
# 79 "data/maps/LittlerootTown/scripts.pory"
	goto_if_eq VAR_LITTLEROOT_TOWN_STATE, 0, LittlerootTown_EventScript_SetTwinGuardingRoutePos
# 80 "data/maps/LittlerootTown/scripts.pory"
	setobjectxyperm LOCALID_LITTLEROOT_TWIN, 10, 1
# 81 "data/maps/LittlerootTown/scripts.pory"
	setobjectmovementtype LOCALID_LITTLEROOT_TWIN, MOVEMENT_TYPE_FACE_UP
# 82 "data/maps/LittlerootTown/scripts.pory"
	return
# 83 "data/maps/LittlerootTown/scripts.pory"

# 84 "data/maps/LittlerootTown/scripts.pory"
LittlerootTown_EventScript_SetTwinGuardingRoutePos::
# 85 "data/maps/LittlerootTown/scripts.pory"
	setobjectxyperm LOCALID_LITTLEROOT_TWIN, 7, 2
# 86 "data/maps/LittlerootTown/scripts.pory"
	setobjectmovementtype LOCALID_LITTLEROOT_TWIN, MOVEMENT_TYPE_FACE_DOWN
# 87 "data/maps/LittlerootTown/scripts.pory"
	return
# 88 "data/maps/LittlerootTown/scripts.pory"

# 89 "data/maps/LittlerootTown/scripts.pory"
LittlerootTown_EventScript_SetMomStandingInFrontOfDoorPos::
# 90 "data/maps/LittlerootTown/scripts.pory"
	clearflag FLAG_HIDE_LITTLEROOT_TOWN_MOM_OUTSIDE
# 91 "data/maps/LittlerootTown/scripts.pory"
	setobjectmovementtype LOCALID_LITTLEROOT_MOM, MOVEMENT_TYPE_FACE_DOWN
# 92 "data/maps/LittlerootTown/scripts.pory"
	checkplayergender
# 93 "data/maps/LittlerootTown/scripts.pory"
	call_if_eq VAR_RESULT, MALE, LittlerootTown_EventScript_SetMomInFrontOfDoorMale
# 94 "data/maps/LittlerootTown/scripts.pory"
	call_if_eq VAR_RESULT, FEMALE, LittlerootTown_EventScript_SetMomInFrontOfDoorFemale
# 95 "data/maps/LittlerootTown/scripts.pory"
	return
# 96 "data/maps/LittlerootTown/scripts.pory"

# 97 "data/maps/LittlerootTown/scripts.pory"
LittlerootTown_EventScript_SetMomInFrontOfDoorMale::
# 98 "data/maps/LittlerootTown/scripts.pory"
	setobjectxyperm LOCALID_LITTLEROOT_MOM, 5, 9
# 99 "data/maps/LittlerootTown/scripts.pory"
	return
# 100 "data/maps/LittlerootTown/scripts.pory"

# 101 "data/maps/LittlerootTown/scripts.pory"
LittlerootTown_EventScript_SetMomInFrontOfDoorFemale::
# 102 "data/maps/LittlerootTown/scripts.pory"
	setobjectxyperm LOCALID_LITTLEROOT_MOM, 14, 9
# 103 "data/maps/LittlerootTown/scripts.pory"
	return
# 104 "data/maps/LittlerootTown/scripts.pory"

# 105 "data/maps/LittlerootTown/scripts.pory"
LittlerootTown_OnFrame:
# 106 "data/maps/LittlerootTown/scripts.pory"
	map_script_2 VAR_LITTLEROOT_INTRO_STATE, 1, LittlerootTown_EventScript_StepOffTruckMale
# 107 "data/maps/LittlerootTown/scripts.pory"
	map_script_2 VAR_LITTLEROOT_INTRO_STATE, 2, LittlerootTown_EventScript_StepOffTruckFemale
# 108 "data/maps/LittlerootTown/scripts.pory"
	map_script_2 VAR_DEX_UPGRADE_JOHTO_STARTER_STATE, 1, LittlerootTown_EventScript_BeginDexUpgradeScene
# 109 "data/maps/LittlerootTown/scripts.pory"
	.2byte 0
# 110 "data/maps/LittlerootTown/scripts.pory"

# 111 "data/maps/LittlerootTown/scripts.pory"
LittlerootTown_EventScript_StepOffTruckMale::
# 112 "data/maps/LittlerootTown/scripts.pory"
	lockall
# 113 "data/maps/LittlerootTown/scripts.pory"
	setvar VAR_0x8004, 5
# 114 "data/maps/LittlerootTown/scripts.pory"
	setvar VAR_0x8005, 8
# 115 "data/maps/LittlerootTown/scripts.pory"
	call LittlerootTown_EventScript_GoInsideWithMom
# 116 "data/maps/LittlerootTown/scripts.pory"
	setflag FLAG_HIDE_LITTLEROOT_TOWN_BRENDANS_HOUSE_TRUCK
# 117 "data/maps/LittlerootTown/scripts.pory"
	warpsilent MAP_LITTLEROOT_TOWN_BRENDANS_HOUSE_1F, 8, 8
# 118 "data/maps/LittlerootTown/scripts.pory"
	waitstate
# 119 "data/maps/LittlerootTown/scripts.pory"
	releaseall
# 120 "data/maps/LittlerootTown/scripts.pory"
	end
# 121 "data/maps/LittlerootTown/scripts.pory"

# 122 "data/maps/LittlerootTown/scripts.pory"
LittlerootTown_EventScript_StepOffTruckFemale::
# 123 "data/maps/LittlerootTown/scripts.pory"
	lockall
# 124 "data/maps/LittlerootTown/scripts.pory"
	setvar VAR_0x8004, 14
# 125 "data/maps/LittlerootTown/scripts.pory"
	setvar VAR_0x8005, 8
# 126 "data/maps/LittlerootTown/scripts.pory"
	call LittlerootTown_EventScript_GoInsideWithMom
# 127 "data/maps/LittlerootTown/scripts.pory"
	setflag FLAG_HIDE_LITTLEROOT_TOWN_MAYS_HOUSE_TRUCK
# 128 "data/maps/LittlerootTown/scripts.pory"
	warpsilent MAP_LITTLEROOT_TOWN_MAYS_HOUSE_1F, 2, 8
# 129 "data/maps/LittlerootTown/scripts.pory"
	waitstate
# 130 "data/maps/LittlerootTown/scripts.pory"
	releaseall
# 131 "data/maps/LittlerootTown/scripts.pory"
	end
# 132 "data/maps/LittlerootTown/scripts.pory"

# 133 "data/maps/LittlerootTown/scripts.pory"
LittlerootTown_EventScript_GoInsideWithMom::
# 134 "data/maps/LittlerootTown/scripts.pory"
	delay 15
# 135 "data/maps/LittlerootTown/scripts.pory"
	playse SE_LEDGE
# 136 "data/maps/LittlerootTown/scripts.pory"
	applymovement LOCALID_PLAYER, LittlerootTown_Movement_PlayerStepOffTruck
# 137 "data/maps/LittlerootTown/scripts.pory"
	waitmovement 0
# 138 "data/maps/LittlerootTown/scripts.pory"
	opendoor VAR_0x8004, VAR_0x8005
# 139 "data/maps/LittlerootTown/scripts.pory"
	waitdooranim
# 140 "data/maps/LittlerootTown/scripts.pory"
	addobject LOCALID_LITTLEROOT_MOM
# 141 "data/maps/LittlerootTown/scripts.pory"
	applymovement LOCALID_LITTLEROOT_MOM, LittlerootTown_Movement_MomExitHouse
# 142 "data/maps/LittlerootTown/scripts.pory"
	waitmovement 0
# 143 "data/maps/LittlerootTown/scripts.pory"
	closedoor VAR_0x8004, VAR_0x8005
# 144 "data/maps/LittlerootTown/scripts.pory"
	waitdooranim
# 145 "data/maps/LittlerootTown/scripts.pory"
	delay 10
# 146 "data/maps/LittlerootTown/scripts.pory"
	applymovement LOCALID_LITTLEROOT_MOM, LittlerootTown_Movement_MomApproachPlayerAtTruck
# 147 "data/maps/LittlerootTown/scripts.pory"
	waitmovement 0
# 148 "data/maps/LittlerootTown/scripts.pory"
	msgbox LittlerootTown_Text_OurNewHomeLetsGoInside, MSGBOX_DEFAULT
# 149 "data/maps/LittlerootTown/scripts.pory"
	closemessage
# 150 "data/maps/LittlerootTown/scripts.pory"
	applymovement LOCALID_LITTLEROOT_MOM, LittlerootTown_Movement_MomApproachDoor
# 151 "data/maps/LittlerootTown/scripts.pory"
	applymovement LOCALID_PLAYER, LittlerootTown_Movement_PlayerApproachDoor
# 152 "data/maps/LittlerootTown/scripts.pory"
	waitmovement 0
# 153 "data/maps/LittlerootTown/scripts.pory"
	opendoor VAR_0x8004, VAR_0x8005
# 154 "data/maps/LittlerootTown/scripts.pory"
	waitdooranim
# 155 "data/maps/LittlerootTown/scripts.pory"
	applymovement LOCALID_LITTLEROOT_MOM, LittlerootTown_Movement_MomEnterHouse
# 156 "data/maps/LittlerootTown/scripts.pory"
	applymovement LOCALID_PLAYER, LittlerootTown_Movement_PlayerEnterHouse
# 157 "data/maps/LittlerootTown/scripts.pory"
	waitmovement 0
# 158 "data/maps/LittlerootTown/scripts.pory"
	setflag FLAG_HIDE_LITTLEROOT_TOWN_MOM_OUTSIDE
# 159 "data/maps/LittlerootTown/scripts.pory"
	setvar VAR_LITTLEROOT_INTRO_STATE, 3
# 160 "data/maps/LittlerootTown/scripts.pory"
	hideobjectat LOCALID_PLAYER, 0
# 161 "data/maps/LittlerootTown/scripts.pory"
	closedoor VAR_0x8004, VAR_0x8005
# 162 "data/maps/LittlerootTown/scripts.pory"
	waitdooranim
# 163 "data/maps/LittlerootTown/scripts.pory"
	clearflag FLAG_HIDE_LITTLEROOT_TOWN_FAT_MAN
# 164 "data/maps/LittlerootTown/scripts.pory"
	clearflag FLAG_HIDE_MAP_NAME_POPUP
# 165 "data/maps/LittlerootTown/scripts.pory"
	return
# 166 "data/maps/LittlerootTown/scripts.pory"

# 167 "data/maps/LittlerootTown/scripts.pory"
LittlerootTown_Movement_MomExitHouse:
# 168 "data/maps/LittlerootTown/scripts.pory"
	walk_down
# 169 "data/maps/LittlerootTown/scripts.pory"
	step_end
# 170 "data/maps/LittlerootTown/scripts.pory"

# 171 "data/maps/LittlerootTown/scripts.pory"
LittlerootTown_Movement_MomApproachPlayerAtTruck:
# 172 "data/maps/LittlerootTown/scripts.pory"
	walk_down
# 173 "data/maps/LittlerootTown/scripts.pory"
	walk_in_place_faster_left
# 174 "data/maps/LittlerootTown/scripts.pory"
	step_end
# 175 "data/maps/LittlerootTown/scripts.pory"

# 176 "data/maps/LittlerootTown/scripts.pory"
LittlerootTown_Movement_MomApproachDoor:
# 177 "data/maps/LittlerootTown/scripts.pory"
	delay_16
# 178 "data/maps/LittlerootTown/scripts.pory"
	delay_8
# 179 "data/maps/LittlerootTown/scripts.pory"
	walk_up
# 180 "data/maps/LittlerootTown/scripts.pory"
	step_end
# 181 "data/maps/LittlerootTown/scripts.pory"

# 182 "data/maps/LittlerootTown/scripts.pory"
LittlerootTown_Movement_MomEnterHouse:
# 183 "data/maps/LittlerootTown/scripts.pory"
	walk_up
# 184 "data/maps/LittlerootTown/scripts.pory"
	set_invisible
# 185 "data/maps/LittlerootTown/scripts.pory"
	step_end
# 186 "data/maps/LittlerootTown/scripts.pory"

# 187 "data/maps/LittlerootTown/scripts.pory"
LittlerootTown_Movement_PlayerApproachDoor:
# 188 "data/maps/LittlerootTown/scripts.pory"
	delay_16
# 189 "data/maps/LittlerootTown/scripts.pory"
	delay_8
# 190 "data/maps/LittlerootTown/scripts.pory"
	walk_right
# 191 "data/maps/LittlerootTown/scripts.pory"
	walk_in_place_faster_up
# 192 "data/maps/LittlerootTown/scripts.pory"
	step_end
# 193 "data/maps/LittlerootTown/scripts.pory"

# 194 "data/maps/LittlerootTown/scripts.pory"
LittlerootTown_Movement_PlayerEnterHouse:
# 195 "data/maps/LittlerootTown/scripts.pory"
	walk_up
# 196 "data/maps/LittlerootTown/scripts.pory"
	walk_up
# 197 "data/maps/LittlerootTown/scripts.pory"
	step_end
# 198 "data/maps/LittlerootTown/scripts.pory"

# 199 "data/maps/LittlerootTown/scripts.pory"
LittlerootTown_Movement_PlayerStepOffTruck:
# 200 "data/maps/LittlerootTown/scripts.pory"
	jump_right
# 201 "data/maps/LittlerootTown/scripts.pory"
	delay_16
# 202 "data/maps/LittlerootTown/scripts.pory"
	delay_16
# 203 "data/maps/LittlerootTown/scripts.pory"
	delay_16
# 204 "data/maps/LittlerootTown/scripts.pory"
	step_end
# 205 "data/maps/LittlerootTown/scripts.pory"

# 206 "data/maps/LittlerootTown/scripts.pory"
LittlerootTown_EventScript_BeginDexUpgradeScene::
# 207 "data/maps/LittlerootTown/scripts.pory"
	lockall
# 208 "data/maps/LittlerootTown/scripts.pory"
	playse SE_PIN
# 209 "data/maps/LittlerootTown/scripts.pory"
	applymovement LOCALID_LITTLEROOT_BIRCH, Common_Movement_ExclamationMark
# 210 "data/maps/LittlerootTown/scripts.pory"
	waitmovement 0
# 211 "data/maps/LittlerootTown/scripts.pory"
	delay 80
# 212 "data/maps/LittlerootTown/scripts.pory"
	msgbox LittlerootTown_Text_BirchSomethingToShowYouAtLab, MSGBOX_DEFAULT
# 213 "data/maps/LittlerootTown/scripts.pory"
	closemessage
# 214 "data/maps/LittlerootTown/scripts.pory"
	clearflag FLAG_HIDE_LITTLEROOT_TOWN_RIVAL
# 215 "data/maps/LittlerootTown/scripts.pory"
	clearflag FLAG_HIDE_LITTLEROOT_TOWN_BIRCH
# 216 "data/maps/LittlerootTown/scripts.pory"
	delay 20
# 217 "data/maps/LittlerootTown/scripts.pory"
	clearflag FLAG_HIDE_MAP_NAME_POPUP
# 218 "data/maps/LittlerootTown/scripts.pory"
	warp MAP_LITTLEROOT_TOWN_PROFESSOR_BIRCHS_LAB, 6, 5
# 219 "data/maps/LittlerootTown/scripts.pory"
	waitstate
# 220 "data/maps/LittlerootTown/scripts.pory"
	releaseall
# 221 "data/maps/LittlerootTown/scripts.pory"
	end
# 222 "data/maps/LittlerootTown/scripts.pory"

# 223 "data/maps/LittlerootTown/scripts.pory"
LittlerootTown_OnWarp:
# 224 "data/maps/LittlerootTown/scripts.pory"
	map_script_2 VAR_DEX_UPGRADE_JOHTO_STARTER_STATE, 1, LittlerootTown_EventScript_SetRivalBirchPosForDexUpgrade
# 225 "data/maps/LittlerootTown/scripts.pory"
	.2byte 0
# 226 "data/maps/LittlerootTown/scripts.pory"

# 227 "data/maps/LittlerootTown/scripts.pory"
LittlerootTown_EventScript_SetRivalBirchPosForDexUpgrade::
# 228 "data/maps/LittlerootTown/scripts.pory"
	addobject LOCALID_LITTLEROOT_BIRCH
# 229 "data/maps/LittlerootTown/scripts.pory"
	addobject LOCALID_LITTLEROOT_RIVAL
# 230 "data/maps/LittlerootTown/scripts.pory"
	checkplayergender
# 231 "data/maps/LittlerootTown/scripts.pory"
	goto_if_eq VAR_RESULT, MALE, LittlerootTown_EventScript_SetRivalBirchPosForDexUpgradeMale
# 232 "data/maps/LittlerootTown/scripts.pory"
	goto LittlerootTown_EventScript_SetRivalBirchPosForDexUpgradeFemale
# 233 "data/maps/LittlerootTown/scripts.pory"
	end
# 234 "data/maps/LittlerootTown/scripts.pory"

# 235 "data/maps/LittlerootTown/scripts.pory"
LittlerootTown_EventScript_SetRivalBirchPosForDexUpgradeMale::
# 236 "data/maps/LittlerootTown/scripts.pory"
	setobjectxy LOCALID_LITTLEROOT_RIVAL, 6, 10
# 237 "data/maps/LittlerootTown/scripts.pory"
	setobjectxy LOCALID_LITTLEROOT_BIRCH, 5, 10
# 238 "data/maps/LittlerootTown/scripts.pory"
	end
# 239 "data/maps/LittlerootTown/scripts.pory"

# 240 "data/maps/LittlerootTown/scripts.pory"
LittlerootTown_EventScript_SetRivalBirchPosForDexUpgradeFemale::
# 241 "data/maps/LittlerootTown/scripts.pory"
	setobjectxy LOCALID_LITTLEROOT_RIVAL, 13, 10
# 242 "data/maps/LittlerootTown/scripts.pory"
	setobjectxy LOCALID_LITTLEROOT_BIRCH, 14, 10
# 243 "data/maps/LittlerootTown/scripts.pory"
	end
# 244 "data/maps/LittlerootTown/scripts.pory"

# 245 "data/maps/LittlerootTown/scripts.pory"
LittlerootTown_EventScript_FatMan::
# 246 "data/maps/LittlerootTown/scripts.pory"
	msgbox LittlerootTown_Text_CanUsePCToStoreItems, MSGBOX_NPC
# 247 "data/maps/LittlerootTown/scripts.pory"
	end
# 248 "data/maps/LittlerootTown/scripts.pory"

# 249 "data/maps/LittlerootTown/scripts.pory"
LittlerootTown_EventScript_Boy::
# 250 "data/maps/LittlerootTown/scripts.pory"
	msgbox LittlerootTown_Text_BirchSpendsDaysInLab, MSGBOX_NPC
# 251 "data/maps/LittlerootTown/scripts.pory"
	end
# 252 "data/maps/LittlerootTown/scripts.pory"

# 253 "data/maps/LittlerootTown/scripts.pory"
LittlerootTown_EventScript_Twin::
# 254 "data/maps/LittlerootTown/scripts.pory"
	lock
# 255 "data/maps/LittlerootTown/scripts.pory"
	faceplayer
# 256 "data/maps/LittlerootTown/scripts.pory"
	goto_if_set FLAG_ADVENTURE_STARTED, LittlerootTown_EventScript_GoodLuck
# 257 "data/maps/LittlerootTown/scripts.pory"
	goto_if_set FLAG_RESCUED_BIRCH, LittlerootTown_EventScript_YouSavedBirch
# 258 "data/maps/LittlerootTown/scripts.pory"
	goto_if_ne VAR_LITTLEROOT_TOWN_STATE, 0, LittlerootTown_EventScript_GoSaveBirch
# 259 "data/maps/LittlerootTown/scripts.pory"
	msgbox LittlerootTown_Text_IfYouGoInGrassPokemonWillJumpOut, MSGBOX_DEFAULT
# 260 "data/maps/LittlerootTown/scripts.pory"
	release
# 261 "data/maps/LittlerootTown/scripts.pory"
	end
# 262 "data/maps/LittlerootTown/scripts.pory"

# 263 "data/maps/LittlerootTown/scripts.pory"
LittlerootTown_EventScript_GoSaveBirch::
# 264 "data/maps/LittlerootTown/scripts.pory"
	special GetPlayerBigGuyGirlString
# 265 "data/maps/LittlerootTown/scripts.pory"
	msgbox LittlerootTown_Text_CanYouGoSeeWhatsHappening, MSGBOX_DEFAULT
# 266 "data/maps/LittlerootTown/scripts.pory"
	closemessage
# 267 "data/maps/LittlerootTown/scripts.pory"
	applymovement LOCALID_LITTLEROOT_TWIN, Common_Movement_FaceOriginalDirection
# 268 "data/maps/LittlerootTown/scripts.pory"
	waitmovement 0
# 269 "data/maps/LittlerootTown/scripts.pory"
	setvar VAR_LITTLEROOT_TOWN_STATE, 2
# 270 "data/maps/LittlerootTown/scripts.pory"
	release
# 271 "data/maps/LittlerootTown/scripts.pory"
	end
# 272 "data/maps/LittlerootTown/scripts.pory"

# 273 "data/maps/LittlerootTown/scripts.pory"
LittlerootTown_EventScript_YouSavedBirch::
# 274 "data/maps/LittlerootTown/scripts.pory"
	special GetPlayerBigGuyGirlString
# 275 "data/maps/LittlerootTown/scripts.pory"
	msgbox LittlerootTown_Text_YouSavedBirch, MSGBOX_DEFAULT
# 276 "data/maps/LittlerootTown/scripts.pory"
	release
# 277 "data/maps/LittlerootTown/scripts.pory"
	end
# 278 "data/maps/LittlerootTown/scripts.pory"

# 279 "data/maps/LittlerootTown/scripts.pory"
LittlerootTown_EventScript_GoodLuck::
# 280 "data/maps/LittlerootTown/scripts.pory"
	msgbox LittlerootTown_Text_GoodLuckCatchingPokemon, MSGBOX_DEFAULT
# 281 "data/maps/LittlerootTown/scripts.pory"
	release
# 282 "data/maps/LittlerootTown/scripts.pory"
	end
# 283 "data/maps/LittlerootTown/scripts.pory"

# 284 "data/maps/LittlerootTown/scripts.pory"
LittlerootTown_EventScript_NeedPokemonTriggerLeft::
# 285 "data/maps/LittlerootTown/scripts.pory"
	lockall
# 286 "data/maps/LittlerootTown/scripts.pory"
	applymovement LOCALID_LITTLEROOT_TWIN, LittlerootTown_Movement_TwinApproachPlayerLeft
# 287 "data/maps/LittlerootTown/scripts.pory"
	waitmovement 0
# 288 "data/maps/LittlerootTown/scripts.pory"
	call LittlerootTown_EventScript_DangerousWithoutPokemon
# 289 "data/maps/LittlerootTown/scripts.pory"
	applymovement LOCALID_LITTLEROOT_TWIN, LittlerootTown_Movement_TwinReturnLeft
# 290 "data/maps/LittlerootTown/scripts.pory"
	waitmovement 0
# 291 "data/maps/LittlerootTown/scripts.pory"
	releaseall
# 292 "data/maps/LittlerootTown/scripts.pory"
	end
# 293 "data/maps/LittlerootTown/scripts.pory"

# 294 "data/maps/LittlerootTown/scripts.pory"
LittlerootTown_EventScript_DangerousWithoutPokemon::
# 295 "data/maps/LittlerootTown/scripts.pory"
	msgbox LittlerootTown_Text_IfYouGoInGrassPokemonWillJumpOut, MSGBOX_DEFAULT
# 296 "data/maps/LittlerootTown/scripts.pory"
	closemessage
# 297 "data/maps/LittlerootTown/scripts.pory"
	applymovement LOCALID_LITTLEROOT_TWIN, LittlerootTown_Movement_TwinPushPlayerFromRoute
# 298 "data/maps/LittlerootTown/scripts.pory"
	applymovement LOCALID_PLAYER, LittlerootTown_Movement_PushPlayerBackFromRoute
# 299 "data/maps/LittlerootTown/scripts.pory"
	waitmovement 0
# 300 "data/maps/LittlerootTown/scripts.pory"
	msgbox LittlerootTown_Text_DangerousIfYouDontHavePokemon, MSGBOX_DEFAULT
# 301 "data/maps/LittlerootTown/scripts.pory"
	closemessage
# 302 "data/maps/LittlerootTown/scripts.pory"
	return
# 303 "data/maps/LittlerootTown/scripts.pory"

# 304 "data/maps/LittlerootTown/scripts.pory"
LittlerootTown_Movement_TwinApproachPlayerLeft:
# 305 "data/maps/LittlerootTown/scripts.pory"
	face_right
# 306 "data/maps/LittlerootTown/scripts.pory"
	delay_8
# 307 "data/maps/LittlerootTown/scripts.pory"
	disable_jump_landing_ground_effect
# 308 "data/maps/LittlerootTown/scripts.pory"
	jump_in_place_right
# 309 "data/maps/LittlerootTown/scripts.pory"
	delay_8
# 310 "data/maps/LittlerootTown/scripts.pory"
	walk_fast_right
# 311 "data/maps/LittlerootTown/scripts.pory"
	walk_fast_right
# 312 "data/maps/LittlerootTown/scripts.pory"
	walk_fast_right
# 313 "data/maps/LittlerootTown/scripts.pory"
	walk_fast_right
# 314 "data/maps/LittlerootTown/scripts.pory"
	walk_fast_up
# 315 "data/maps/LittlerootTown/scripts.pory"
	walk_fast_up
# 316 "data/maps/LittlerootTown/scripts.pory"
	walk_fast_left
# 317 "data/maps/LittlerootTown/scripts.pory"
	face_down
# 318 "data/maps/LittlerootTown/scripts.pory"
	step_end
# 319 "data/maps/LittlerootTown/scripts.pory"

# 320 "data/maps/LittlerootTown/scripts.pory"
LittlerootTown_Movement_TwinPushPlayerFromRoute:
# 321 "data/maps/LittlerootTown/scripts.pory"
	walk_down
# 322 "data/maps/LittlerootTown/scripts.pory"
	step_end
# 323 "data/maps/LittlerootTown/scripts.pory"

# 324 "data/maps/LittlerootTown/scripts.pory"
LittlerootTown_Movement_TwinReturnLeft:
# 325 "data/maps/LittlerootTown/scripts.pory"
	walk_right
# 326 "data/maps/LittlerootTown/scripts.pory"
	walk_down
# 327 "data/maps/LittlerootTown/scripts.pory"
	walk_down
# 328 "data/maps/LittlerootTown/scripts.pory"
	walk_left
# 329 "data/maps/LittlerootTown/scripts.pory"
	walk_left
# 330 "data/maps/LittlerootTown/scripts.pory"
	walk_left
# 331 "data/maps/LittlerootTown/scripts.pory"
	walk_left
# 332 "data/maps/LittlerootTown/scripts.pory"
	walk_up
# 333 "data/maps/LittlerootTown/scripts.pory"
	walk_in_place_faster_down
# 334 "data/maps/LittlerootTown/scripts.pory"
	step_end
# 335 "data/maps/LittlerootTown/scripts.pory"

# 336 "data/maps/LittlerootTown/scripts.pory"
LittlerootTown_Movement_PushPlayerBackFromRoute:
# 337 "data/maps/LittlerootTown/scripts.pory"
	lock_facing_direction
# 338 "data/maps/LittlerootTown/scripts.pory"
	walk_down
# 339 "data/maps/LittlerootTown/scripts.pory"
	unlock_facing_direction
# 340 "data/maps/LittlerootTown/scripts.pory"
	step_end
# 341 "data/maps/LittlerootTown/scripts.pory"

# 342 "data/maps/LittlerootTown/scripts.pory"
LittlerootTown_EventScript_NeedPokemonTriggerRight::
# 343 "data/maps/LittlerootTown/scripts.pory"
	lockall
# 344 "data/maps/LittlerootTown/scripts.pory"
	applymovement LOCALID_LITTLEROOT_TWIN, LittlerootTown_Movement_TwinApproachPlayerRight
# 345 "data/maps/LittlerootTown/scripts.pory"
	waitmovement 0
# 346 "data/maps/LittlerootTown/scripts.pory"
	call LittlerootTown_EventScript_DangerousWithoutPokemon
# 347 "data/maps/LittlerootTown/scripts.pory"
	applymovement LOCALID_LITTLEROOT_TWIN, LittlerootTown_Movement_TwinReturnRight
# 348 "data/maps/LittlerootTown/scripts.pory"
	waitmovement 0
# 349 "data/maps/LittlerootTown/scripts.pory"
	releaseall
# 350 "data/maps/LittlerootTown/scripts.pory"
	end
# 351 "data/maps/LittlerootTown/scripts.pory"

# 352 "data/maps/LittlerootTown/scripts.pory"
LittlerootTown_Movement_TwinApproachPlayerRight:
# 353 "data/maps/LittlerootTown/scripts.pory"
	face_right
# 354 "data/maps/LittlerootTown/scripts.pory"
	delay_8
# 355 "data/maps/LittlerootTown/scripts.pory"
	disable_jump_landing_ground_effect
# 356 "data/maps/LittlerootTown/scripts.pory"
	jump_in_place_right
# 357 "data/maps/LittlerootTown/scripts.pory"
	delay_8
# 358 "data/maps/LittlerootTown/scripts.pory"
	walk_fast_right
# 359 "data/maps/LittlerootTown/scripts.pory"
	walk_fast_right
# 360 "data/maps/LittlerootTown/scripts.pory"
	walk_fast_right
# 361 "data/maps/LittlerootTown/scripts.pory"
	walk_fast_up
# 362 "data/maps/LittlerootTown/scripts.pory"
	walk_fast_up
# 363 "data/maps/LittlerootTown/scripts.pory"
	walk_fast_right
# 364 "data/maps/LittlerootTown/scripts.pory"
	face_down
# 365 "data/maps/LittlerootTown/scripts.pory"
	step_end
# 366 "data/maps/LittlerootTown/scripts.pory"

# 367 "data/maps/LittlerootTown/scripts.pory"
LittlerootTown_Movement_TwinReturnRight:
# 368 "data/maps/LittlerootTown/scripts.pory"
	walk_left
# 369 "data/maps/LittlerootTown/scripts.pory"
	walk_down
# 370 "data/maps/LittlerootTown/scripts.pory"
	walk_left
# 371 "data/maps/LittlerootTown/scripts.pory"
	walk_left
# 372 "data/maps/LittlerootTown/scripts.pory"
	walk_left
# 373 "data/maps/LittlerootTown/scripts.pory"
	walk_in_place_faster_down
# 374 "data/maps/LittlerootTown/scripts.pory"
	step_end
# 375 "data/maps/LittlerootTown/scripts.pory"

# 376 "data/maps/LittlerootTown/scripts.pory"
LittlerootTown_EventScript_GoSaveBirchTrigger::
# 377 "data/maps/LittlerootTown/scripts.pory"
	lockall
# 378 "data/maps/LittlerootTown/scripts.pory"
	applymovement LOCALID_LITTLEROOT_TWIN, Common_Movement_WalkInPlaceFasterRight
# 379 "data/maps/LittlerootTown/scripts.pory"
	waitmovement 0
# 380 "data/maps/LittlerootTown/scripts.pory"
	applymovement LOCALID_PLAYER, Common_Movement_WalkInPlaceFasterLeft
# 381 "data/maps/LittlerootTown/scripts.pory"
	waitmovement 0
# 382 "data/maps/LittlerootTown/scripts.pory"
	special GetPlayerBigGuyGirlString
# 383 "data/maps/LittlerootTown/scripts.pory"
	msgbox LittlerootTown_Text_CanYouGoSeeWhatsHappening, MSGBOX_DEFAULT
# 384 "data/maps/LittlerootTown/scripts.pory"
	closemessage
# 385 "data/maps/LittlerootTown/scripts.pory"
	applymovement LOCALID_LITTLEROOT_TWIN, Common_Movement_FaceOriginalDirection
# 386 "data/maps/LittlerootTown/scripts.pory"
	waitmovement 0
# 387 "data/maps/LittlerootTown/scripts.pory"
	setvar VAR_LITTLEROOT_TOWN_STATE, 2
# 388 "data/maps/LittlerootTown/scripts.pory"
	releaseall
# 389 "data/maps/LittlerootTown/scripts.pory"
	end
# 390 "data/maps/LittlerootTown/scripts.pory"

# 391 "data/maps/LittlerootTown/scripts.pory"
LittlerootTown_EventScript_TownSign::
# 392 "data/maps/LittlerootTown/scripts.pory"
	msgbox LittlerootTown_Text_TownSign, MSGBOX_SIGN
# 393 "data/maps/LittlerootTown/scripts.pory"
	end
# 394 "data/maps/LittlerootTown/scripts.pory"

# 395 "data/maps/LittlerootTown/scripts.pory"
LittlerootTown_EventScript_BirchsLabSign::
# 396 "data/maps/LittlerootTown/scripts.pory"
	msgbox LittlerootTown_Text_ProfBirchsLab, MSGBOX_SIGN
# 397 "data/maps/LittlerootTown/scripts.pory"
	end
# 398 "data/maps/LittlerootTown/scripts.pory"

# 399 "data/maps/LittlerootTown/scripts.pory"
LittlerootTown_EventScript_BrendansHouseSign::
# 400 "data/maps/LittlerootTown/scripts.pory"
	lockall
# 401 "data/maps/LittlerootTown/scripts.pory"
	checkplayergender
# 402 "data/maps/LittlerootTown/scripts.pory"
	call_if_eq VAR_RESULT, MALE, LittlerootTown_EventScript_PlayersHouseSignMale
# 403 "data/maps/LittlerootTown/scripts.pory"
	call_if_eq VAR_RESULT, FEMALE, LittlerootTown_EventScript_BirchsHouseSignFemale
# 404 "data/maps/LittlerootTown/scripts.pory"
	releaseall
# 405 "data/maps/LittlerootTown/scripts.pory"
	end
# 406 "data/maps/LittlerootTown/scripts.pory"

# 407 "data/maps/LittlerootTown/scripts.pory"
LittlerootTown_EventScript_PlayersHouseSignMale::
# 408 "data/maps/LittlerootTown/scripts.pory"
	msgbox LittlerootTown_Text_PlayersHouse, MSGBOX_DEFAULT
# 409 "data/maps/LittlerootTown/scripts.pory"
	return
# 410 "data/maps/LittlerootTown/scripts.pory"

# 411 "data/maps/LittlerootTown/scripts.pory"
LittlerootTown_EventScript_BirchsHouseSignFemale::
# 412 "data/maps/LittlerootTown/scripts.pory"
	msgbox LittlerootTown_Text_ProfBirchsHouse, MSGBOX_DEFAULT
# 413 "data/maps/LittlerootTown/scripts.pory"
	return
# 414 "data/maps/LittlerootTown/scripts.pory"

# 415 "data/maps/LittlerootTown/scripts.pory"
LittlerootTown_EventScript_MaysHouseSign::
# 416 "data/maps/LittlerootTown/scripts.pory"
	lockall
# 417 "data/maps/LittlerootTown/scripts.pory"
	checkplayergender
# 418 "data/maps/LittlerootTown/scripts.pory"
	call_if_eq VAR_RESULT, MALE, LittlerootTown_EventScript_BirchsHouseSignMale
# 419 "data/maps/LittlerootTown/scripts.pory"
	call_if_eq VAR_RESULT, FEMALE, LittlerootTown_EventScript_PlayersHouseSignFemale
# 420 "data/maps/LittlerootTown/scripts.pory"
	releaseall
# 421 "data/maps/LittlerootTown/scripts.pory"
	end
# 422 "data/maps/LittlerootTown/scripts.pory"

# 423 "data/maps/LittlerootTown/scripts.pory"
LittlerootTown_EventScript_BirchsHouseSignMale::
# 424 "data/maps/LittlerootTown/scripts.pory"
	msgbox LittlerootTown_Text_ProfBirchsHouse, MSGBOX_DEFAULT
# 425 "data/maps/LittlerootTown/scripts.pory"
	return
# 426 "data/maps/LittlerootTown/scripts.pory"

# 427 "data/maps/LittlerootTown/scripts.pory"
LittlerootTown_EventScript_PlayersHouseSignFemale::
# 428 "data/maps/LittlerootTown/scripts.pory"
	msgbox LittlerootTown_Text_PlayersHouse, MSGBOX_DEFAULT
# 429 "data/maps/LittlerootTown/scripts.pory"
	return
# 430 "data/maps/LittlerootTown/scripts.pory"

# 431 "data/maps/LittlerootTown/scripts.pory"
LittlerootTown_EventScript_GiveRunningShoesTrigger0::
# 432 "data/maps/LittlerootTown/scripts.pory"
	lockall
# 433 "data/maps/LittlerootTown/scripts.pory"
	setvar VAR_0x8008, 0
# 434 "data/maps/LittlerootTown/scripts.pory"
	setobjectxy LOCALID_LITTLEROOT_MOM, 10, 9
# 435 "data/maps/LittlerootTown/scripts.pory"
	goto LittlerootTown_EventScript_GiveRunningShoesTrigger
# 436 "data/maps/LittlerootTown/scripts.pory"
	end
# 437 "data/maps/LittlerootTown/scripts.pory"

# 438 "data/maps/LittlerootTown/scripts.pory"
LittlerootTown_EventScript_GiveRunningShoesTrigger1::
# 439 "data/maps/LittlerootTown/scripts.pory"
	lockall
# 440 "data/maps/LittlerootTown/scripts.pory"
	setvar VAR_0x8008, 1
# 441 "data/maps/LittlerootTown/scripts.pory"
	setobjectxy LOCALID_LITTLEROOT_MOM, 11, 9
# 442 "data/maps/LittlerootTown/scripts.pory"
	goto LittlerootTown_EventScript_GiveRunningShoesTrigger
# 443 "data/maps/LittlerootTown/scripts.pory"
	end
# 444 "data/maps/LittlerootTown/scripts.pory"

# 445 "data/maps/LittlerootTown/scripts.pory"
LittlerootTown_EventScript_GiveRunningShoesTrigger2::
# 446 "data/maps/LittlerootTown/scripts.pory"
	lockall
# 447 "data/maps/LittlerootTown/scripts.pory"
	setvar VAR_0x8008, 2
# 448 "data/maps/LittlerootTown/scripts.pory"
	goto LittlerootTown_EventScript_GiveRunningShoesTrigger
# 449 "data/maps/LittlerootTown/scripts.pory"
	end
# 450 "data/maps/LittlerootTown/scripts.pory"

# 451 "data/maps/LittlerootTown/scripts.pory"
LittlerootTown_EventScript_GiveRunningShoesTrigger3::
# 452 "data/maps/LittlerootTown/scripts.pory"
	lockall
# 453 "data/maps/LittlerootTown/scripts.pory"
	setvar VAR_0x8008, 3
# 454 "data/maps/LittlerootTown/scripts.pory"
	goto LittlerootTown_EventScript_GiveRunningShoesTrigger
# 455 "data/maps/LittlerootTown/scripts.pory"
	end
# 456 "data/maps/LittlerootTown/scripts.pory"

# 457 "data/maps/LittlerootTown/scripts.pory"
LittlerootTown_EventScript_GiveRunningShoesTrigger4::
# 458 "data/maps/LittlerootTown/scripts.pory"
	lockall
# 459 "data/maps/LittlerootTown/scripts.pory"
	setvar VAR_0x8008, 4
# 460 "data/maps/LittlerootTown/scripts.pory"
	goto LittlerootTown_EventScript_GiveRunningShoesTrigger
# 461 "data/maps/LittlerootTown/scripts.pory"
	end
# 462 "data/maps/LittlerootTown/scripts.pory"

# 463 "data/maps/LittlerootTown/scripts.pory"
LittlerootTown_EventScript_GiveRunningShoesTrigger5::
# 464 "data/maps/LittlerootTown/scripts.pory"
	lockall
# 465 "data/maps/LittlerootTown/scripts.pory"
	setvar VAR_0x8008, 5
# 466 "data/maps/LittlerootTown/scripts.pory"
	goto LittlerootTown_EventScript_GiveRunningShoesTrigger
# 467 "data/maps/LittlerootTown/scripts.pory"
	end
# 468 "data/maps/LittlerootTown/scripts.pory"

# 469 "data/maps/LittlerootTown/scripts.pory"
LittlerootTown_EventScript_GiveRunningShoesTrigger::
# 470 "data/maps/LittlerootTown/scripts.pory"
	checkplayergender
# 471 "data/maps/LittlerootTown/scripts.pory"
	call_if_eq VAR_RESULT, MALE, LittlerootTown_EventScript_MomNoticePlayerMale
# 472 "data/maps/LittlerootTown/scripts.pory"
	call_if_eq VAR_RESULT, FEMALE, LittlerootTown_EventScript_MomNoticePlayerFemale
# 473 "data/maps/LittlerootTown/scripts.pory"
	checkplayergender
# 474 "data/maps/LittlerootTown/scripts.pory"
	call_if_eq VAR_RESULT, MALE, LittlerootTown_EventScript_SetHomeDoorCoordsMale
# 475 "data/maps/LittlerootTown/scripts.pory"
	call_if_eq VAR_RESULT, FEMALE, LittlerootTown_EventScript_SetHomeDoorCoordsFemale
# 476 "data/maps/LittlerootTown/scripts.pory"
	msgbox LittlerootTown_Text_WaitPlayer, MSGBOX_DEFAULT
# 477 "data/maps/LittlerootTown/scripts.pory"
	closemessage
# 478 "data/maps/LittlerootTown/scripts.pory"
	checkplayergender
# 479 "data/maps/LittlerootTown/scripts.pory"
	call_if_eq VAR_RESULT, MALE, LittlerootTown_EventScript_MomApproachPlayerMale
# 480 "data/maps/LittlerootTown/scripts.pory"
	call_if_eq VAR_RESULT, FEMALE, LittlerootTown_EventScript_MomApproachPlayerFemale
# 481 "data/maps/LittlerootTown/scripts.pory"
	call LittlerootTown_EventScript_GiveRunningShoes
# 482 "data/maps/LittlerootTown/scripts.pory"
	checkplayergender
# 483 "data/maps/LittlerootTown/scripts.pory"
	call_if_eq VAR_RESULT, MALE, LittlerootTown_EventScript_MomReturnHomeMale
# 484 "data/maps/LittlerootTown/scripts.pory"
	call_if_eq VAR_RESULT, FEMALE, LittlerootTown_EventScript_MomReturnHomeFemale
# 485 "data/maps/LittlerootTown/scripts.pory"
	goto LittlerootTown_EventScript_SetReceivedRunningShoes
# 486 "data/maps/LittlerootTown/scripts.pory"
	end
# 487 "data/maps/LittlerootTown/scripts.pory"

# 488 "data/maps/LittlerootTown/scripts.pory"
LittlerootTown_EventScript_SetHomeDoorCoordsMale::
# 489 "data/maps/LittlerootTown/scripts.pory"
	setvar VAR_0x8009, 5
# 490 "data/maps/LittlerootTown/scripts.pory"
	setvar VAR_0x800A, 8
# 491 "data/maps/LittlerootTown/scripts.pory"
	return
# 492 "data/maps/LittlerootTown/scripts.pory"

# 493 "data/maps/LittlerootTown/scripts.pory"
LittlerootTown_EventScript_SetHomeDoorCoordsFemale::
# 494 "data/maps/LittlerootTown/scripts.pory"
	setvar VAR_0x8009, 14
# 495 "data/maps/LittlerootTown/scripts.pory"
	setvar VAR_0x800A, 8
# 496 "data/maps/LittlerootTown/scripts.pory"
	return
# 497 "data/maps/LittlerootTown/scripts.pory"

# 498 "data/maps/LittlerootTown/scripts.pory"
LittlerootTown_EventScript_MomNoticePlayerMale::
# 499 "data/maps/LittlerootTown/scripts.pory"
	applymovement LOCALID_LITTLEROOT_MOM, Common_Movement_WalkInPlaceFasterRight
# 500 "data/maps/LittlerootTown/scripts.pory"
	waitmovement 0
# 501 "data/maps/LittlerootTown/scripts.pory"
	return
# 502 "data/maps/LittlerootTown/scripts.pory"

# 503 "data/maps/LittlerootTown/scripts.pory"
LittlerootTown_EventScript_MomNoticePlayerFemale::
# 504 "data/maps/LittlerootTown/scripts.pory"
	applymovement LOCALID_LITTLEROOT_MOM, Common_Movement_WalkInPlaceFasterLeft
# 505 "data/maps/LittlerootTown/scripts.pory"
	waitmovement 0
# 506 "data/maps/LittlerootTown/scripts.pory"
	return
# 507 "data/maps/LittlerootTown/scripts.pory"

# 508 "data/maps/LittlerootTown/scripts.pory"
LittlerootTown_EventScript_MomApproachPlayerMale::
# 509 "data/maps/LittlerootTown/scripts.pory"
	call_if_eq VAR_0x8008, 0, LittlerootTown_EventScript_MomApproachPlayer0
# 510 "data/maps/LittlerootTown/scripts.pory"
	call_if_eq VAR_0x8008, 1, LittlerootTown_EventScript_MomApproachPlayer1
# 511 "data/maps/LittlerootTown/scripts.pory"
	call_if_eq VAR_0x8008, 2, LittlerootTown_EventScript_MomApproachPlayerMale2
# 512 "data/maps/LittlerootTown/scripts.pory"
	call_if_eq VAR_0x8008, 3, LittlerootTown_EventScript_MomApproachPlayerMale3
# 513 "data/maps/LittlerootTown/scripts.pory"
	call_if_eq VAR_0x8008, 4, LittlerootTown_EventScript_MomApproachPlayerMale4
# 514 "data/maps/LittlerootTown/scripts.pory"
	call_if_eq VAR_0x8008, 5, LittlerootTown_EventScript_MomApproachPlayerMale5
# 515 "data/maps/LittlerootTown/scripts.pory"
	return
# 516 "data/maps/LittlerootTown/scripts.pory"

# 517 "data/maps/LittlerootTown/scripts.pory"
LittlerootTown_EventScript_MomApproachPlayerFemale::
# 518 "data/maps/LittlerootTown/scripts.pory"
	call_if_eq VAR_0x8008, 0, LittlerootTown_EventScript_MomApproachPlayer0
# 519 "data/maps/LittlerootTown/scripts.pory"
	call_if_eq VAR_0x8008, 1, LittlerootTown_EventScript_MomApproachPlayer1
# 520 "data/maps/LittlerootTown/scripts.pory"
	call_if_eq VAR_0x8008, 2, LittlerootTown_EventScript_MomApproachPlayerFemale2
# 521 "data/maps/LittlerootTown/scripts.pory"
	call_if_eq VAR_0x8008, 3, LittlerootTown_EventScript_MomApproachPlayerFemale3
# 522 "data/maps/LittlerootTown/scripts.pory"
	call_if_eq VAR_0x8008, 4, LittlerootTown_EventScript_MomApproachPlayerFemale4
# 523 "data/maps/LittlerootTown/scripts.pory"
	call_if_eq VAR_0x8008, 5, LittlerootTown_EventScript_MomApproachPlayerFemale5
# 524 "data/maps/LittlerootTown/scripts.pory"
	return
# 525 "data/maps/LittlerootTown/scripts.pory"

# 526 "data/maps/LittlerootTown/scripts.pory"
LittlerootTown_EventScript_MomApproachPlayer0::
# 527 "data/maps/LittlerootTown/scripts.pory"
	applymovement LOCALID_PLAYER, Common_Movement_WalkInPlaceFasterDown
# 528 "data/maps/LittlerootTown/scripts.pory"
	waitmovement 0
# 529 "data/maps/LittlerootTown/scripts.pory"
	applymovement LOCALID_LITTLEROOT_MOM, LittlerootTown_Movement_MomApproachPlayer0
# 530 "data/maps/LittlerootTown/scripts.pory"
	waitmovement 0
# 531 "data/maps/LittlerootTown/scripts.pory"
	return
# 532 "data/maps/LittlerootTown/scripts.pory"

# 533 "data/maps/LittlerootTown/scripts.pory"
LittlerootTown_EventScript_MomApproachPlayer1::
# 534 "data/maps/LittlerootTown/scripts.pory"
	applymovement LOCALID_PLAYER, Common_Movement_WalkInPlaceFasterDown
# 535 "data/maps/LittlerootTown/scripts.pory"
	waitmovement 0
# 536 "data/maps/LittlerootTown/scripts.pory"
	applymovement LOCALID_LITTLEROOT_MOM, LittlerootTown_Movement_MomApproachPlayer1
# 537 "data/maps/LittlerootTown/scripts.pory"
	waitmovement 0
# 538 "data/maps/LittlerootTown/scripts.pory"
	return
# 539 "data/maps/LittlerootTown/scripts.pory"

# 540 "data/maps/LittlerootTown/scripts.pory"
LittlerootTown_EventScript_MomApproachPlayerMale2::
# 541 "data/maps/LittlerootTown/scripts.pory"
	applymovement LOCALID_PLAYER, Common_Movement_WalkInPlaceFasterLeft
# 542 "data/maps/LittlerootTown/scripts.pory"
	waitmovement 0
# 543 "data/maps/LittlerootTown/scripts.pory"
	applymovement LOCALID_LITTLEROOT_MOM, LittlerootTown_Movement_MomApproachPlayerMale2
# 544 "data/maps/LittlerootTown/scripts.pory"
	waitmovement 0
# 545 "data/maps/LittlerootTown/scripts.pory"
	return
# 546 "data/maps/LittlerootTown/scripts.pory"

# 547 "data/maps/LittlerootTown/scripts.pory"
LittlerootTown_EventScript_MomApproachPlayerMale3::
# 548 "data/maps/LittlerootTown/scripts.pory"
	applymovement LOCALID_PLAYER, Common_Movement_WalkInPlaceFasterLeft
# 549 "data/maps/LittlerootTown/scripts.pory"
	waitmovement 0
# 550 "data/maps/LittlerootTown/scripts.pory"
	applymovement LOCALID_LITTLEROOT_MOM, LittlerootTown_Movement_MomApproachPlayerMale3
# 551 "data/maps/LittlerootTown/scripts.pory"
	waitmovement 0
# 552 "data/maps/LittlerootTown/scripts.pory"
	return
# 553 "data/maps/LittlerootTown/scripts.pory"

# 554 "data/maps/LittlerootTown/scripts.pory"
LittlerootTown_EventScript_MomApproachPlayerMale4::
# 555 "data/maps/LittlerootTown/scripts.pory"
	applymovement LOCALID_PLAYER, Common_Movement_WalkInPlaceFasterLeft
# 556 "data/maps/LittlerootTown/scripts.pory"
	waitmovement 0
# 557 "data/maps/LittlerootTown/scripts.pory"
	applymovement LOCALID_LITTLEROOT_MOM, LittlerootTown_Movement_MomApproachPlayerMale4
# 558 "data/maps/LittlerootTown/scripts.pory"
	waitmovement 0
# 559 "data/maps/LittlerootTown/scripts.pory"
	return
# 560 "data/maps/LittlerootTown/scripts.pory"

# 561 "data/maps/LittlerootTown/scripts.pory"
LittlerootTown_EventScript_MomApproachPlayerMale5::
# 562 "data/maps/LittlerootTown/scripts.pory"
	applymovement LOCALID_PLAYER, Common_Movement_WalkInPlaceFasterLeft
# 563 "data/maps/LittlerootTown/scripts.pory"
	waitmovement 0
# 564 "data/maps/LittlerootTown/scripts.pory"
	applymovement LOCALID_LITTLEROOT_MOM, LittlerootTown_Movement_MomApproachPlayerMale5
# 565 "data/maps/LittlerootTown/scripts.pory"
	waitmovement 0
# 566 "data/maps/LittlerootTown/scripts.pory"
	return
# 567 "data/maps/LittlerootTown/scripts.pory"

# 568 "data/maps/LittlerootTown/scripts.pory"
LittlerootTown_EventScript_MomApproachPlayerFemale2::
# 569 "data/maps/LittlerootTown/scripts.pory"
	applymovement LOCALID_PLAYER, Common_Movement_WalkInPlaceFasterRight
# 570 "data/maps/LittlerootTown/scripts.pory"
	waitmovement 0
# 571 "data/maps/LittlerootTown/scripts.pory"
	applymovement LOCALID_LITTLEROOT_MOM, LittlerootTown_Movement_MomApproachPlayerFemale2
# 572 "data/maps/LittlerootTown/scripts.pory"
	waitmovement 0
# 573 "data/maps/LittlerootTown/scripts.pory"
	return
# 574 "data/maps/LittlerootTown/scripts.pory"

# 575 "data/maps/LittlerootTown/scripts.pory"
LittlerootTown_EventScript_MomApproachPlayerFemale3::
# 576 "data/maps/LittlerootTown/scripts.pory"
	applymovement LOCALID_PLAYER, Common_Movement_WalkInPlaceFasterRight
# 577 "data/maps/LittlerootTown/scripts.pory"
	waitmovement 0
# 578 "data/maps/LittlerootTown/scripts.pory"
	applymovement LOCALID_LITTLEROOT_MOM, LittlerootTown_Movement_MomApproachPlayerFemale3
# 579 "data/maps/LittlerootTown/scripts.pory"
	waitmovement 0
# 580 "data/maps/LittlerootTown/scripts.pory"
	return
# 581 "data/maps/LittlerootTown/scripts.pory"

# 582 "data/maps/LittlerootTown/scripts.pory"
LittlerootTown_EventScript_MomApproachPlayerFemale4::
# 583 "data/maps/LittlerootTown/scripts.pory"
	applymovement LOCALID_PLAYER, Common_Movement_WalkInPlaceFasterRight
# 584 "data/maps/LittlerootTown/scripts.pory"
	waitmovement 0
# 585 "data/maps/LittlerootTown/scripts.pory"
	applymovement LOCALID_LITTLEROOT_MOM, LittlerootTown_Movement_MomApproachPlayerFemale4
# 586 "data/maps/LittlerootTown/scripts.pory"
	waitmovement 0
# 587 "data/maps/LittlerootTown/scripts.pory"
	return
# 588 "data/maps/LittlerootTown/scripts.pory"

# 589 "data/maps/LittlerootTown/scripts.pory"
LittlerootTown_EventScript_MomApproachPlayerFemale5::
# 590 "data/maps/LittlerootTown/scripts.pory"
	applymovement LOCALID_PLAYER, Common_Movement_WalkInPlaceFasterRight
# 591 "data/maps/LittlerootTown/scripts.pory"
	waitmovement 0
# 592 "data/maps/LittlerootTown/scripts.pory"
	applymovement LOCALID_LITTLEROOT_MOM, LittlerootTown_Movement_MomApproachPlayerFemale5
# 593 "data/maps/LittlerootTown/scripts.pory"
	waitmovement 0
# 594 "data/maps/LittlerootTown/scripts.pory"
	return
# 595 "data/maps/LittlerootTown/scripts.pory"

# 596 "data/maps/LittlerootTown/scripts.pory"
LittlerootTown_EventScript_MomReturnHomeMale::
# 597 "data/maps/LittlerootTown/scripts.pory"
	call_if_eq VAR_0x8008, 0, LittlerootTown_EventScript_MomReturnHome0
# 598 "data/maps/LittlerootTown/scripts.pory"
	call_if_eq VAR_0x8008, 1, LittlerootTown_EventScript_MomReturnHome1
# 599 "data/maps/LittlerootTown/scripts.pory"
	call_if_eq VAR_0x8008, 2, LittlerootTown_EventScript_MomReturnHomeMale2
# 600 "data/maps/LittlerootTown/scripts.pory"
	call_if_eq VAR_0x8008, 3, LittlerootTown_EventScript_MomReturnHomeMale3
# 601 "data/maps/LittlerootTown/scripts.pory"
	call_if_eq VAR_0x8008, 4, LittlerootTown_EventScript_MomReturnHomeMale4
# 602 "data/maps/LittlerootTown/scripts.pory"
	call_if_eq VAR_0x8008, 5, LittlerootTown_EventScript_MomReturnHomeMale5
# 603 "data/maps/LittlerootTown/scripts.pory"
	return
# 604 "data/maps/LittlerootTown/scripts.pory"

# 605 "data/maps/LittlerootTown/scripts.pory"
LittlerootTown_EventScript_MomReturnHomeFemale::
# 606 "data/maps/LittlerootTown/scripts.pory"
	call_if_eq VAR_0x8008, 0, LittlerootTown_EventScript_MomReturnHome0
# 607 "data/maps/LittlerootTown/scripts.pory"
	call_if_eq VAR_0x8008, 1, LittlerootTown_EventScript_MomReturnHome1
# 608 "data/maps/LittlerootTown/scripts.pory"
	call_if_eq VAR_0x8008, 2, LittlerootTown_EventScript_MomReturnHomeFemale2
# 609 "data/maps/LittlerootTown/scripts.pory"
	call_if_eq VAR_0x8008, 3, LittlerootTown_EventScript_MomReturnHomeFemale3
# 610 "data/maps/LittlerootTown/scripts.pory"
	call_if_eq VAR_0x8008, 4, LittlerootTown_EventScript_MomReturnHomeFemale4
# 611 "data/maps/LittlerootTown/scripts.pory"
	call_if_eq VAR_0x8008, 5, LittlerootTown_EventScript_MomReturnHomeFemale5
# 612 "data/maps/LittlerootTown/scripts.pory"
	return
# 613 "data/maps/LittlerootTown/scripts.pory"

# 614 "data/maps/LittlerootTown/scripts.pory"
LittlerootTown_EventScript_MomReturnHome0::
# 615 "data/maps/LittlerootTown/scripts.pory"
	applymovement LOCALID_LITTLEROOT_MOM, LittlerootTown_Movement_MomReturnHome0
# 616 "data/maps/LittlerootTown/scripts.pory"
	waitmovement 0
# 617 "data/maps/LittlerootTown/scripts.pory"
	return
# 618 "data/maps/LittlerootTown/scripts.pory"

# 619 "data/maps/LittlerootTown/scripts.pory"
LittlerootTown_EventScript_MomReturnHome1::
# 620 "data/maps/LittlerootTown/scripts.pory"
	applymovement LOCALID_LITTLEROOT_MOM, LittlerootTown_Movement_MomReturnHome1
# 621 "data/maps/LittlerootTown/scripts.pory"
	waitmovement 0
# 622 "data/maps/LittlerootTown/scripts.pory"
	return
# 623 "data/maps/LittlerootTown/scripts.pory"

# 624 "data/maps/LittlerootTown/scripts.pory"
LittlerootTown_EventScript_MomReturnHomeMale2::
# 625 "data/maps/LittlerootTown/scripts.pory"
	applymovement LOCALID_LITTLEROOT_MOM, LittlerootTown_Movement_MomReturnHomeMale2
# 626 "data/maps/LittlerootTown/scripts.pory"
	waitmovement 0
# 627 "data/maps/LittlerootTown/scripts.pory"
	opendoor VAR_0x8009, VAR_0x800A
# 628 "data/maps/LittlerootTown/scripts.pory"
	waitdooranim
# 629 "data/maps/LittlerootTown/scripts.pory"
	applymovement LOCALID_LITTLEROOT_MOM, LittlerootTown_Movement_MomExitThroughDoor
# 630 "data/maps/LittlerootTown/scripts.pory"
	waitmovement 0
# 631 "data/maps/LittlerootTown/scripts.pory"
	hideobjectat LOCALID_LITTLEROOT_MOM, MAP_LITTLEROOT_TOWN
# 632 "data/maps/LittlerootTown/scripts.pory"
	closedoor VAR_0x8009, VAR_0x800A
# 633 "data/maps/LittlerootTown/scripts.pory"
	waitdooranim
# 634 "data/maps/LittlerootTown/scripts.pory"
	return
# 635 "data/maps/LittlerootTown/scripts.pory"

# 636 "data/maps/LittlerootTown/scripts.pory"
LittlerootTown_EventScript_MomReturnHomeMale3::
# 637 "data/maps/LittlerootTown/scripts.pory"
	applymovement LOCALID_LITTLEROOT_MOM, LittlerootTown_Movement_MomReturnHomeMale3
# 638 "data/maps/LittlerootTown/scripts.pory"
	waitmovement 0
# 639 "data/maps/LittlerootTown/scripts.pory"
	opendoor VAR_0x8009, VAR_0x800A
# 640 "data/maps/LittlerootTown/scripts.pory"
	waitdooranim
# 641 "data/maps/LittlerootTown/scripts.pory"
	applymovement LOCALID_LITTLEROOT_MOM, LittlerootTown_Movement_MomExitThroughDoor
# 642 "data/maps/LittlerootTown/scripts.pory"
	waitmovement 0
# 643 "data/maps/LittlerootTown/scripts.pory"
	hideobjectat LOCALID_LITTLEROOT_MOM, MAP_LITTLEROOT_TOWN
# 644 "data/maps/LittlerootTown/scripts.pory"
	closedoor VAR_0x8009, VAR_0x800A
# 645 "data/maps/LittlerootTown/scripts.pory"
	waitdooranim
# 646 "data/maps/LittlerootTown/scripts.pory"
	return
# 647 "data/maps/LittlerootTown/scripts.pory"

# 648 "data/maps/LittlerootTown/scripts.pory"
LittlerootTown_EventScript_MomReturnHomeMale4::
# 649 "data/maps/LittlerootTown/scripts.pory"
	applymovement LOCALID_LITTLEROOT_MOM, LittlerootTown_Movement_MomReturnHomeMale4
# 650 "data/maps/LittlerootTown/scripts.pory"
	waitmovement 0
# 651 "data/maps/LittlerootTown/scripts.pory"
	opendoor VAR_0x8009, VAR_0x800A
# 652 "data/maps/LittlerootTown/scripts.pory"
	waitdooranim
# 653 "data/maps/LittlerootTown/scripts.pory"
	applymovement LOCALID_LITTLEROOT_MOM, LittlerootTown_Movement_MomExitThroughDoor
# 654 "data/maps/LittlerootTown/scripts.pory"
	waitmovement 0
# 655 "data/maps/LittlerootTown/scripts.pory"
	hideobjectat LOCALID_LITTLEROOT_MOM, MAP_LITTLEROOT_TOWN
# 656 "data/maps/LittlerootTown/scripts.pory"
	closedoor VAR_0x8009, VAR_0x800A
# 657 "data/maps/LittlerootTown/scripts.pory"
	waitdooranim
# 658 "data/maps/LittlerootTown/scripts.pory"
	return
# 659 "data/maps/LittlerootTown/scripts.pory"

# 660 "data/maps/LittlerootTown/scripts.pory"
LittlerootTown_EventScript_MomReturnHomeMale5::
# 661 "data/maps/LittlerootTown/scripts.pory"
	applymovement LOCALID_LITTLEROOT_MOM, LittlerootTown_Movement_MomReturnHomeMale5
# 662 "data/maps/LittlerootTown/scripts.pory"
	waitmovement 0
# 663 "data/maps/LittlerootTown/scripts.pory"
	opendoor VAR_0x8009, VAR_0x800A
# 664 "data/maps/LittlerootTown/scripts.pory"
	waitdooranim
# 665 "data/maps/LittlerootTown/scripts.pory"
	applymovement LOCALID_LITTLEROOT_MOM, LittlerootTown_Movement_MomExitThroughDoor
# 666 "data/maps/LittlerootTown/scripts.pory"
	waitmovement 0
# 667 "data/maps/LittlerootTown/scripts.pory"
	hideobjectat LOCALID_LITTLEROOT_MOM, MAP_LITTLEROOT_TOWN
# 668 "data/maps/LittlerootTown/scripts.pory"
	closedoor VAR_0x8009, VAR_0x800A
# 669 "data/maps/LittlerootTown/scripts.pory"
	waitdooranim
# 670 "data/maps/LittlerootTown/scripts.pory"
	return
# 671 "data/maps/LittlerootTown/scripts.pory"

# 672 "data/maps/LittlerootTown/scripts.pory"
LittlerootTown_EventScript_MomReturnHomeFemale2::
# 673 "data/maps/LittlerootTown/scripts.pory"
	applymovement LOCALID_LITTLEROOT_MOM, LittlerootTown_Movement_MomReturnHomeFemale2
# 674 "data/maps/LittlerootTown/scripts.pory"
	waitmovement 0
# 675 "data/maps/LittlerootTown/scripts.pory"
	opendoor VAR_0x8009, VAR_0x800A
# 676 "data/maps/LittlerootTown/scripts.pory"
	waitdooranim
# 677 "data/maps/LittlerootTown/scripts.pory"
	applymovement LOCALID_LITTLEROOT_MOM, LittlerootTown_Movement_MomExitThroughDoor
# 678 "data/maps/LittlerootTown/scripts.pory"
	waitmovement 0
# 679 "data/maps/LittlerootTown/scripts.pory"
	hideobjectat LOCALID_LITTLEROOT_MOM, MAP_LITTLEROOT_TOWN
# 680 "data/maps/LittlerootTown/scripts.pory"
	closedoor VAR_0x8009, VAR_0x800A
# 681 "data/maps/LittlerootTown/scripts.pory"
	waitdooranim
# 682 "data/maps/LittlerootTown/scripts.pory"
	return
# 683 "data/maps/LittlerootTown/scripts.pory"

# 684 "data/maps/LittlerootTown/scripts.pory"
LittlerootTown_EventScript_MomReturnHomeFemale3::
# 685 "data/maps/LittlerootTown/scripts.pory"
	applymovement LOCALID_LITTLEROOT_MOM, LittlerootTown_Movement_MomReturnHomeFemale3
# 686 "data/maps/LittlerootTown/scripts.pory"
	waitmovement 0
# 687 "data/maps/LittlerootTown/scripts.pory"
	opendoor VAR_0x8009, VAR_0x800A
# 688 "data/maps/LittlerootTown/scripts.pory"
	waitdooranim
# 689 "data/maps/LittlerootTown/scripts.pory"
	applymovement LOCALID_LITTLEROOT_MOM, LittlerootTown_Movement_MomExitThroughDoor
# 690 "data/maps/LittlerootTown/scripts.pory"
	waitmovement 0
# 691 "data/maps/LittlerootTown/scripts.pory"
	hideobjectat LOCALID_LITTLEROOT_MOM, MAP_LITTLEROOT_TOWN
# 692 "data/maps/LittlerootTown/scripts.pory"
	closedoor VAR_0x8009, VAR_0x800A
# 693 "data/maps/LittlerootTown/scripts.pory"
	waitdooranim
# 694 "data/maps/LittlerootTown/scripts.pory"
	return
# 695 "data/maps/LittlerootTown/scripts.pory"

# 696 "data/maps/LittlerootTown/scripts.pory"
LittlerootTown_EventScript_MomReturnHomeFemale4::
# 697 "data/maps/LittlerootTown/scripts.pory"
	applymovement LOCALID_LITTLEROOT_MOM, LittlerootTown_Movement_MomReturnHomeFemale4
# 698 "data/maps/LittlerootTown/scripts.pory"
	waitmovement 0
# 699 "data/maps/LittlerootTown/scripts.pory"
	opendoor VAR_0x8009, VAR_0x800A
# 700 "data/maps/LittlerootTown/scripts.pory"
	waitdooranim
# 701 "data/maps/LittlerootTown/scripts.pory"
	applymovement LOCALID_LITTLEROOT_MOM, LittlerootTown_Movement_MomExitThroughDoor
# 702 "data/maps/LittlerootTown/scripts.pory"
	waitmovement 0
# 703 "data/maps/LittlerootTown/scripts.pory"
	hideobjectat LOCALID_LITTLEROOT_MOM, MAP_LITTLEROOT_TOWN
# 704 "data/maps/LittlerootTown/scripts.pory"
	closedoor VAR_0x8009, VAR_0x800A
# 705 "data/maps/LittlerootTown/scripts.pory"
	waitdooranim
# 706 "data/maps/LittlerootTown/scripts.pory"
	return
# 707 "data/maps/LittlerootTown/scripts.pory"

# 708 "data/maps/LittlerootTown/scripts.pory"
LittlerootTown_EventScript_MomReturnHomeFemale5::
# 709 "data/maps/LittlerootTown/scripts.pory"
	applymovement LOCALID_LITTLEROOT_MOM, LittlerootTown_Movement_MomReturnHomeFemale5
# 710 "data/maps/LittlerootTown/scripts.pory"
	waitmovement 0
# 711 "data/maps/LittlerootTown/scripts.pory"
	opendoor VAR_0x8009, VAR_0x800A
# 712 "data/maps/LittlerootTown/scripts.pory"
	waitdooranim
# 713 "data/maps/LittlerootTown/scripts.pory"
	applymovement LOCALID_LITTLEROOT_MOM, LittlerootTown_Movement_MomExitThroughDoor
# 714 "data/maps/LittlerootTown/scripts.pory"
	waitmovement 0
# 715 "data/maps/LittlerootTown/scripts.pory"
	hideobjectat LOCALID_LITTLEROOT_MOM, MAP_LITTLEROOT_TOWN
# 716 "data/maps/LittlerootTown/scripts.pory"
	closedoor VAR_0x8009, VAR_0x800A
# 717 "data/maps/LittlerootTown/scripts.pory"
	waitdooranim
# 718 "data/maps/LittlerootTown/scripts.pory"
	return
# 719 "data/maps/LittlerootTown/scripts.pory"

# 720 "data/maps/LittlerootTown/scripts.pory"
LittlerootTown_Movement_MomApproachPlayer0:
# 721 "data/maps/LittlerootTown/scripts.pory"
	walk_up
# 722 "data/maps/LittlerootTown/scripts.pory"
	walk_up
# 723 "data/maps/LittlerootTown/scripts.pory"
	walk_up
# 724 "data/maps/LittlerootTown/scripts.pory"
	walk_up
# 725 "data/maps/LittlerootTown/scripts.pory"
	walk_up
# 726 "data/maps/LittlerootTown/scripts.pory"
	walk_up
# 727 "data/maps/LittlerootTown/scripts.pory"
	step_end
# 728 "data/maps/LittlerootTown/scripts.pory"

# 729 "data/maps/LittlerootTown/scripts.pory"
LittlerootTown_Movement_MomApproachPlayer1:
# 730 "data/maps/LittlerootTown/scripts.pory"
	walk_up
# 731 "data/maps/LittlerootTown/scripts.pory"
	walk_up
# 732 "data/maps/LittlerootTown/scripts.pory"
	walk_up
# 733 "data/maps/LittlerootTown/scripts.pory"
	walk_up
# 734 "data/maps/LittlerootTown/scripts.pory"
	walk_up
# 735 "data/maps/LittlerootTown/scripts.pory"
	walk_up
# 736 "data/maps/LittlerootTown/scripts.pory"
	step_end
# 737 "data/maps/LittlerootTown/scripts.pory"

# 738 "data/maps/LittlerootTown/scripts.pory"
LittlerootTown_Movement_MomApproachPlayerMale2:
# 739 "data/maps/LittlerootTown/scripts.pory"
	walk_right
# 740 "data/maps/LittlerootTown/scripts.pory"
	walk_right
# 741 "data/maps/LittlerootTown/scripts.pory"
	walk_right
# 742 "data/maps/LittlerootTown/scripts.pory"
	walk_right
# 743 "data/maps/LittlerootTown/scripts.pory"
	step_end
# 744 "data/maps/LittlerootTown/scripts.pory"

# 745 "data/maps/LittlerootTown/scripts.pory"
LittlerootTown_Movement_MomApproachPlayerMale3:
# 746 "data/maps/LittlerootTown/scripts.pory"
	walk_right
# 747 "data/maps/LittlerootTown/scripts.pory"
	walk_right
# 748 "data/maps/LittlerootTown/scripts.pory"
	walk_right
# 749 "data/maps/LittlerootTown/scripts.pory"
	walk_right
# 750 "data/maps/LittlerootTown/scripts.pory"
	walk_right
# 751 "data/maps/LittlerootTown/scripts.pory"
	step_end
# 752 "data/maps/LittlerootTown/scripts.pory"

# 753 "data/maps/LittlerootTown/scripts.pory"
LittlerootTown_Movement_MomApproachPlayerMale4:
# 754 "data/maps/LittlerootTown/scripts.pory"
	walk_right
# 755 "data/maps/LittlerootTown/scripts.pory"
	walk_right
# 756 "data/maps/LittlerootTown/scripts.pory"
	step_end
# 757 "data/maps/LittlerootTown/scripts.pory"

# 758 "data/maps/LittlerootTown/scripts.pory"
LittlerootTown_Movement_MomApproachPlayerMale5:
# 759 "data/maps/LittlerootTown/scripts.pory"
	walk_right
# 760 "data/maps/LittlerootTown/scripts.pory"
	walk_right
# 761 "data/maps/LittlerootTown/scripts.pory"
	walk_right
# 762 "data/maps/LittlerootTown/scripts.pory"
	step_end
# 763 "data/maps/LittlerootTown/scripts.pory"

# 764 "data/maps/LittlerootTown/scripts.pory"
LittlerootTown_Movement_MomApproachPlayerFemale2:
# 765 "data/maps/LittlerootTown/scripts.pory"
	walk_left
# 766 "data/maps/LittlerootTown/scripts.pory"
	walk_left
# 767 "data/maps/LittlerootTown/scripts.pory"
	walk_left
# 768 "data/maps/LittlerootTown/scripts.pory"
	step_end
# 769 "data/maps/LittlerootTown/scripts.pory"

# 770 "data/maps/LittlerootTown/scripts.pory"
LittlerootTown_Movement_MomApproachPlayerFemale3:
# 771 "data/maps/LittlerootTown/scripts.pory"
	walk_left
# 772 "data/maps/LittlerootTown/scripts.pory"
	walk_left
# 773 "data/maps/LittlerootTown/scripts.pory"
	step_end
# 774 "data/maps/LittlerootTown/scripts.pory"

# 775 "data/maps/LittlerootTown/scripts.pory"
LittlerootTown_Movement_MomApproachPlayerFemale4:
# 776 "data/maps/LittlerootTown/scripts.pory"
	walk_left
# 777 "data/maps/LittlerootTown/scripts.pory"
	walk_left
# 778 "data/maps/LittlerootTown/scripts.pory"
	walk_left
# 779 "data/maps/LittlerootTown/scripts.pory"
	walk_left
# 780 "data/maps/LittlerootTown/scripts.pory"
	walk_left
# 781 "data/maps/LittlerootTown/scripts.pory"
	step_end
# 782 "data/maps/LittlerootTown/scripts.pory"

# 783 "data/maps/LittlerootTown/scripts.pory"
LittlerootTown_Movement_MomApproachPlayerFemale5:
# 784 "data/maps/LittlerootTown/scripts.pory"
	walk_left
# 785 "data/maps/LittlerootTown/scripts.pory"
	walk_left
# 786 "data/maps/LittlerootTown/scripts.pory"
	walk_left
# 787 "data/maps/LittlerootTown/scripts.pory"
	walk_left
# 788 "data/maps/LittlerootTown/scripts.pory"
	step_end
# 789 "data/maps/LittlerootTown/scripts.pory"

# 790 "data/maps/LittlerootTown/scripts.pory"
LittlerootTown_Movement_MomReturnHome0:
# 791 "data/maps/LittlerootTown/scripts.pory"
	walk_down
# 792 "data/maps/LittlerootTown/scripts.pory"
	walk_down
# 793 "data/maps/LittlerootTown/scripts.pory"
	walk_down
# 794 "data/maps/LittlerootTown/scripts.pory"
	walk_down
# 795 "data/maps/LittlerootTown/scripts.pory"
	walk_down
# 796 "data/maps/LittlerootTown/scripts.pory"
	step_end
# 797 "data/maps/LittlerootTown/scripts.pory"

# 798 "data/maps/LittlerootTown/scripts.pory"
LittlerootTown_Movement_MomReturnHome1:
# 799 "data/maps/LittlerootTown/scripts.pory"
	walk_down
# 800 "data/maps/LittlerootTown/scripts.pory"
	walk_down
# 801 "data/maps/LittlerootTown/scripts.pory"
	walk_down
# 802 "data/maps/LittlerootTown/scripts.pory"
	walk_down
# 803 "data/maps/LittlerootTown/scripts.pory"
	walk_down
# 804 "data/maps/LittlerootTown/scripts.pory"
	step_end
# 805 "data/maps/LittlerootTown/scripts.pory"

# 806 "data/maps/LittlerootTown/scripts.pory"
LittlerootTown_Movement_MomReturnHomeMale2:
# 807 "data/maps/LittlerootTown/scripts.pory"
	walk_left
# 808 "data/maps/LittlerootTown/scripts.pory"
	walk_left
# 809 "data/maps/LittlerootTown/scripts.pory"
	walk_left
# 810 "data/maps/LittlerootTown/scripts.pory"
	walk_left
# 811 "data/maps/LittlerootTown/scripts.pory"
	walk_in_place_faster_up
# 812 "data/maps/LittlerootTown/scripts.pory"
	step_end
# 813 "data/maps/LittlerootTown/scripts.pory"

# 814 "data/maps/LittlerootTown/scripts.pory"
LittlerootTown_Movement_MomReturnHomeMale3:
# 815 "data/maps/LittlerootTown/scripts.pory"
	walk_left
# 816 "data/maps/LittlerootTown/scripts.pory"
	walk_left
# 817 "data/maps/LittlerootTown/scripts.pory"
	walk_left
# 818 "data/maps/LittlerootTown/scripts.pory"
	walk_left
# 819 "data/maps/LittlerootTown/scripts.pory"
	walk_left
# 820 "data/maps/LittlerootTown/scripts.pory"
	walk_in_place_faster_up
# 821 "data/maps/LittlerootTown/scripts.pory"
	step_end
# 822 "data/maps/LittlerootTown/scripts.pory"

# 823 "data/maps/LittlerootTown/scripts.pory"
LittlerootTown_Movement_MomReturnHomeMale4:
# 824 "data/maps/LittlerootTown/scripts.pory"
	walk_left
# 825 "data/maps/LittlerootTown/scripts.pory"
	walk_left
# 826 "data/maps/LittlerootTown/scripts.pory"
	walk_in_place_faster_up
# 827 "data/maps/LittlerootTown/scripts.pory"
	step_end
# 828 "data/maps/LittlerootTown/scripts.pory"

# 829 "data/maps/LittlerootTown/scripts.pory"
LittlerootTown_Movement_MomReturnHomeMale5:
# 830 "data/maps/LittlerootTown/scripts.pory"
	walk_left
# 831 "data/maps/LittlerootTown/scripts.pory"
	walk_left
# 832 "data/maps/LittlerootTown/scripts.pory"
	walk_left
# 833 "data/maps/LittlerootTown/scripts.pory"
	walk_in_place_faster_up
# 834 "data/maps/LittlerootTown/scripts.pory"
	step_end
# 835 "data/maps/LittlerootTown/scripts.pory"

# 836 "data/maps/LittlerootTown/scripts.pory"
LittlerootTown_Movement_MomReturnHomeFemale2:
# 837 "data/maps/LittlerootTown/scripts.pory"
	walk_right
# 838 "data/maps/LittlerootTown/scripts.pory"
	walk_right
# 839 "data/maps/LittlerootTown/scripts.pory"
	walk_right
# 840 "data/maps/LittlerootTown/scripts.pory"
	walk_in_place_faster_up
# 841 "data/maps/LittlerootTown/scripts.pory"
	step_end
# 842 "data/maps/LittlerootTown/scripts.pory"

# 843 "data/maps/LittlerootTown/scripts.pory"
LittlerootTown_Movement_MomReturnHomeFemale3:
# 844 "data/maps/LittlerootTown/scripts.pory"
	walk_right
# 845 "data/maps/LittlerootTown/scripts.pory"
	walk_right
# 846 "data/maps/LittlerootTown/scripts.pory"
	walk_in_place_faster_up
# 847 "data/maps/LittlerootTown/scripts.pory"
	step_end
# 848 "data/maps/LittlerootTown/scripts.pory"

# 849 "data/maps/LittlerootTown/scripts.pory"
LittlerootTown_Movement_MomReturnHomeFemale4:
# 850 "data/maps/LittlerootTown/scripts.pory"
	walk_right
# 851 "data/maps/LittlerootTown/scripts.pory"
	walk_right
# 852 "data/maps/LittlerootTown/scripts.pory"
	walk_right
# 853 "data/maps/LittlerootTown/scripts.pory"
	walk_right
# 854 "data/maps/LittlerootTown/scripts.pory"
	walk_right
# 855 "data/maps/LittlerootTown/scripts.pory"
	walk_in_place_faster_up
# 856 "data/maps/LittlerootTown/scripts.pory"
	step_end
# 857 "data/maps/LittlerootTown/scripts.pory"

# 858 "data/maps/LittlerootTown/scripts.pory"
LittlerootTown_Movement_MomReturnHomeFemale5:
# 859 "data/maps/LittlerootTown/scripts.pory"
	walk_right
# 860 "data/maps/LittlerootTown/scripts.pory"
	walk_right
# 861 "data/maps/LittlerootTown/scripts.pory"
	walk_right
# 862 "data/maps/LittlerootTown/scripts.pory"
	walk_right
# 863 "data/maps/LittlerootTown/scripts.pory"
	walk_in_place_faster_up
# 864 "data/maps/LittlerootTown/scripts.pory"
	step_end
# 865 "data/maps/LittlerootTown/scripts.pory"

# 866 "data/maps/LittlerootTown/scripts.pory"
LittlerootTown_Movement_MomExitThroughDoor:
# 867 "data/maps/LittlerootTown/scripts.pory"
	walk_up
# 868 "data/maps/LittlerootTown/scripts.pory"
	step_end
# 869 "data/maps/LittlerootTown/scripts.pory"

# 870 "data/maps/LittlerootTown/scripts.pory"
LittlerootTown_EventScript_Mom::
# 871 "data/maps/LittlerootTown/scripts.pory"
	lock
# 872 "data/maps/LittlerootTown/scripts.pory"
	faceplayer
# 873 "data/maps/LittlerootTown/scripts.pory"
	checkplayergender
# 874 "data/maps/LittlerootTown/scripts.pory"
	call_if_eq VAR_RESULT, MALE, LittlerootTown_EventScript_SetHomeDoorCoordsMale
# 875 "data/maps/LittlerootTown/scripts.pory"
	call_if_eq VAR_RESULT, FEMALE, LittlerootTown_EventScript_SetHomeDoorCoordsFemale
# 876 "data/maps/LittlerootTown/scripts.pory"
	call LittlerootTown_EventScript_GiveRunningShoes
# 877 "data/maps/LittlerootTown/scripts.pory"
	applymovement LOCALID_LITTLEROOT_MOM, Common_Movement_WalkInPlaceFasterUp
# 878 "data/maps/LittlerootTown/scripts.pory"
	waitmovement 0
# 879 "data/maps/LittlerootTown/scripts.pory"
	opendoor VAR_0x8009, VAR_0x800A
# 880 "data/maps/LittlerootTown/scripts.pory"
	waitdooranim
# 881 "data/maps/LittlerootTown/scripts.pory"
	applymovement LOCALID_LITTLEROOT_MOM, LittlerootTown_Movement_MomExitThroughDoor
# 882 "data/maps/LittlerootTown/scripts.pory"
	waitmovement 0
# 883 "data/maps/LittlerootTown/scripts.pory"
	hideobjectat LOCALID_LITTLEROOT_MOM, MAP_LITTLEROOT_TOWN
# 884 "data/maps/LittlerootTown/scripts.pory"
	closedoor VAR_0x8009, VAR_0x800A
# 885 "data/maps/LittlerootTown/scripts.pory"
	waitdooranim
# 886 "data/maps/LittlerootTown/scripts.pory"
	goto LittlerootTown_EventScript_SetReceivedRunningShoes
# 887 "data/maps/LittlerootTown/scripts.pory"
	end
# 888 "data/maps/LittlerootTown/scripts.pory"

# 889 "data/maps/LittlerootTown/scripts.pory"
LittlerootTown_EventScript_SetReceivedRunningShoes::
# 890 "data/maps/LittlerootTown/scripts.pory"
	removeobject LOCALID_LITTLEROOT_MOM
# 891 "data/maps/LittlerootTown/scripts.pory"
	setflag FLAG_SYS_B_DASH
# 892 "data/maps/LittlerootTown/scripts.pory"
	setvar VAR_LITTLEROOT_TOWN_STATE, 4
# 893 "data/maps/LittlerootTown/scripts.pory"
	release
# 894 "data/maps/LittlerootTown/scripts.pory"
	end
# 895 "data/maps/LittlerootTown/scripts.pory"

# 896 "data/maps/LittlerootTown/scripts.pory"
LittlerootTown_EventScript_GiveRunningShoes::
# 897 "data/maps/LittlerootTown/scripts.pory"
	msgbox LittlerootTown_Text_WearTheseRunningShoes, MSGBOX_DEFAULT
# 898 "data/maps/LittlerootTown/scripts.pory"
	playfanfare MUS_OBTAIN_ITEM
# 899 "data/maps/LittlerootTown/scripts.pory"
	message LittlerootTown_Text_SwitchShoesWithRunningShoes
# 900 "data/maps/LittlerootTown/scripts.pory"
	waitfanfare
# 901 "data/maps/LittlerootTown/scripts.pory"
	setflag FLAG_RECEIVED_RUNNING_SHOES
# 902 "data/maps/LittlerootTown/scripts.pory"
	msgbox LittlerootTown_Text_ExplainRunningShoes, MSGBOX_DEFAULT
# 903 "data/maps/LittlerootTown/scripts.pory"
	msgbox LittlerootTown_Text_ComeHomeIfAnythingHappens, MSGBOX_DEFAULT
# 904 "data/maps/LittlerootTown/scripts.pory"
	closemessage
# 905 "data/maps/LittlerootTown/scripts.pory"
	delay 30
# 906 "data/maps/LittlerootTown/scripts.pory"
	return
# 907 "data/maps/LittlerootTown/scripts.pory"

# 908 "data/maps/LittlerootTown/scripts.pory"
LittlerootTown_Text_OurNewHomeLetsGoInside:
# 909 "data/maps/LittlerootTown/scripts.pory"
	.string "MOM: {PLAYER}, we're here, honey!\p"
# 910 "data/maps/LittlerootTown/scripts.pory"
	.string "It must be tiring riding with our things\n"
# 911 "data/maps/LittlerootTown/scripts.pory"
	.string "in the moving truck.\p"
# 912 "data/maps/LittlerootTown/scripts.pory"
	.string "Well, this is LITTLEROOT TOWN.\p"
# 913 "data/maps/LittlerootTown/scripts.pory"
	.string "How do you like it?\n"
# 914 "data/maps/LittlerootTown/scripts.pory"
	.string "This is our new home!\p"
# 915 "data/maps/LittlerootTown/scripts.pory"
	.string "It has a quaint feel, but it seems to be\n"
# 916 "data/maps/LittlerootTown/scripts.pory"
	.string "an easy place to live, don't you think?\p"
# 917 "data/maps/LittlerootTown/scripts.pory"
	.string "And, you get your own room, {PLAYER}!\n"
# 918 "data/maps/LittlerootTown/scripts.pory"
	.string "Let's go inside.$"
# 919 "data/maps/LittlerootTown/scripts.pory"

# 920 "data/maps/LittlerootTown/scripts.pory"
LittlerootTown_Text_WaitPlayer:
# 921 "data/maps/LittlerootTown/scripts.pory"
	.string "MOM: Wait, {PLAYER}!$"
# 922 "data/maps/LittlerootTown/scripts.pory"

# 923 "data/maps/LittlerootTown/scripts.pory"
LittlerootTown_Text_WearTheseRunningShoes:
# 924 "data/maps/LittlerootTown/scripts.pory"
	.string "MOM: {PLAYER}! {PLAYER}! Did you\n"
# 925 "data/maps/LittlerootTown/scripts.pory"
	.string "introduce yourself to PROF. BIRCH?\p"
# 926 "data/maps/LittlerootTown/scripts.pory"
	.string "Oh! What an adorable POKéMON!\n"
# 927 "data/maps/LittlerootTown/scripts.pory"
	.string "You got it from PROF. BIRCH. How nice!\p"
# 928 "data/maps/LittlerootTown/scripts.pory"
	.string "You're your father's child, all right.\n"
# 929 "data/maps/LittlerootTown/scripts.pory"
	.string "You look good together with POKéMON!\p"
# 930 "data/maps/LittlerootTown/scripts.pory"
	.string "Here, honey! If you're going out on an\n"
# 931 "data/maps/LittlerootTown/scripts.pory"
	.string "adventure, wear these RUNNING SHOES.\p"
# 932 "data/maps/LittlerootTown/scripts.pory"
	.string "They'll put a zip in your step!$"
# 933 "data/maps/LittlerootTown/scripts.pory"

# 934 "data/maps/LittlerootTown/scripts.pory"
LittlerootTown_Text_SwitchShoesWithRunningShoes:
# 935 "data/maps/LittlerootTown/scripts.pory"
	.string "{PLAYER} switched shoes with the\n"
# 936 "data/maps/LittlerootTown/scripts.pory"
	.string "RUNNING SHOES.$"
# 937 "data/maps/LittlerootTown/scripts.pory"

# 938 "data/maps/LittlerootTown/scripts.pory"
LittlerootTown_Text_ExplainRunningShoes:
# 939 "data/maps/LittlerootTown/scripts.pory"
	.string "MOM: {PLAYER}, those shoes came with\n"
# 940 "data/maps/LittlerootTown/scripts.pory"
	.string "instructions.\p"
# 941 "data/maps/LittlerootTown/scripts.pory"
	.string "“Press the B Button while wearing these\n"
# 942 "data/maps/LittlerootTown/scripts.pory"
	.string "RUNNING SHOES to run extra-fast!\p"
# 943 "data/maps/LittlerootTown/scripts.pory"
	.string "“Slip on these RUNNING SHOES and race\n"
# 944 "data/maps/LittlerootTown/scripts.pory"
	.string "in the great outdoors!”$"
# 945 "data/maps/LittlerootTown/scripts.pory"

# 946 "data/maps/LittlerootTown/scripts.pory"
LittlerootTown_Text_ComeHomeIfAnythingHappens:
# 947 "data/maps/LittlerootTown/scripts.pory"
	.string "… … … … … … … …\n"
# 948 "data/maps/LittlerootTown/scripts.pory"
	.string "… … … … … … … …\p"
# 949 "data/maps/LittlerootTown/scripts.pory"
	.string "To think that you have your very own\n"
# 950 "data/maps/LittlerootTown/scripts.pory"
	.string "POKéMON now…\l"
# 951 "data/maps/LittlerootTown/scripts.pory"
	.string "Your father will be overjoyed.\p"
# 952 "data/maps/LittlerootTown/scripts.pory"
	.string "…But please be careful.\n"
# 953 "data/maps/LittlerootTown/scripts.pory"
	.string "If anything happens, you can come home.\p"
# 954 "data/maps/LittlerootTown/scripts.pory"
	.string "Go on, go get them, honey!$"
# 955 "data/maps/LittlerootTown/scripts.pory"

# 956 "data/maps/LittlerootTown/scripts.pory"
LittlerootTown_Text_CanUsePCToStoreItems:
# 957 "data/maps/LittlerootTown/scripts.pory"
	.string "If you use a PC, you can store items\n"
# 958 "data/maps/LittlerootTown/scripts.pory"
	.string "and POKéMON.\p"
# 959 "data/maps/LittlerootTown/scripts.pory"
	.string "The power of science is staggering!$"
# 960 "data/maps/LittlerootTown/scripts.pory"

# 961 "data/maps/LittlerootTown/scripts.pory"
LittlerootTown_Text_BirchSpendsDaysInLab:
# 962 "data/maps/LittlerootTown/scripts.pory"
	.string "PROF. BIRCH spends days in his LAB\n"
# 963 "data/maps/LittlerootTown/scripts.pory"
	.string "studying, then he'll suddenly go out in\l"
# 964 "data/maps/LittlerootTown/scripts.pory"
	.string "the wild to do more research…\p"
# 965 "data/maps/LittlerootTown/scripts.pory"
	.string "When does PROF. BIRCH spend time\n"
# 966 "data/maps/LittlerootTown/scripts.pory"
	.string "at home?$"
# 967 "data/maps/LittlerootTown/scripts.pory"

# 968 "data/maps/LittlerootTown/scripts.pory"
LittlerootTown_Text_IfYouGoInGrassPokemonWillJumpOut:
# 969 "data/maps/LittlerootTown/scripts.pory"
	.string "Um, um, um!\p"
# 970 "data/maps/LittlerootTown/scripts.pory"
	.string "If you go outside and go in the grass,\n"
# 971 "data/maps/LittlerootTown/scripts.pory"
	.string "wild POKéMON will jump out!$"
# 972 "data/maps/LittlerootTown/scripts.pory"

# 973 "data/maps/LittlerootTown/scripts.pory"
LittlerootTown_Text_DangerousIfYouDontHavePokemon:
# 974 "data/maps/LittlerootTown/scripts.pory"
	.string "It's dangerous if you don't have\n"
# 975 "data/maps/LittlerootTown/scripts.pory"
	.string "your own POKéMON.$"
# 976 "data/maps/LittlerootTown/scripts.pory"

# 977 "data/maps/LittlerootTown/scripts.pory"
LittlerootTown_Text_CanYouGoSeeWhatsHappening:
# 978 "data/maps/LittlerootTown/scripts.pory"
	.string "Um, hi!\p"
# 979 "data/maps/LittlerootTown/scripts.pory"
	.string "There are scary POKéMON outside!\n"
# 980 "data/maps/LittlerootTown/scripts.pory"
	.string "I can hear their cries!\p"
# 981 "data/maps/LittlerootTown/scripts.pory"
	.string "I want to go see what's going on,\n"
# 982 "data/maps/LittlerootTown/scripts.pory"
	.string "but I don't have any POKéMON…\p"
# 983 "data/maps/LittlerootTown/scripts.pory"
	.string "Can you go see what's happening\n"
# 984 "data/maps/LittlerootTown/scripts.pory"
	.string "for me?$"
# 985 "data/maps/LittlerootTown/scripts.pory"

# 986 "data/maps/LittlerootTown/scripts.pory"
LittlerootTown_Text_YouSavedBirch:
# 987 "data/maps/LittlerootTown/scripts.pory"
	.string "You saved PROF. BIRCH!\n"
# 988 "data/maps/LittlerootTown/scripts.pory"
	.string "I'm so glad!$"
# 989 "data/maps/LittlerootTown/scripts.pory"

# 990 "data/maps/LittlerootTown/scripts.pory"
LittlerootTown_Text_GoodLuckCatchingPokemon:
# 991 "data/maps/LittlerootTown/scripts.pory"
	.string "Are you going to catch POKéMON?\n"
# 992 "data/maps/LittlerootTown/scripts.pory"
	.string "Good luck!$"
# 993 "data/maps/LittlerootTown/scripts.pory"

# 994 "data/maps/LittlerootTown/scripts.pory"
LittlerootTown_Text_TownSign:
# 995 "data/maps/LittlerootTown/scripts.pory"
	.string "LITTLEROOT TOWN\n"
# 996 "data/maps/LittlerootTown/scripts.pory"
	.string "“A town that can't be shaded any hue.”$"
# 997 "data/maps/LittlerootTown/scripts.pory"

# 998 "data/maps/LittlerootTown/scripts.pory"
LittlerootTown_Text_ProfBirchsLab:
# 999 "data/maps/LittlerootTown/scripts.pory"
	.string "PROF. BIRCH'S POKéMON LAB$"
# 1000 "data/maps/LittlerootTown/scripts.pory"

# 1001 "data/maps/LittlerootTown/scripts.pory"
LittlerootTown_Text_PlayersHouse:
# 1002 "data/maps/LittlerootTown/scripts.pory"
	.string "{PLAYER}'s HOUSE$"
# 1003 "data/maps/LittlerootTown/scripts.pory"

# 1004 "data/maps/LittlerootTown/scripts.pory"
LittlerootTown_Text_ProfBirchsHouse:
# 1005 "data/maps/LittlerootTown/scripts.pory"
	.string "PROF. BIRCH'S HOUSE$"
# 1006 "data/maps/LittlerootTown/scripts.pory"

# 1007 "data/maps/LittlerootTown/scripts.pory"
LittlerootTown_Text_BirchSomethingToShowYouAtLab:
# 1008 "data/maps/LittlerootTown/scripts.pory"
	.string "PROF. BIRCH: Well, well, {PLAYER}{KUN}!\n"
# 1009 "data/maps/LittlerootTown/scripts.pory"
	.string "That was good work out there!\p"
# 1010 "data/maps/LittlerootTown/scripts.pory"
	.string "I knew there was something special\n"
# 1011 "data/maps/LittlerootTown/scripts.pory"
	.string "about you when I first saw you,\l"
# 1012 "data/maps/LittlerootTown/scripts.pory"
	.string "but I never expected this.\p"
# 1013 "data/maps/LittlerootTown/scripts.pory"
	.string "Oh, yes. Do you still have the POKéDEX\n"
# 1014 "data/maps/LittlerootTown/scripts.pory"
	.string "I gave you?\p"
# 1015 "data/maps/LittlerootTown/scripts.pory"
	.string "I have something to show you.\n"
# 1016 "data/maps/LittlerootTown/scripts.pory"
	.string "Let's go to my LAB.$"

LittlerootTown_EventScript_NewSign::
# 1021 "data/maps/LittlerootTown/scripts.pory"
	lockall
# 1022 "data/maps/LittlerootTown/scripts.pory"
	msgbox LittlerootTown_EventScript_NewSign_Text_0
# 1023 "data/maps/LittlerootTown/scripts.pory"
	releaseall
	return


LittlerootTown_EventScript_Test_Battle::
# 1027 "data/maps/LittlerootTown/scripts.pory"
	trainerbattle_single TRAINER_TEST_LITTLEROOT, Test_Battle_Intro, Test_Battle_Outro
# 1028 "data/maps/LittlerootTown/scripts.pory"
	msgbox Test_Battle_Post, MSGBOX_AUTOCLOSE
# 1029 "data/maps/LittlerootTown/scripts.pory"
	waitmessage
	end


LittlerootTown_EventScript_Test_Battle_Roxanne::
# 1046 "data/maps/LittlerootTown/scripts.pory"
	trainerbattle_single TRAINER_TEST_ROXANNE, Test_Battle_Intro, Test_Battle_Outro
# 1047 "data/maps/LittlerootTown/scripts.pory"
	msgbox Test_Battle_Post, MSGBOX_AUTOCLOSE
# 1048 "data/maps/LittlerootTown/scripts.pory"
	waitmessage
	end


LittlerootTown_EventScript_GiveBerries::
# 1053 "data/maps/LittlerootTown/scripts.pory"
	lockall
# 1054 "data/maps/LittlerootTown/scripts.pory"
	msgbox LittlerootTown_EventScript_GiveBerries_Text_0, MSGBOX_AUTOCLOSE
# 1055 "data/maps/LittlerootTown/scripts.pory"
	giveitem ITEM_CHERI_BERRY, 500
# 1056 "data/maps/LittlerootTown/scripts.pory"
	giveitem ITEM_CHESTO_BERRY, 500
# 1057 "data/maps/LittlerootTown/scripts.pory"
	giveitem ITEM_PECHA_BERRY, 500
# 1058 "data/maps/LittlerootTown/scripts.pory"
	giveitem ITEM_RAWST_BERRY, 500
# 1059 "data/maps/LittlerootTown/scripts.pory"
	giveitem ITEM_ASPEAR_BERRY, 500
# 1060 "data/maps/LittlerootTown/scripts.pory"
	giveitem ITEM_LEPPA_BERRY, 500
# 1061 "data/maps/LittlerootTown/scripts.pory"
	giveitem ITEM_ORAN_BERRY, 500
# 1062 "data/maps/LittlerootTown/scripts.pory"
	giveitem ITEM_PERSIM_BERRY, 500
# 1063 "data/maps/LittlerootTown/scripts.pory"
	giveitem ITEM_LUM_BERRY, 500
# 1064 "data/maps/LittlerootTown/scripts.pory"
	releaseall
	end


LittlerootTown_EventScript_GiveAllPokemon::
# 1071 "data/maps/LittlerootTown/scripts.pory"
	lockall
# 1072 "data/maps/LittlerootTown/scripts.pory"
	msgbox LittlerootTown_EventScript_GiveAllPokemon_Text_0, MSGBOX_AUTOCLOSE
# 1073 "data/maps/LittlerootTown/scripts.pory"
	givemon SPECIES_BULBASAUR, 1, ITEM_POKE_BALL
# 1074 "data/maps/LittlerootTown/scripts.pory"
	givemon SPECIES_CHARMANDER, 1, ITEM_POKE_BALL
# 1075 "data/maps/LittlerootTown/scripts.pory"
	givemon SPECIES_SQUIRTLE, 1, ITEM_POKE_BALL
# 1076 "data/maps/LittlerootTown/scripts.pory"
	givemon SPECIES_CATERPIE, 1, ITEM_POKE_BALL
# 1077 "data/maps/LittlerootTown/scripts.pory"
	givemon SPECIES_WEEDLE, 1, ITEM_POKE_BALL
# 1078 "data/maps/LittlerootTown/scripts.pory"
	givemon SPECIES_PIDGEY, 1, ITEM_POKE_BALL
# 1079 "data/maps/LittlerootTown/scripts.pory"
	givemon SPECIES_RATTATA, 1, ITEM_POKE_BALL
# 1080 "data/maps/LittlerootTown/scripts.pory"
	givemon SPECIES_SPEAROW, 1, ITEM_POKE_BALL
# 1081 "data/maps/LittlerootTown/scripts.pory"
	givemon SPECIES_EKANS, 1, ITEM_POKE_BALL
# 1082 "data/maps/LittlerootTown/scripts.pory"
	givemon SPECIES_SANDSHREW, 1, ITEM_POKE_BALL
# 1083 "data/maps/LittlerootTown/scripts.pory"
	givemon SPECIES_NIDORAN_F, 1, ITEM_POKE_BALL
# 1084 "data/maps/LittlerootTown/scripts.pory"
	givemon SPECIES_NIDORAN_M, 1, ITEM_POKE_BALL
# 1085 "data/maps/LittlerootTown/scripts.pory"
	givemon SPECIES_CLEFAIRY, 1, ITEM_POKE_BALL
# 1086 "data/maps/LittlerootTown/scripts.pory"
	givemon SPECIES_VULPIX, 1, ITEM_POKE_BALL
# 1087 "data/maps/LittlerootTown/scripts.pory"
	givemon SPECIES_ZUBAT, 1, ITEM_POKE_BALL
# 1088 "data/maps/LittlerootTown/scripts.pory"
	givemon SPECIES_ODDISH, 1, ITEM_POKE_BALL
# 1089 "data/maps/LittlerootTown/scripts.pory"
	givemon SPECIES_PARAS, 1, ITEM_POKE_BALL
# 1090 "data/maps/LittlerootTown/scripts.pory"
	givemon SPECIES_VENONAT, 1, ITEM_POKE_BALL
# 1091 "data/maps/LittlerootTown/scripts.pory"
	givemon SPECIES_DIGLETT, 1, ITEM_POKE_BALL
# 1092 "data/maps/LittlerootTown/scripts.pory"
	givemon SPECIES_MEOWTH, 1, ITEM_POKE_BALL
# 1093 "data/maps/LittlerootTown/scripts.pory"
	givemon SPECIES_PSYDUCK, 1, ITEM_POKE_BALL
# 1094 "data/maps/LittlerootTown/scripts.pory"
	givemon SPECIES_MANKEY, 1, ITEM_POKE_BALL
# 1095 "data/maps/LittlerootTown/scripts.pory"
	givemon SPECIES_GROWLITHE, 1, ITEM_POKE_BALL
# 1096 "data/maps/LittlerootTown/scripts.pory"
	givemon SPECIES_POLIWAG, 1, ITEM_POKE_BALL
# 1097 "data/maps/LittlerootTown/scripts.pory"
	givemon SPECIES_ABRA, 1, ITEM_POKE_BALL
# 1098 "data/maps/LittlerootTown/scripts.pory"
	givemon SPECIES_MACHOP, 1, ITEM_POKE_BALL
# 1099 "data/maps/LittlerootTown/scripts.pory"
	givemon SPECIES_BELLSPROUT, 1, ITEM_POKE_BALL
# 1100 "data/maps/LittlerootTown/scripts.pory"
	givemon SPECIES_TENTACOOL, 1, ITEM_POKE_BALL
# 1101 "data/maps/LittlerootTown/scripts.pory"
	givemon SPECIES_GEODUDE, 1, ITEM_POKE_BALL
# 1102 "data/maps/LittlerootTown/scripts.pory"
	givemon SPECIES_PONYTA, 1, ITEM_POKE_BALL
# 1103 "data/maps/LittlerootTown/scripts.pory"
	givemon SPECIES_SLOWPOKE, 1, ITEM_POKE_BALL
# 1104 "data/maps/LittlerootTown/scripts.pory"
	givemon SPECIES_MAGNEMITE, 1, ITEM_POKE_BALL
# 1105 "data/maps/LittlerootTown/scripts.pory"
	givemon SPECIES_FARFETCHD, 1, ITEM_POKE_BALL
# 1106 "data/maps/LittlerootTown/scripts.pory"
	givemon SPECIES_DODUO, 1, ITEM_POKE_BALL
# 1107 "data/maps/LittlerootTown/scripts.pory"
	givemon SPECIES_SEEL, 1, ITEM_POKE_BALL
# 1108 "data/maps/LittlerootTown/scripts.pory"
	givemon SPECIES_GRIMER, 1, ITEM_POKE_BALL
# 1109 "data/maps/LittlerootTown/scripts.pory"
	givemon SPECIES_SHELLDER, 1, ITEM_POKE_BALL
# 1110 "data/maps/LittlerootTown/scripts.pory"
	givemon SPECIES_GASTLY, 1, ITEM_POKE_BALL
# 1111 "data/maps/LittlerootTown/scripts.pory"
	givemon SPECIES_ONIX, 1, ITEM_POKE_BALL
# 1112 "data/maps/LittlerootTown/scripts.pory"
	givemon SPECIES_DROWZEE, 1, ITEM_POKE_BALL
# 1113 "data/maps/LittlerootTown/scripts.pory"
	givemon SPECIES_KRABBY, 1, ITEM_POKE_BALL
# 1114 "data/maps/LittlerootTown/scripts.pory"
	givemon SPECIES_VOLTORB, 1, ITEM_POKE_BALL
# 1115 "data/maps/LittlerootTown/scripts.pory"
	givemon SPECIES_EXEGGCUTE, 1, ITEM_POKE_BALL
# 1116 "data/maps/LittlerootTown/scripts.pory"
	givemon SPECIES_CUBONE, 1, ITEM_POKE_BALL
# 1117 "data/maps/LittlerootTown/scripts.pory"
	givemon SPECIES_HITMONLEE, 1, ITEM_POKE_BALL
# 1118 "data/maps/LittlerootTown/scripts.pory"
	givemon SPECIES_HITMONCHAN, 1, ITEM_POKE_BALL
# 1119 "data/maps/LittlerootTown/scripts.pory"
	givemon SPECIES_LICKITUNG, 1, ITEM_POKE_BALL
# 1120 "data/maps/LittlerootTown/scripts.pory"
	givemon SPECIES_KOFFING, 1, ITEM_POKE_BALL
# 1121 "data/maps/LittlerootTown/scripts.pory"
	givemon SPECIES_RHYHORN, 1, ITEM_POKE_BALL
# 1122 "data/maps/LittlerootTown/scripts.pory"
	givemon SPECIES_TANGELA, 1, ITEM_POKE_BALL
# 1123 "data/maps/LittlerootTown/scripts.pory"
	givemon SPECIES_KANGASKHAN, 1, ITEM_POKE_BALL
# 1124 "data/maps/LittlerootTown/scripts.pory"
	givemon SPECIES_HORSEA, 1, ITEM_POKE_BALL
# 1125 "data/maps/LittlerootTown/scripts.pory"
	givemon SPECIES_GOLDEEN, 1, ITEM_POKE_BALL
# 1126 "data/maps/LittlerootTown/scripts.pory"
	givemon SPECIES_STARYU, 1, ITEM_POKE_BALL
# 1127 "data/maps/LittlerootTown/scripts.pory"
	givemon SPECIES_SCYTHER, 1, ITEM_POKE_BALL
# 1128 "data/maps/LittlerootTown/scripts.pory"
	givemon SPECIES_PINSIR, 1, ITEM_POKE_BALL
# 1129 "data/maps/LittlerootTown/scripts.pory"
	givemon SPECIES_TAUROS, 1, ITEM_POKE_BALL
# 1130 "data/maps/LittlerootTown/scripts.pory"
	givemon SPECIES_MAGIKARP, 1, ITEM_POKE_BALL
# 1131 "data/maps/LittlerootTown/scripts.pory"
	givemon SPECIES_LAPRAS, 1, ITEM_POKE_BALL
# 1132 "data/maps/LittlerootTown/scripts.pory"
	givemon SPECIES_DITTO, 1, ITEM_POKE_BALL
# 1133 "data/maps/LittlerootTown/scripts.pory"
	givemon SPECIES_EEVEE, 1, ITEM_POKE_BALL
# 1134 "data/maps/LittlerootTown/scripts.pory"
	givemon SPECIES_VAPOREON, 1, ITEM_POKE_BALL
# 1135 "data/maps/LittlerootTown/scripts.pory"
	givemon SPECIES_JOLTEON, 1, ITEM_POKE_BALL
# 1136 "data/maps/LittlerootTown/scripts.pory"
	givemon SPECIES_FLAREON, 1, ITEM_POKE_BALL
# 1137 "data/maps/LittlerootTown/scripts.pory"
	givemon SPECIES_PORYGON, 1, ITEM_POKE_BALL
# 1138 "data/maps/LittlerootTown/scripts.pory"
	givemon SPECIES_OMANYTE, 1, ITEM_POKE_BALL
# 1139 "data/maps/LittlerootTown/scripts.pory"
	givemon SPECIES_KABUTO, 1, ITEM_POKE_BALL
# 1140 "data/maps/LittlerootTown/scripts.pory"
	givemon SPECIES_AERODACTYL, 1, ITEM_POKE_BALL
# 1141 "data/maps/LittlerootTown/scripts.pory"
	givemon SPECIES_DRATINI, 1, ITEM_POKE_BALL
# 1142 "data/maps/LittlerootTown/scripts.pory"
	givemon SPECIES_CHIKORITA, 1, ITEM_POKE_BALL
# 1143 "data/maps/LittlerootTown/scripts.pory"
	givemon SPECIES_CYNDAQUIL, 1, ITEM_POKE_BALL
# 1144 "data/maps/LittlerootTown/scripts.pory"
	givemon SPECIES_TOTODILE, 1, ITEM_POKE_BALL
# 1145 "data/maps/LittlerootTown/scripts.pory"
	givemon SPECIES_SENTRET, 1, ITEM_POKE_BALL
# 1146 "data/maps/LittlerootTown/scripts.pory"
	givemon SPECIES_HOOTHOOT, 1, ITEM_POKE_BALL
# 1147 "data/maps/LittlerootTown/scripts.pory"
	givemon SPECIES_LEDYBA, 1, ITEM_POKE_BALL
# 1148 "data/maps/LittlerootTown/scripts.pory"
	givemon SPECIES_SPINARAK, 1, ITEM_POKE_BALL
# 1149 "data/maps/LittlerootTown/scripts.pory"
	givemon SPECIES_CHINCHOU, 1, ITEM_POKE_BALL
# 1150 "data/maps/LittlerootTown/scripts.pory"
	givemon SPECIES_BELLOSSOM, 1, ITEM_POKE_BALL
# 1151 "data/maps/LittlerootTown/scripts.pory"
	givemon SPECIES_PICHU, 1, ITEM_POKE_BALL
# 1152 "data/maps/LittlerootTown/scripts.pory"
	givemon SPECIES_CLEFFA, 1, ITEM_POKE_BALL
# 1153 "data/maps/LittlerootTown/scripts.pory"
	givemon SPECIES_IGGLYBUFF, 1, ITEM_POKE_BALL
# 1154 "data/maps/LittlerootTown/scripts.pory"
	givemon SPECIES_TOGEPI, 1, ITEM_POKE_BALL
# 1155 "data/maps/LittlerootTown/scripts.pory"
	givemon SPECIES_NATU, 1, ITEM_POKE_BALL
# 1156 "data/maps/LittlerootTown/scripts.pory"
	givemon SPECIES_MAREEP, 1, ITEM_POKE_BALL
# 1157 "data/maps/LittlerootTown/scripts.pory"
	givemon SPECIES_HOPPIP, 1, ITEM_POKE_BALL
# 1158 "data/maps/LittlerootTown/scripts.pory"
	givemon SPECIES_AIPOM, 1, ITEM_POKE_BALL
# 1159 "data/maps/LittlerootTown/scripts.pory"
	givemon SPECIES_SUNKERN, 1, ITEM_POKE_BALL
# 1160 "data/maps/LittlerootTown/scripts.pory"
	givemon SPECIES_YANMA, 1, ITEM_POKE_BALL
# 1161 "data/maps/LittlerootTown/scripts.pory"
	givemon SPECIES_WOOPER, 1, ITEM_POKE_BALL
# 1162 "data/maps/LittlerootTown/scripts.pory"
	givemon SPECIES_ESPEON, 1, ITEM_POKE_BALL
# 1163 "data/maps/LittlerootTown/scripts.pory"
	givemon SPECIES_UMBREON, 1, ITEM_POKE_BALL
# 1164 "data/maps/LittlerootTown/scripts.pory"
	givemon SPECIES_MURKROW, 1, ITEM_POKE_BALL
# 1165 "data/maps/LittlerootTown/scripts.pory"
	givemon SPECIES_MISDREAVUS, 1, ITEM_POKE_BALL
# 1166 "data/maps/LittlerootTown/scripts.pory"
	givemon SPECIES_UNOWN, 1, ITEM_POKE_BALL
# 1167 "data/maps/LittlerootTown/scripts.pory"
	givemon SPECIES_GIRAFARIG, 1, ITEM_POKE_BALL
# 1168 "data/maps/LittlerootTown/scripts.pory"
	givemon SPECIES_PINECO, 1, ITEM_POKE_BALL
# 1169 "data/maps/LittlerootTown/scripts.pory"
	givemon SPECIES_DUNSPARCE, 1, ITEM_POKE_BALL
# 1170 "data/maps/LittlerootTown/scripts.pory"
	givemon SPECIES_GLIGAR, 1, ITEM_POKE_BALL
# 1171 "data/maps/LittlerootTown/scripts.pory"
	givemon SPECIES_SNUBBULL, 1, ITEM_POKE_BALL
# 1172 "data/maps/LittlerootTown/scripts.pory"
	givemon SPECIES_QWILFISH, 1, ITEM_POKE_BALL
# 1173 "data/maps/LittlerootTown/scripts.pory"
	givemon SPECIES_SHUCKLE, 1, ITEM_POKE_BALL
# 1174 "data/maps/LittlerootTown/scripts.pory"
	givemon SPECIES_HERACROSS, 1, ITEM_POKE_BALL
# 1175 "data/maps/LittlerootTown/scripts.pory"
	givemon SPECIES_SNEASEL, 1, ITEM_POKE_BALL
# 1176 "data/maps/LittlerootTown/scripts.pory"
	givemon SPECIES_TEDDIURSA, 1, ITEM_POKE_BALL
# 1177 "data/maps/LittlerootTown/scripts.pory"
	givemon SPECIES_SLUGMA, 1, ITEM_POKE_BALL
# 1178 "data/maps/LittlerootTown/scripts.pory"
	givemon SPECIES_SWINUB, 1, ITEM_POKE_BALL
# 1179 "data/maps/LittlerootTown/scripts.pory"
	givemon SPECIES_CORSOLA, 1, ITEM_POKE_BALL
# 1180 "data/maps/LittlerootTown/scripts.pory"
	givemon SPECIES_REMORAID, 1, ITEM_POKE_BALL
# 1181 "data/maps/LittlerootTown/scripts.pory"
	givemon SPECIES_DELIBIRD, 1, ITEM_POKE_BALL
# 1182 "data/maps/LittlerootTown/scripts.pory"
	givemon SPECIES_SKARMORY, 1, ITEM_POKE_BALL
# 1183 "data/maps/LittlerootTown/scripts.pory"
	givemon SPECIES_HOUNDOUR, 1, ITEM_POKE_BALL
# 1184 "data/maps/LittlerootTown/scripts.pory"
	givemon SPECIES_PHANPY, 1, ITEM_POKE_BALL
# 1185 "data/maps/LittlerootTown/scripts.pory"
	givemon SPECIES_STANTLER, 1, ITEM_POKE_BALL
# 1186 "data/maps/LittlerootTown/scripts.pory"
	givemon SPECIES_SMEARGLE, 1, ITEM_POKE_BALL
# 1187 "data/maps/LittlerootTown/scripts.pory"
	givemon SPECIES_TYROGUE, 1, ITEM_POKE_BALL
# 1188 "data/maps/LittlerootTown/scripts.pory"
	givemon SPECIES_HITMONTOP, 1, ITEM_POKE_BALL
# 1189 "data/maps/LittlerootTown/scripts.pory"
	givemon SPECIES_SMOOCHUM, 1, ITEM_POKE_BALL
# 1190 "data/maps/LittlerootTown/scripts.pory"
	givemon SPECIES_ELEKID, 1, ITEM_POKE_BALL
# 1191 "data/maps/LittlerootTown/scripts.pory"
	givemon SPECIES_MAGBY, 1, ITEM_POKE_BALL
# 1192 "data/maps/LittlerootTown/scripts.pory"
	givemon SPECIES_MILTANK, 1, ITEM_POKE_BALL
# 1193 "data/maps/LittlerootTown/scripts.pory"
	givemon SPECIES_LARVITAR, 1, ITEM_POKE_BALL
# 1194 "data/maps/LittlerootTown/scripts.pory"
	givemon SPECIES_TREECKO, 1, ITEM_POKE_BALL
# 1195 "data/maps/LittlerootTown/scripts.pory"
	givemon SPECIES_TORCHIC, 1, ITEM_POKE_BALL
# 1196 "data/maps/LittlerootTown/scripts.pory"
	givemon SPECIES_MUDKIP, 1, ITEM_POKE_BALL
# 1197 "data/maps/LittlerootTown/scripts.pory"
	givemon SPECIES_POOCHYENA, 1, ITEM_POKE_BALL
# 1198 "data/maps/LittlerootTown/scripts.pory"
	givemon SPECIES_ZIGZAGOON, 1, ITEM_POKE_BALL
# 1199 "data/maps/LittlerootTown/scripts.pory"
	givemon SPECIES_WURMPLE, 1, ITEM_POKE_BALL
# 1200 "data/maps/LittlerootTown/scripts.pory"
	givemon SPECIES_SILCOON, 1, ITEM_POKE_BALL
# 1201 "data/maps/LittlerootTown/scripts.pory"
	givemon SPECIES_CASCOON, 1, ITEM_POKE_BALL
# 1202 "data/maps/LittlerootTown/scripts.pory"
	givemon SPECIES_LOTAD, 1, ITEM_POKE_BALL
# 1203 "data/maps/LittlerootTown/scripts.pory"
	givemon SPECIES_SEEDOT, 1, ITEM_POKE_BALL
# 1204 "data/maps/LittlerootTown/scripts.pory"
	givemon SPECIES_TAILLOW, 1, ITEM_POKE_BALL
# 1205 "data/maps/LittlerootTown/scripts.pory"
	givemon SPECIES_WINGULL, 1, ITEM_POKE_BALL
# 1206 "data/maps/LittlerootTown/scripts.pory"
	givemon SPECIES_RALTS, 1, ITEM_POKE_BALL
# 1207 "data/maps/LittlerootTown/scripts.pory"
	givemon SPECIES_SURSKIT, 1, ITEM_POKE_BALL
# 1208 "data/maps/LittlerootTown/scripts.pory"
	givemon SPECIES_SHROOMISH, 1, ITEM_POKE_BALL
# 1209 "data/maps/LittlerootTown/scripts.pory"
	givemon SPECIES_SLAKOTH, 1, ITEM_POKE_BALL
# 1210 "data/maps/LittlerootTown/scripts.pory"
	givemon SPECIES_NINCADA, 1, ITEM_POKE_BALL
# 1211 "data/maps/LittlerootTown/scripts.pory"
	givemon SPECIES_WHISMUR, 1, ITEM_POKE_BALL
# 1212 "data/maps/LittlerootTown/scripts.pory"
	givemon SPECIES_MAKUHITA, 1, ITEM_POKE_BALL
# 1213 "data/maps/LittlerootTown/scripts.pory"
	givemon SPECIES_AZURILL, 1, ITEM_POKE_BALL
# 1214 "data/maps/LittlerootTown/scripts.pory"
	givemon SPECIES_NOSEPASS, 1, ITEM_POKE_BALL
# 1215 "data/maps/LittlerootTown/scripts.pory"
	givemon SPECIES_SKITTY, 1, ITEM_POKE_BALL
# 1216 "data/maps/LittlerootTown/scripts.pory"
	givemon SPECIES_SABLEYE, 1, ITEM_POKE_BALL
# 1217 "data/maps/LittlerootTown/scripts.pory"
	givemon SPECIES_MAWILE, 1, ITEM_POKE_BALL
# 1218 "data/maps/LittlerootTown/scripts.pory"
	givemon SPECIES_ARON, 1, ITEM_POKE_BALL
# 1219 "data/maps/LittlerootTown/scripts.pory"
	givemon SPECIES_MEDITITE, 1, ITEM_POKE_BALL
# 1220 "data/maps/LittlerootTown/scripts.pory"
	givemon SPECIES_ELECTRIKE, 1, ITEM_POKE_BALL
# 1221 "data/maps/LittlerootTown/scripts.pory"
	givemon SPECIES_PLUSLE, 1, ITEM_POKE_BALL
# 1222 "data/maps/LittlerootTown/scripts.pory"
	givemon SPECIES_MINUN, 1, ITEM_POKE_BALL
# 1223 "data/maps/LittlerootTown/scripts.pory"
	givemon SPECIES_VOLBEAT, 1, ITEM_POKE_BALL
# 1224 "data/maps/LittlerootTown/scripts.pory"
	givemon SPECIES_ILLUMISE, 1, ITEM_POKE_BALL
# 1225 "data/maps/LittlerootTown/scripts.pory"
	givemon SPECIES_GULPIN, 1, ITEM_POKE_BALL
# 1226 "data/maps/LittlerootTown/scripts.pory"
	givemon SPECIES_CARVANHA, 1, ITEM_POKE_BALL
# 1227 "data/maps/LittlerootTown/scripts.pory"
	givemon SPECIES_WAILMER, 1, ITEM_POKE_BALL
# 1228 "data/maps/LittlerootTown/scripts.pory"
	givemon SPECIES_NUMEL, 1, ITEM_POKE_BALL
# 1229 "data/maps/LittlerootTown/scripts.pory"
	givemon SPECIES_TORKOAL, 1, ITEM_POKE_BALL
# 1230 "data/maps/LittlerootTown/scripts.pory"
	givemon SPECIES_SPOINK, 1, ITEM_POKE_BALL
# 1231 "data/maps/LittlerootTown/scripts.pory"
	givemon SPECIES_SPINDA, 1, ITEM_POKE_BALL
# 1232 "data/maps/LittlerootTown/scripts.pory"
	givemon SPECIES_TRAPINCH, 1, ITEM_POKE_BALL
# 1233 "data/maps/LittlerootTown/scripts.pory"
	givemon SPECIES_CACNEA, 1, ITEM_POKE_BALL
# 1234 "data/maps/LittlerootTown/scripts.pory"
	givemon SPECIES_SWABLU, 1, ITEM_POKE_BALL
# 1235 "data/maps/LittlerootTown/scripts.pory"
	givemon SPECIES_ZANGOOSE, 1, ITEM_POKE_BALL
# 1236 "data/maps/LittlerootTown/scripts.pory"
	givemon SPECIES_SEVIPER, 1, ITEM_POKE_BALL
# 1237 "data/maps/LittlerootTown/scripts.pory"
	givemon SPECIES_LUNATONE, 1, ITEM_POKE_BALL
# 1238 "data/maps/LittlerootTown/scripts.pory"
	givemon SPECIES_SOLROCK, 1, ITEM_POKE_BALL
# 1239 "data/maps/LittlerootTown/scripts.pory"
	givemon SPECIES_BARBOACH, 1, ITEM_POKE_BALL
# 1240 "data/maps/LittlerootTown/scripts.pory"
	givemon SPECIES_CORPHISH, 1, ITEM_POKE_BALL
# 1241 "data/maps/LittlerootTown/scripts.pory"
	givemon SPECIES_BALTOY, 1, ITEM_POKE_BALL
# 1242 "data/maps/LittlerootTown/scripts.pory"
	givemon SPECIES_LILEEP, 1, ITEM_POKE_BALL
# 1243 "data/maps/LittlerootTown/scripts.pory"
	givemon SPECIES_ANORITH, 1, ITEM_POKE_BALL
# 1244 "data/maps/LittlerootTown/scripts.pory"
	givemon SPECIES_FEEBAS, 1, ITEM_POKE_BALL
# 1245 "data/maps/LittlerootTown/scripts.pory"
	givemon SPECIES_CASTFORM, 1, ITEM_POKE_BALL
# 1246 "data/maps/LittlerootTown/scripts.pory"
	givemon SPECIES_KECLEON, 1, ITEM_POKE_BALL
# 1247 "data/maps/LittlerootTown/scripts.pory"
	givemon SPECIES_SHUPPET, 1, ITEM_POKE_BALL
# 1248 "data/maps/LittlerootTown/scripts.pory"
	givemon SPECIES_DUSKULL, 1, ITEM_POKE_BALL
# 1249 "data/maps/LittlerootTown/scripts.pory"
	givemon SPECIES_TROPIUS, 1, ITEM_POKE_BALL
# 1250 "data/maps/LittlerootTown/scripts.pory"
	givemon SPECIES_ABSOL, 1, ITEM_POKE_BALL
# 1251 "data/maps/LittlerootTown/scripts.pory"
	givemon SPECIES_WYNAUT, 1, ITEM_POKE_BALL
# 1252 "data/maps/LittlerootTown/scripts.pory"
	givemon SPECIES_SNORUNT, 1, ITEM_POKE_BALL
# 1253 "data/maps/LittlerootTown/scripts.pory"
	givemon SPECIES_GLALIE, 1, ITEM_POKE_BALL
# 1254 "data/maps/LittlerootTown/scripts.pory"
	givemon SPECIES_SPHEAL, 1, ITEM_POKE_BALL
# 1255 "data/maps/LittlerootTown/scripts.pory"
	givemon SPECIES_CLAMPERL, 1, ITEM_POKE_BALL
# 1256 "data/maps/LittlerootTown/scripts.pory"
	givemon SPECIES_HUNTAIL, 1, ITEM_POKE_BALL
# 1257 "data/maps/LittlerootTown/scripts.pory"
	givemon SPECIES_GOREBYSS, 1, ITEM_POKE_BALL
# 1258 "data/maps/LittlerootTown/scripts.pory"
	givemon SPECIES_RELICANTH, 1, ITEM_POKE_BALL
# 1259 "data/maps/LittlerootTown/scripts.pory"
	givemon SPECIES_LUVDISC, 1, ITEM_POKE_BALL
# 1260 "data/maps/LittlerootTown/scripts.pory"
	givemon SPECIES_BAGON, 1, ITEM_POKE_BALL
# 1261 "data/maps/LittlerootTown/scripts.pory"
	givemon SPECIES_BELDUM, 1, ITEM_POKE_BALL
# 1262 "data/maps/LittlerootTown/scripts.pory"
	givemon SPECIES_TURTWIG, 1, ITEM_POKE_BALL
# 1263 "data/maps/LittlerootTown/scripts.pory"
	givemon SPECIES_CHIMCHAR, 1, ITEM_POKE_BALL
# 1264 "data/maps/LittlerootTown/scripts.pory"
	givemon SPECIES_PIPLUP, 1, ITEM_POKE_BALL
# 1265 "data/maps/LittlerootTown/scripts.pory"
	givemon SPECIES_STARLY, 1, ITEM_POKE_BALL
# 1266 "data/maps/LittlerootTown/scripts.pory"
	givemon SPECIES_BIDOOF, 1, ITEM_POKE_BALL
# 1267 "data/maps/LittlerootTown/scripts.pory"
	givemon SPECIES_KRICKETOT, 1, ITEM_POKE_BALL
# 1268 "data/maps/LittlerootTown/scripts.pory"
	givemon SPECIES_SHINX, 1, ITEM_POKE_BALL
# 1269 "data/maps/LittlerootTown/scripts.pory"
	givemon SPECIES_BUDEW, 1, ITEM_POKE_BALL
# 1270 "data/maps/LittlerootTown/scripts.pory"
	givemon SPECIES_CRANIDOS, 1, ITEM_POKE_BALL
# 1271 "data/maps/LittlerootTown/scripts.pory"
	givemon SPECIES_SHIELDON, 1, ITEM_POKE_BALL
# 1272 "data/maps/LittlerootTown/scripts.pory"
	givemon SPECIES_BURMY_PLANT, 1, ITEM_POKE_BALL
# 1273 "data/maps/LittlerootTown/scripts.pory"
	givemon SPECIES_BURMY_SANDY, 1, ITEM_POKE_BALL
# 1274 "data/maps/LittlerootTown/scripts.pory"
	givemon SPECIES_BURMY_TRASH, 1, ITEM_POKE_BALL
# 1275 "data/maps/LittlerootTown/scripts.pory"
	givemon SPECIES_MOTHIM, 1, ITEM_POKE_BALL
# 1276 "data/maps/LittlerootTown/scripts.pory"
	givemon SPECIES_COMBEE, 1, ITEM_POKE_BALL
# 1277 "data/maps/LittlerootTown/scripts.pory"
	givemon SPECIES_PACHIRISU, 1, ITEM_POKE_BALL
# 1278 "data/maps/LittlerootTown/scripts.pory"
	givemon SPECIES_BUIZEL, 1, ITEM_POKE_BALL
# 1279 "data/maps/LittlerootTown/scripts.pory"
	givemon SPECIES_CHERUBI, 1, ITEM_POKE_BALL
# 1280 "data/maps/LittlerootTown/scripts.pory"
	givemon SPECIES_SHELLOS_WEST, 1, ITEM_POKE_BALL
# 1281 "data/maps/LittlerootTown/scripts.pory"
	givemon SPECIES_DRIFLOON, 1, ITEM_POKE_BALL
# 1282 "data/maps/LittlerootTown/scripts.pory"
	givemon SPECIES_BUNEARY, 1, ITEM_POKE_BALL
# 1283 "data/maps/LittlerootTown/scripts.pory"
	givemon SPECIES_GLAMEOW, 1, ITEM_POKE_BALL
# 1284 "data/maps/LittlerootTown/scripts.pory"
	givemon SPECIES_CHINGLING, 1, ITEM_POKE_BALL
# 1285 "data/maps/LittlerootTown/scripts.pory"
	givemon SPECIES_STUNKY, 1, ITEM_POKE_BALL
# 1286 "data/maps/LittlerootTown/scripts.pory"
	givemon SPECIES_BRONZOR, 1, ITEM_POKE_BALL
# 1287 "data/maps/LittlerootTown/scripts.pory"
	givemon SPECIES_BONSLY, 1, ITEM_POKE_BALL
# 1288 "data/maps/LittlerootTown/scripts.pory"
	givemon SPECIES_MIME_JR, 1, ITEM_POKE_BALL
# 1289 "data/maps/LittlerootTown/scripts.pory"
	givemon SPECIES_HAPPINY, 1, ITEM_POKE_BALL
# 1290 "data/maps/LittlerootTown/scripts.pory"
	givemon SPECIES_CHATOT, 1, ITEM_POKE_BALL
# 1291 "data/maps/LittlerootTown/scripts.pory"
	givemon SPECIES_SPIRITOMB, 1, ITEM_POKE_BALL
# 1292 "data/maps/LittlerootTown/scripts.pory"
	givemon SPECIES_GIBLE, 1, ITEM_POKE_BALL
# 1293 "data/maps/LittlerootTown/scripts.pory"
	givemon SPECIES_MUNCHLAX, 1, ITEM_POKE_BALL
# 1294 "data/maps/LittlerootTown/scripts.pory"
	givemon SPECIES_RIOLU, 1, ITEM_POKE_BALL
# 1295 "data/maps/LittlerootTown/scripts.pory"
	givemon SPECIES_HIPPOPOTAS, 1, ITEM_POKE_BALL
# 1296 "data/maps/LittlerootTown/scripts.pory"
	givemon SPECIES_SKORUPI, 1, ITEM_POKE_BALL
# 1297 "data/maps/LittlerootTown/scripts.pory"
	givemon SPECIES_CROAGUNK, 1, ITEM_POKE_BALL
# 1298 "data/maps/LittlerootTown/scripts.pory"
	givemon SPECIES_CARNIVINE, 1, ITEM_POKE_BALL
# 1299 "data/maps/LittlerootTown/scripts.pory"
	givemon SPECIES_FINNEON, 1, ITEM_POKE_BALL
# 1300 "data/maps/LittlerootTown/scripts.pory"
	givemon SPECIES_MANTYKE, 1, ITEM_POKE_BALL
# 1301 "data/maps/LittlerootTown/scripts.pory"
	givemon SPECIES_SNOVER, 1, ITEM_POKE_BALL
# 1302 "data/maps/LittlerootTown/scripts.pory"
	givemon SPECIES_LEAFEON, 1, ITEM_POKE_BALL
# 1303 "data/maps/LittlerootTown/scripts.pory"
	givemon SPECIES_GLACEON, 1, ITEM_POKE_BALL
# 1304 "data/maps/LittlerootTown/scripts.pory"
	givemon SPECIES_GALLADE, 1, ITEM_POKE_BALL
# 1305 "data/maps/LittlerootTown/scripts.pory"
	givemon SPECIES_FROSLASS, 1, ITEM_POKE_BALL
# 1306 "data/maps/LittlerootTown/scripts.pory"
	givemon SPECIES_ROTOM, 1, ITEM_POKE_BALL
# 1307 "data/maps/LittlerootTown/scripts.pory"
	givemon SPECIES_SNIVY, 1, ITEM_POKE_BALL
# 1308 "data/maps/LittlerootTown/scripts.pory"
	givemon SPECIES_TEPIG, 1, ITEM_POKE_BALL
# 1309 "data/maps/LittlerootTown/scripts.pory"
	givemon SPECIES_OSHAWOTT, 1, ITEM_POKE_BALL
# 1310 "data/maps/LittlerootTown/scripts.pory"
	givemon SPECIES_PATRAT, 1, ITEM_POKE_BALL
# 1311 "data/maps/LittlerootTown/scripts.pory"
	givemon SPECIES_LILLIPUP, 1, ITEM_POKE_BALL
# 1312 "data/maps/LittlerootTown/scripts.pory"
	givemon SPECIES_PURRLOIN, 1, ITEM_POKE_BALL
# 1313 "data/maps/LittlerootTown/scripts.pory"
	givemon SPECIES_PANSAGE, 1, ITEM_POKE_BALL
# 1314 "data/maps/LittlerootTown/scripts.pory"
	givemon SPECIES_PANSEAR, 1, ITEM_POKE_BALL
# 1315 "data/maps/LittlerootTown/scripts.pory"
	givemon SPECIES_PANPOUR, 1, ITEM_POKE_BALL
# 1316 "data/maps/LittlerootTown/scripts.pory"
	givemon SPECIES_MUNNA, 1, ITEM_POKE_BALL
# 1317 "data/maps/LittlerootTown/scripts.pory"
	givemon SPECIES_PIDOVE, 1, ITEM_POKE_BALL
# 1318 "data/maps/LittlerootTown/scripts.pory"
	givemon SPECIES_BLITZLE, 1, ITEM_POKE_BALL
# 1319 "data/maps/LittlerootTown/scripts.pory"
	givemon SPECIES_ROGGENROLA, 1, ITEM_POKE_BALL
# 1320 "data/maps/LittlerootTown/scripts.pory"
	givemon SPECIES_WOOBAT, 1, ITEM_POKE_BALL
# 1321 "data/maps/LittlerootTown/scripts.pory"
	givemon SPECIES_DRILBUR, 1, ITEM_POKE_BALL
# 1322 "data/maps/LittlerootTown/scripts.pory"
	givemon SPECIES_AUDINO, 1, ITEM_POKE_BALL
# 1323 "data/maps/LittlerootTown/scripts.pory"
	givemon SPECIES_TIMBURR, 1, ITEM_POKE_BALL
# 1324 "data/maps/LittlerootTown/scripts.pory"
	givemon SPECIES_TYMPOLE, 1, ITEM_POKE_BALL
# 1325 "data/maps/LittlerootTown/scripts.pory"
	givemon SPECIES_THROH, 1, ITEM_POKE_BALL
# 1326 "data/maps/LittlerootTown/scripts.pory"
	givemon SPECIES_SAWK, 1, ITEM_POKE_BALL
# 1327 "data/maps/LittlerootTown/scripts.pory"
	givemon SPECIES_SEWADDLE, 1, ITEM_POKE_BALL
# 1328 "data/maps/LittlerootTown/scripts.pory"
	givemon SPECIES_VENIPEDE, 1, ITEM_POKE_BALL
# 1329 "data/maps/LittlerootTown/scripts.pory"
	givemon SPECIES_COTTONEE, 1, ITEM_POKE_BALL
# 1330 "data/maps/LittlerootTown/scripts.pory"
	givemon SPECIES_PETILIL, 1, ITEM_POKE_BALL
# 1331 "data/maps/LittlerootTown/scripts.pory"
	givemon SPECIES_BASCULIN, 1, ITEM_POKE_BALL
# 1332 "data/maps/LittlerootTown/scripts.pory"
	givemon SPECIES_BASCULIN_RED_STRIPED, 1, ITEM_POKE_BALL
# 1333 "data/maps/LittlerootTown/scripts.pory"
	givemon SPECIES_SANDILE, 1, ITEM_POKE_BALL
# 1334 "data/maps/LittlerootTown/scripts.pory"
	givemon SPECIES_DARUMAKA, 1, ITEM_POKE_BALL
# 1335 "data/maps/LittlerootTown/scripts.pory"
	givemon SPECIES_MARACTUS, 1, ITEM_POKE_BALL
# 1336 "data/maps/LittlerootTown/scripts.pory"
	givemon SPECIES_DWEBBLE, 1, ITEM_POKE_BALL
# 1337 "data/maps/LittlerootTown/scripts.pory"
	givemon SPECIES_SCRAGGY, 1, ITEM_POKE_BALL
# 1338 "data/maps/LittlerootTown/scripts.pory"
	givemon SPECIES_SIGILYPH, 1, ITEM_POKE_BALL
# 1339 "data/maps/LittlerootTown/scripts.pory"
	givemon SPECIES_YAMASK, 1, ITEM_POKE_BALL
# 1340 "data/maps/LittlerootTown/scripts.pory"
	givemon SPECIES_TIRTOUGA, 1, ITEM_POKE_BALL
# 1341 "data/maps/LittlerootTown/scripts.pory"
	givemon SPECIES_ARCHEN, 1, ITEM_POKE_BALL
# 1342 "data/maps/LittlerootTown/scripts.pory"
	givemon SPECIES_TRUBBISH, 1, ITEM_POKE_BALL
# 1343 "data/maps/LittlerootTown/scripts.pory"
	givemon SPECIES_ZORUA, 1, ITEM_POKE_BALL
# 1344 "data/maps/LittlerootTown/scripts.pory"
	givemon SPECIES_MINCCINO, 1, ITEM_POKE_BALL
# 1345 "data/maps/LittlerootTown/scripts.pory"
	givemon SPECIES_GOTHITA, 1, ITEM_POKE_BALL
# 1346 "data/maps/LittlerootTown/scripts.pory"
	givemon SPECIES_SOLOSIS, 1, ITEM_POKE_BALL
# 1347 "data/maps/LittlerootTown/scripts.pory"
	givemon SPECIES_DUCKLETT, 1, ITEM_POKE_BALL
# 1348 "data/maps/LittlerootTown/scripts.pory"
	givemon SPECIES_VANILLITE, 1, ITEM_POKE_BALL
# 1349 "data/maps/LittlerootTown/scripts.pory"
	givemon SPECIES_DEERLING, 1, ITEM_POKE_BALL
# 1350 "data/maps/LittlerootTown/scripts.pory"
	givemon SPECIES_EMOLGA, 1, ITEM_POKE_BALL
# 1351 "data/maps/LittlerootTown/scripts.pory"
	givemon SPECIES_KARRABLAST, 1, ITEM_POKE_BALL
# 1352 "data/maps/LittlerootTown/scripts.pory"
	givemon SPECIES_FOONGUS, 1, ITEM_POKE_BALL
# 1353 "data/maps/LittlerootTown/scripts.pory"
	givemon SPECIES_FRILLISH, 1, ITEM_POKE_BALL
# 1354 "data/maps/LittlerootTown/scripts.pory"
	givemon SPECIES_ALOMOMOLA, 1, ITEM_POKE_BALL
# 1355 "data/maps/LittlerootTown/scripts.pory"
	givemon SPECIES_JOLTIK, 1, ITEM_POKE_BALL
# 1356 "data/maps/LittlerootTown/scripts.pory"
	givemon SPECIES_FERROSEED, 1, ITEM_POKE_BALL
# 1357 "data/maps/LittlerootTown/scripts.pory"
	givemon SPECIES_KLINK, 1, ITEM_POKE_BALL
# 1358 "data/maps/LittlerootTown/scripts.pory"
	givemon SPECIES_TYNAMO, 1, ITEM_POKE_BALL
# 1359 "data/maps/LittlerootTown/scripts.pory"
	givemon SPECIES_ELGYEM, 1, ITEM_POKE_BALL
# 1360 "data/maps/LittlerootTown/scripts.pory"
	givemon SPECIES_LITWICK, 1, ITEM_POKE_BALL
# 1361 "data/maps/LittlerootTown/scripts.pory"
	givemon SPECIES_AXEW, 1, ITEM_POKE_BALL
# 1362 "data/maps/LittlerootTown/scripts.pory"
	givemon SPECIES_CUBCHOO, 1, ITEM_POKE_BALL
# 1363 "data/maps/LittlerootTown/scripts.pory"
	givemon SPECIES_CRYOGONAL, 1, ITEM_POKE_BALL
# 1364 "data/maps/LittlerootTown/scripts.pory"
	givemon SPECIES_SHELMET, 1, ITEM_POKE_BALL
# 1365 "data/maps/LittlerootTown/scripts.pory"
	givemon SPECIES_STUNFISK, 1, ITEM_POKE_BALL
# 1366 "data/maps/LittlerootTown/scripts.pory"
	givemon SPECIES_MIENFOO, 1, ITEM_POKE_BALL
# 1367 "data/maps/LittlerootTown/scripts.pory"
	givemon SPECIES_DRUDDIGON, 1, ITEM_POKE_BALL
# 1368 "data/maps/LittlerootTown/scripts.pory"
	givemon SPECIES_GOLETT, 1, ITEM_POKE_BALL
# 1369 "data/maps/LittlerootTown/scripts.pory"
	givemon SPECIES_PAWNIARD, 1, ITEM_POKE_BALL
# 1370 "data/maps/LittlerootTown/scripts.pory"
	givemon SPECIES_BOUFFALANT, 1, ITEM_POKE_BALL
# 1371 "data/maps/LittlerootTown/scripts.pory"
	givemon SPECIES_RUFFLET, 1, ITEM_POKE_BALL
# 1372 "data/maps/LittlerootTown/scripts.pory"
	givemon SPECIES_VULLABY, 1, ITEM_POKE_BALL
# 1373 "data/maps/LittlerootTown/scripts.pory"
	givemon SPECIES_HEATMOR, 1, ITEM_POKE_BALL
# 1374 "data/maps/LittlerootTown/scripts.pory"
	givemon SPECIES_DURANT, 1, ITEM_POKE_BALL
# 1375 "data/maps/LittlerootTown/scripts.pory"
	givemon SPECIES_DEINO, 1, ITEM_POKE_BALL
# 1376 "data/maps/LittlerootTown/scripts.pory"
	givemon SPECIES_LARVESTA, 1, ITEM_POKE_BALL
# 1377 "data/maps/LittlerootTown/scripts.pory"
	givemon SPECIES_CHESPIN, 1, ITEM_POKE_BALL
# 1378 "data/maps/LittlerootTown/scripts.pory"
	givemon SPECIES_FENNEKIN, 1, ITEM_POKE_BALL
# 1379 "data/maps/LittlerootTown/scripts.pory"
	givemon SPECIES_FROAKIE, 1, ITEM_POKE_BALL
# 1380 "data/maps/LittlerootTown/scripts.pory"
	givemon SPECIES_BUNNELBY, 1, ITEM_POKE_BALL
# 1381 "data/maps/LittlerootTown/scripts.pory"
	givemon SPECIES_FLETCHLING, 1, ITEM_POKE_BALL
# 1382 "data/maps/LittlerootTown/scripts.pory"
	givemon SPECIES_SCATTERBUG, 1, ITEM_POKE_BALL
# 1383 "data/maps/LittlerootTown/scripts.pory"
	givemon SPECIES_LITLEO, 1, ITEM_POKE_BALL
# 1384 "data/maps/LittlerootTown/scripts.pory"
	givemon SPECIES_FLABEBE, 1, ITEM_POKE_BALL
# 1385 "data/maps/LittlerootTown/scripts.pory"
	givemon SPECIES_SKIDDO, 1, ITEM_POKE_BALL
# 1386 "data/maps/LittlerootTown/scripts.pory"
	givemon SPECIES_PANCHAM, 1, ITEM_POKE_BALL
# 1387 "data/maps/LittlerootTown/scripts.pory"
	givemon SPECIES_FURFROU, 1, ITEM_POKE_BALL
# 1388 "data/maps/LittlerootTown/scripts.pory"
	givemon SPECIES_ESPURR, 1, ITEM_POKE_BALL
# 1389 "data/maps/LittlerootTown/scripts.pory"
	givemon SPECIES_HONEDGE, 1, ITEM_POKE_BALL
# 1390 "data/maps/LittlerootTown/scripts.pory"
	givemon SPECIES_SPRITZEE, 1, ITEM_POKE_BALL
# 1391 "data/maps/LittlerootTown/scripts.pory"
	givemon SPECIES_SWIRLIX, 1, ITEM_POKE_BALL
# 1392 "data/maps/LittlerootTown/scripts.pory"
	givemon SPECIES_INKAY, 1, ITEM_POKE_BALL
# 1393 "data/maps/LittlerootTown/scripts.pory"
	givemon SPECIES_BINACLE, 1, ITEM_POKE_BALL
# 1394 "data/maps/LittlerootTown/scripts.pory"
	givemon SPECIES_SKRELP, 1, ITEM_POKE_BALL
# 1395 "data/maps/LittlerootTown/scripts.pory"
	givemon SPECIES_CLAUNCHER, 1, ITEM_POKE_BALL
# 1396 "data/maps/LittlerootTown/scripts.pory"
	givemon SPECIES_HELIOPTILE, 1, ITEM_POKE_BALL
# 1397 "data/maps/LittlerootTown/scripts.pory"
	givemon SPECIES_TYRUNT, 1, ITEM_POKE_BALL
# 1398 "data/maps/LittlerootTown/scripts.pory"
	givemon SPECIES_AMAURA, 1, ITEM_POKE_BALL
# 1399 "data/maps/LittlerootTown/scripts.pory"
	givemon SPECIES_SYLVEON, 1, ITEM_POKE_BALL
# 1400 "data/maps/LittlerootTown/scripts.pory"
	givemon SPECIES_HAWLUCHA, 1, ITEM_POKE_BALL
# 1401 "data/maps/LittlerootTown/scripts.pory"
	givemon SPECIES_DEDENNE, 1, ITEM_POKE_BALL
# 1402 "data/maps/LittlerootTown/scripts.pory"
	givemon SPECIES_CARBINK, 1, ITEM_POKE_BALL
# 1403 "data/maps/LittlerootTown/scripts.pory"
	givemon SPECIES_GOOMY, 1, ITEM_POKE_BALL
# 1404 "data/maps/LittlerootTown/scripts.pory"
	givemon SPECIES_KLEFKI, 1, ITEM_POKE_BALL
# 1405 "data/maps/LittlerootTown/scripts.pory"
	givemon SPECIES_PHANTUMP, 1, ITEM_POKE_BALL
# 1406 "data/maps/LittlerootTown/scripts.pory"
	givemon SPECIES_PUMPKABOO, 1, ITEM_POKE_BALL
# 1407 "data/maps/LittlerootTown/scripts.pory"
	givemon SPECIES_BERGMITE, 1, ITEM_POKE_BALL
# 1408 "data/maps/LittlerootTown/scripts.pory"
	givemon SPECIES_NOIBAT, 1, ITEM_POKE_BALL
# 1409 "data/maps/LittlerootTown/scripts.pory"
	releaseall
	return


LittlerootTown_EventScript_NewSign_Text_0:
# 1022 "data/maps/LittlerootTown/scripts.pory"
	.string "It's a sign bro$"

LittlerootTown_EventScript_GiveBerries_Text_0:
# 1054 "data/maps/LittlerootTown/scripts.pory"
	.string "Give all Berries.$"

LittlerootTown_EventScript_GiveAllPokemon_Text_0:
# 1072 "data/maps/LittlerootTown/scripts.pory"
	.string "Give all Pokemon.$"

Test_Battle_Intro::
# 1033 "data/maps/LittlerootTown/scripts.pory"
	.string "Begin test$"

Test_Battle_Outro::
# 1037 "data/maps/LittlerootTown/scripts.pory"
	.string "End test$"

Test_Battle_Post::
# 1041 "data/maps/LittlerootTown/scripts.pory"
	.string "Test Completed$"
