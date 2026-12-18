Route116_Alternate_MapScripts::
	.byte 0


Route116_Alternate_EventScript_Test_Trainer_1::
# 4 "data/maps/Route116_Alternate/scripts.pory"
	trainerbattle_single TRAINER_TEST_ROUTE_116_1, Test_Battle_Intro_Route116_Alternate, Test_Battle_Outro_Route116_Alternate
# 5 "data/maps/Route116_Alternate/scripts.pory"
	msgbox Test_Battle_Post_Route116_Alternate, MSGBOX_AUTOCLOSE
# 6 "data/maps/Route116_Alternate/scripts.pory"
	waitmessage
	end


Route116_Alternate_EventScript_Test_Trainer_2::
# 11 "data/maps/Route116_Alternate/scripts.pory"
	trainerbattle_single TRAINER_TEST_ROUTE_116_2, Test_Battle_Intro_Route116_Alternate, Test_Battle_Outro_Route116_Alternate
# 12 "data/maps/Route116_Alternate/scripts.pory"
	msgbox Test_Battle_Post_Route116_Alternate, MSGBOX_AUTOCLOSE
# 13 "data/maps/Route116_Alternate/scripts.pory"
	waitmessage
	end


Route116_Alternate_EventScript_Test_Trainer_3::
# 18 "data/maps/Route116_Alternate/scripts.pory"
	trainerbattle_single TRAINER_TEST_ROUTE_116_3, Test_Battle_Intro_Route116_Alternate, Test_Battle_Outro_Route116_Alternate
# 19 "data/maps/Route116_Alternate/scripts.pory"
	msgbox Test_Battle_Post_Route116_Alternate, MSGBOX_AUTOCLOSE
# 20 "data/maps/Route116_Alternate/scripts.pory"
	waitmessage
	end


Route116_Alternate_EventScript_Test_Trainer_4::
# 25 "data/maps/Route116_Alternate/scripts.pory"
	trainerbattle_single TRAINER_TEST_ROUTE_116_4, Test_Battle_Intro_Route116_Alternate, Test_Battle_Outro_Route116_Alternate
# 26 "data/maps/Route116_Alternate/scripts.pory"
	msgbox Test_Battle_Post_Route116_Alternate, MSGBOX_AUTOCLOSE
# 27 "data/maps/Route116_Alternate/scripts.pory"
	waitmessage
	end


Test_Battle_Intro_Route116_Alternate::
# 31 "data/maps/Route116_Alternate/scripts.pory"
	.string "Begin test$"

Test_Battle_Outro_Route116_Alternate::
# 35 "data/maps/Route116_Alternate/scripts.pory"
	.string "End test$"

Test_Battle_Post_Route116_Alternate::
# 39 "data/maps/Route116_Alternate/scripts.pory"
	.string "Test Completed$"
