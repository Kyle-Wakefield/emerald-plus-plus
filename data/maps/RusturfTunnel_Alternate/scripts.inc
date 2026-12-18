RusturfTunnel_Alternate_MapScripts::
# 2 "data/maps/RusturfTunnel_Alternate/scripts.pory"
	map_script MAP_SCRIPT_ON_FRAME_TABLE, RusturfTunnel_Alternate_MapScripts_MAP_SCRIPT_ON_FRAME_TABLE
	.byte 0

RusturfTunnel_Alternate_MapScripts_MAP_SCRIPT_ON_FRAME_TABLE:
# 3 "data/maps/RusturfTunnel_Alternate/scripts.pory"
	map_script_2 VAR_TEMP_1, 0, RusturfTunnel_Alternate_StartFlashCheck
	.2byte 0


RusturfTunnel_Alternate_StartFlashCheck::
# 8 "data/maps/RusturfTunnel_Alternate/scripts.pory"
	setvar VAR_TEMP_1, 1
# 9 "data/maps/RusturfTunnel_Alternate/scripts.pory"
	call Cave_EventScript_Flash_Check
	return

