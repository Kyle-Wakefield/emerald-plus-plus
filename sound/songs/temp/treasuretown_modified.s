	.include "MPlayDef.s"

	.equ	treasuretown_grp, voicegroup191
	.equ	treasuretown_pri, 0
	.equ	treasuretown_rev, reverb_set+50
	.equ	treasuretown_mvl, 80
	.equ	treasuretown_key, 0
	.equ	treasuretown_tbs, 1
	.equ	treasuretown_exg, 1
	.equ	treasuretown_cmp, 1

	.section .rodata
	.global	treasuretown
	.align	2

@**************** Track 1 (Midi-Chn.1) ****************@

treasuretown_1:
	.byte	KEYSH , treasuretown_key+0
@ 000   ----------------------------------------
	.byte	W24
@ 001   ----------------------------------------
	.byte	TEMPO , 86*treasuretown_tbs/2
	.byte		VOICE , 73
	.byte		VOL   , 130*treasuretown_mvl/mxv @120
	.byte		PAN   , c_v-15
	.byte	W09
	.byte		N02   , An4 , v112
	.byte	W02
	.byte	W01
	.byte		N08   , Dn5 
	.byte	W08
	.byte	W01
	.byte		N02   , Cs5 , v100
	.byte	W02
	.byte	W01
	.byte		N08   , Dn5 , v112
	.byte	W08
	.byte	W01
	.byte		N02   , An4 , v100
	.byte	W02
	.byte	W01
	.byte		N08   , Bn4 , v112
	.byte	W08
	.byte	W01
	.byte		N02   , Gn4 , v100
	.byte	W02
	.byte	W01
	.byte		N08   , An4 , v112
	.byte	W08
	.byte	W01
	.byte		N02   , Fs4 , v100
	.byte	W02
	.byte	W01
	.byte		N08   , Gn4 , v112
	.byte	W08
	.byte	W01
	.byte		N02   , Bn4 , v100
	.byte	W02
	.byte	W01
	.byte		N07   , An4 , v112
	.byte	W07
	.byte		N01   , Gn4 , v084
	.byte	W01
	.byte	W01
	.byte		        An4 , v088
	.byte	W01
	.byte		        Gn4 , v092
	.byte	W02
	.byte		N09   , Fs4 , v112
	.byte	W09
	.byte		N02   , En4 
	.byte	W02
	.byte	W01
@ 002   ----------------------------------------
	.byte	W09
	.byte		        An4 
	.byte	W02
	.byte	W01
	.byte		N08   , Dn5 
	.byte	W08
	.byte	W01
	.byte		N02   , Cs5 , v100
	.byte	W02
	.byte	W01
	.byte		N08   , Dn5 , v112
	.byte	W08
	.byte	W01
	.byte		N02   , An4 , v100
	.byte	W02
	.byte	W01
	.byte		N08   , Bn4 , v112
	.byte	W08
	.byte	W01
	.byte		N02   , Gn4 , v100
	.byte	W02
	.byte	W01
	.byte		N08   , An4 , v112
	.byte	W08
	.byte	W01
	.byte		N02   , Fs4 , v100
	.byte	W02
	.byte	W01
	.byte		N07   , Gn4 , v112
	.byte	W07
	.byte	W02
	.byte		N02   , Bn4 , v100
	.byte	W02
	.byte	W01
	.byte		N10   , An4 , v112
	.byte	W10
	.byte		N01   , En4 , v100
	.byte	W02
	.byte		N08   , Fs4 , v112
	.byte	W08
	.byte	W01
	.byte		N02   , Gn4 , v100
	.byte	W02
	.byte	W01
@ 003   ----------------------------------------
	.byte	W09
	.byte		        An4 , v112
	.byte	W02
	.byte	W01
	.byte		N08   , Dn5 
	.byte	W08
	.byte	W01
	.byte		N02   , Cs5 , v100
	.byte	W02
	.byte	W01
	.byte		N08   , Dn5 , v112
	.byte	W08
	.byte	W01
	.byte		N02   , An4 , v100
	.byte	W02
	.byte	W01
	.byte		N08   , Bn4 , v112
	.byte	W08
	.byte	W01
	.byte		N02   , Gn4 , v100
	.byte	W02
	.byte	W01
	.byte		N08   , An4 , v112
	.byte	W08
	.byte	W01
	.byte		N02   , Fs4 , v100
	.byte	W02
	.byte	W01
	.byte		N08   , Gn4 , v112
	.byte	W08
	.byte	W01
	.byte		N02   , Bn4 , v100
	.byte	W02
	.byte	W01
	.byte		N08   , An4 , v112
	.byte	W08
	.byte		N01   , Gn4 , v084
	.byte	W01
	.byte		        An4 , v080
	.byte	W01
	.byte		        Gn4 , v084
	.byte	W01
	.byte	W01
	.byte		N09   , Fs4 , v112
	.byte	W09
	.byte		N02   , En4 
	.byte	W02
	.byte	W01
@ 004   ----------------------------------------
	.byte	W09
	.byte		        Dn5 
	.byte	W02
	.byte	W01
	.byte		N08   , En5 
	.byte	W08
	.byte	W01
	.byte		N02   , Dn5 , v100
	.byte	W02
	.byte	W01
	.byte		N08   , Gn5 , v112
	.byte	W08
	.byte		N01   , Fn5 , v096
	.byte	W01
	.byte		        Gn5 
	.byte	W01
	.byte		        Fn5 
	.byte	W01
	.byte	W01
	.byte		N08   , En5 , v112
	.byte	W08
	.byte	W01
	.byte		N02   , Dn5 , v100
	.byte	W02
	.byte	W01
	.byte		N23   , En5 , v112
	.byte	W23
	.byte	W13
	.byte		N08   , Dn5 
	.byte	W08
	.byte	W01
	.byte		N02   , En5 , v100
	.byte	W02
	.byte	W01
@ 005   ----------------------------------------
	.byte		N96   , Dn5 , v112
	.byte	W96
@ 006   ----------------------------------------
	.byte	W96
@ 007   ----------------------------------------
	.byte	W09
	.byte		N02   , An4 , v096
	.byte	W02
	.byte	W01
	.byte		N08   , Dn5 
	.byte	W08
	.byte	W01
	.byte		N02   , An4 
	.byte	W02
	.byte	W01
	.byte		N08   , En5 
	.byte	W08
	.byte	W01
	.byte		N02   , An4 
	.byte	W02
	.byte	W01
	.byte		N08   , Gn5 
	.byte	W08
	.byte	W01
	.byte		N02   , Fs5 
	.byte	W02
	.byte	W01
	.byte		N08   , En5 
	.byte	W08
	.byte	W01
	.byte		N02   , An4 
	.byte	W02
	.byte	W01
	.byte		N08   , Bn4 
	.byte	W08
	.byte	W01
	.byte		N02   , Gn4 
	.byte	W02
	.byte	W01
	.byte		N08   , An4 
	.byte	W08
	.byte	W01
	.byte		N02   , Gn4 
	.byte	W02
	.byte	W01
	.byte		N09   , Fs4 
	.byte	W09
	.byte		N02   , Gn4 
	.byte	W02
	.byte	W01
@ 008   ----------------------------------------
	.byte	W09
	.byte		        An4 
	.byte	W02
	.byte	W01
	.byte		N08   , Dn5 
	.byte	W08
	.byte	W01
	.byte		N02   , An4 
	.byte	W02
	.byte	W01
	.byte		N08   , En5 
	.byte	W08
	.byte	W01
	.byte		N02   , An4 
	.byte	W02
	.byte	W01
	.byte		N08   , Gn5 
	.byte	W08
	.byte	W01
	.byte		N02   , Fs5 
	.byte	W02
	.byte	W01
	.byte		N06   , En5 
	.byte	W06
	.byte	W30
	.byte		N07   , Fs4 , v108
	.byte	W07
	.byte	W01
	.byte		N03   , Gn4 
	.byte	W03
	.byte	W01
@ 009   ----------------------------------------
	.byte		        An4 
	.byte	W03
	.byte	W09
	.byte		N03   
	.byte	W03
	.byte	W08
	.byte		N01   , Bn4 , v044
	.byte	W01
	.byte		N03   , An4 , v108
	.byte	W03
	.byte	W09
	.byte		N03   
	.byte	W03
	.byte	W07
	.byte		N01   , Bn4 , v052
	.byte	W01
	.byte	W01
	.byte		N10   , An4 , v112
	.byte	W10
	.byte	W01
	.byte		N01   , Fn4 , v044
	.byte	W01
	.byte		N03   , Gn4 , v108
	.byte	W03
	.byte	W05
	.byte		        Fs4 , v112
	.byte	W03
	.byte	W01
	.byte		N08   , En4 , v120
	.byte	W08
	.byte	W04
	.byte		N03   , Fs4 , v084
	.byte	W03
	.byte	W05
	.byte		        Gn4 , v108
	.byte	W03
	.byte	W01
@ 010   ----------------------------------------
	.byte		        An4 
	.byte	W03
	.byte	W09
	.byte		        Dn5 , v127
	.byte	W03
	.byte	W08
	.byte		N01   , Fs4 , v052
	.byte	W01
	.byte		N08   , An4 , v108
	.byte	W08
	.byte	W04
	.byte		N03   , Gn4 , v116
	.byte	W03
	.byte	W05
	.byte		        Fs4 , v112
	.byte	W03
	.byte	W01
	.byte		N24   , En4 , v120
	.byte	W24
	.byte	W12
	.byte		N03   , Dn4 , v108
	.byte	W03
	.byte	W05
	.byte		        En4 
	.byte	W03
	.byte	W01
@ 011   ----------------------------------------
	.byte		        Fs4 
	.byte	W03
	.byte	W09
	.byte		N03   
	.byte	W03
	.byte	W08
	.byte		N01   , Gn4 , v052
	.byte	W01
	.byte		N03   , Fs4 , v108
	.byte	W03
	.byte	W09
	.byte		N03   
	.byte	W03
	.byte	W08
	.byte		N01   , Gn4 , v052
	.byte	W01
	.byte		N11   , Fs4 , v112
	.byte	W11
	.byte	W01
	.byte		N03   , En4 , v108
	.byte	W03
	.byte	W05
	.byte		        Dn4 , v112
	.byte	W03
	.byte	W01
	.byte		N08   , Cs4 , v120
	.byte	W08
	.byte	W04
	.byte		N03   , Bn3 , v084
	.byte	W03
	.byte	W05
	.byte		        Cs4 , v108
	.byte	W03
	.byte	W01
@ 012   ----------------------------------------
	.byte		        Dn4 
	.byte	W03
	.byte	W09
	.byte		        Fs4 
	.byte	W03
	.byte	W08
	.byte		N16   , En4 
	.byte	W16
	.byte	W03
	.byte		N02   , Dn4 , v112
	.byte	W02
	.byte	W02
	.byte		N24   , Dn4 , v120, gtp1
	.byte	W24
	.byte	W01
	.byte	W24
	.byte	W01
@ 013   ----------------------------------------
	.byte		N03   , An5 , v108
	.byte	W03
	.byte	W09
	.byte		N03   
	.byte	W03
	.byte	W08
	.byte		N02   , Bn5 , v068
	.byte	W01
	.byte		N03   , An5 , v108
	.byte	W01
	.byte	W02
	.byte	W09
	.byte		N03   
	.byte	W03
	.byte	W07
	.byte		N01   , Bn5 , v080
	.byte	W01
	.byte		        Fs5 , v052
	.byte	W01
	.byte		N11   , An5 , v112
	.byte	W01
	.byte	W10
	.byte		N02   , Bn5 , v068
	.byte	W01
	.byte		N03   , Gn5 , v108
	.byte	W01
	.byte	W02
	.byte	W05
	.byte		        Fs5 , v112
	.byte	W03
	.byte	W01
	.byte		N08   , En5 , v120
	.byte	W08
	.byte	W04
	.byte		N03   , Fs5 , v084
	.byte	W03
	.byte	W05
	.byte		        Gn5 , v108
	.byte	W03
	.byte	W01
@ 014   ----------------------------------------
	.byte		        An5 
	.byte	W03
	.byte	W09
	.byte		        Dn6 , v127
	.byte	W03
	.byte	W08
	.byte		N01   , Fs5 , v052
	.byte	W01
	.byte		N08   , An5 , v108
	.byte	W01
	.byte	W07
	.byte	W04
	.byte		N03   , Gn5 , v116
	.byte	W03
	.byte	W05
	.byte		        Fs5 , v112
	.byte	W03
	.byte	W01
	.byte		N24   , En5 , v120
	.byte	W24
	.byte	W12
	.byte		N03   , Dn5 , v108
	.byte	W03
	.byte	W05
	.byte		        En5 
	.byte	W03
	.byte	W01
@ 015   ----------------------------------------
	.byte		        Fs5 
	.byte	W03
	.byte	W09
	.byte		N03   
	.byte	W03
	.byte	W08
	.byte		N02   , Gn5 , v068
	.byte	W01
	.byte		N03   , Fs5 , v108
	.byte	W01
	.byte	W02
	.byte	W09
	.byte		N03   
	.byte	W03
	.byte	W08
	.byte		N02   , Gn5 , v068
	.byte	W01
	.byte		N11   , Fs5 , v112
	.byte	W01
	.byte	W10
	.byte	W01
	.byte		N03   , En5 , v108
	.byte	W03
	.byte	W05
	.byte		        Dn5 , v112
	.byte	W03
	.byte	W01
	.byte		N08   , Cs5 , v120
	.byte	W08
	.byte	W04
	.byte		N03   , Bn4 , v084
	.byte	W03
	.byte	W05
	.byte		        Cs5 , v108
	.byte	W03
	.byte	W01
@ 016   ----------------------------------------
	.byte		        Dn5 
	.byte	W03
	.byte	W09
	.byte		        Fs5 
	.byte	W03
	.byte	W08
	.byte		N16   , En5 
	.byte	W16
	.byte	W03
	.byte		N02   , Dn5 , v112
	.byte	W02
	.byte	W02
	.byte		N24   , Dn5 , v120, gtp1
	.byte	W24
	.byte	W01
	.byte	W24
	.byte	W01
@ 017   ----------------------------------------
	.byte	W96
@ 018   ----------------------------------------
	.byte	W84
	.byte		N07   , Fs4 , v104
	.byte	W07
	.byte	W01
	.byte		N03   , Gn4 , v112
	.byte	W03
	.byte	W01
@ 019   ----------------------------------------
	.byte		N11   , An4 , v120
	.byte	W11
	.byte	W01
	.byte		N05   , Fs4 
	.byte	W05
	.byte	W07
	.byte		N12   , Dn5 , v104
	.byte	W12
	.byte		N06   , Cs5 , v120
	.byte	W06
	.byte	W06
	.byte		N24   , An4 , v108
	.byte	W24
	.byte		N11   , Fs4 , v120
	.byte	W11
	.byte	W01
	.byte		        An4 , v104
	.byte	W11
	.byte	W01
@ 020   ----------------------------------------
	.byte		N36   , Gn4 , v120
	.byte	W36
	.byte	W12
	.byte		N11   , Gn4 , v108
	.byte	W11
	.byte	W01
	.byte		        Fs4 
	.byte	W11
	.byte	W01
	.byte		N17   , En4 
	.byte	W17
	.byte	W03
	.byte		N03   , Dn4 , v104
	.byte	W03
	.byte	W01
@ 021   ----------------------------------------
treasuretown_1_021:
	.byte		N68   , An4 , v108, gtp1
	.byte	W68
	.byte	W01
	.byte	PEND
	.byte	W15
	.byte		N01   , An5 
	.byte	W01
	.byte	W11
@ 022   ----------------------------------------
	.byte		N20   , An5 , v104
	.byte	W20
	.byte	W02
	.byte		N03   , An5 , v080
	.byte	W01
	.byte		N05   , Bn5 , v048
	.byte	W02
	.byte	W03
	.byte		N03   , An5 , v052
	.byte	W03
	.byte		N02   , Bn5 
	.byte	W03
	.byte		        An5 , v064
	.byte	W02
	.byte		        Bn5 , v056
	.byte	W02
	.byte		        An5 , v084
	.byte	W03
	.byte		        Bn5 , v052
	.byte	W02
	.byte		        An5 , v084
	.byte	W02
	.byte		N03   , Bn5 , v088
	.byte	W03
	.byte		N02   , An5 , v108
	.byte	W02
	.byte	W32
	.byte	W02
	.byte		N07   , Fs4 
	.byte	W07
	.byte	W01
	.byte		N03   , Gn4 
	.byte	W03
	.byte	W01
@ 023   ----------------------------------------
	.byte		        An4 
	.byte	W03
	.byte	W09
	.byte		N03   
	.byte	W03
	.byte	W08
	.byte		N01   , Bn4 , v052
	.byte	W01
	.byte		N03   , An4 , v108
	.byte	W03
	.byte	W09
	.byte		N03   
	.byte	W03
	.byte	W07
	.byte		N01   , Bn4 , v052
	.byte	W01
	.byte		        Fs4 
	.byte	W01
	.byte		N11   , An4 , v112
	.byte	W11
	.byte		N01   , Bn4 , v052
	.byte	W01
	.byte		N03   , Gn4 , v108
	.byte	W03
	.byte	W05
	.byte		        Fs4 , v112
	.byte	W03
	.byte	W01
	.byte		N08   , En4 , v120
	.byte	W08
	.byte	W04
	.byte		N03   , Fs4 , v104
	.byte	W03
	.byte	W05
	.byte		        Gn4 , v108
	.byte	W03
	.byte	W01
@ 024   ----------------------------------------
	.byte		        An4 
	.byte	W03
	.byte	W09
	.byte		        Dn5 , v127
	.byte	W03
	.byte	W08
	.byte		N01   , Fs4 , v052
	.byte	W01
	.byte		N08   , An4 , v108
	.byte	W08
	.byte	W04
	.byte		N03   , Gn4 , v116
	.byte	W03
	.byte	W05
	.byte		        Fs4 , v112
	.byte	W03
	.byte	W01
	.byte		N24   , En4 , v120
	.byte	W24
	.byte	W12
	.byte		N03   , Dn4 , v108
	.byte	W03
	.byte	W05
	.byte		        En4 
	.byte	W03
	.byte	W01
@ 025   ----------------------------------------
	.byte		        Fs4 
	.byte	W03
	.byte	W09
	.byte		N03   
	.byte	W03
	.byte	W08
	.byte		N01   , Gn4 , v052
	.byte	W01
	.byte		N03   , Fs4 , v108
	.byte	W03
	.byte	W09
	.byte		N03   
	.byte	W03
	.byte	W08
	.byte		N01   , Gn4 , v052
	.byte	W01
	.byte		N11   , Fs4 , v112
	.byte	W11
	.byte	W01
	.byte		N03   , En4 , v108
	.byte	W03
	.byte	W05
	.byte		        Dn4 , v112
	.byte	W03
	.byte	W01
	.byte		N08   , Cs4 , v120
	.byte	W08
	.byte	W04
	.byte		N03   , Bn3 , v092
	.byte	W03
	.byte	W05
	.byte		        Cs4 , v108
	.byte	W03
	.byte	W01
@ 026   ----------------------------------------
	.byte		        Dn4 
	.byte	W03
	.byte	W09
	.byte		        Fs4 
	.byte	W03
	.byte	W08
	.byte		N16   , En4 
	.byte	W16
	.byte	W03
	.byte		N02   , Dn4 , v112
	.byte	W02
	.byte	W02
	.byte		N24   , Dn4 , v120, gtp1
	.byte	W24
	.byte	W01
	.byte	W24
	.byte	W01
@ 027   ----------------------------------------
	.byte		N03   , An5 , v108
	.byte	W03
	.byte	W09
	.byte		N03   
	.byte	W03
	.byte	W08
	.byte		N02   , Bn5 , v068
	.byte	W01
	.byte		N03   , An5 , v108
	.byte	W01
	.byte	W02
	.byte	W09
	.byte		N03   
	.byte	W03
	.byte	W07
	.byte		N01   , Bn5 , v080
	.byte	W01
	.byte		        Fs5 , v052
	.byte	W01
	.byte		N11   , An5 , v112
	.byte	W01
	.byte	W10
	.byte		N02   , Bn5 , v068
	.byte	W01
	.byte		N03   , Gn5 , v108
	.byte	W01
	.byte	W02
	.byte	W05
	.byte		        Fs5 , v112
	.byte	W03
	.byte	W01
	.byte		N08   , En5 , v120
	.byte	W08
	.byte	W04
	.byte		N03   , Fs5 , v108
	.byte	W03
	.byte	W05
	.byte		        Gn5 
	.byte	W03
	.byte	W01
@ 028   ----------------------------------------
	.byte		        An5 
	.byte	W03
	.byte	W09
	.byte		        Dn6 , v127
	.byte	W03
	.byte	W08
	.byte		N01   , Fs5 , v052
	.byte	W01
	.byte		N08   , An5 , v108
	.byte	W01
	.byte	W07
	.byte	W04
	.byte		N03   , Gn5 , v116
	.byte	W03
	.byte	W05
	.byte		        Fs5 , v112
	.byte	W03
	.byte	W01
	.byte		N24   , En5 , v120
	.byte	W24
	.byte	W12
	.byte		N03   , Dn5 , v108
	.byte	W03
	.byte	W05
	.byte		        En5 
	.byte	W03
	.byte	W01
@ 029   ----------------------------------------
	.byte		        Fs5 
	.byte	W03
	.byte	W09
	.byte		N03   
	.byte	W03
	.byte	W08
	.byte		N02   , Gn5 , v068
	.byte	W01
	.byte		N03   , Fs5 , v108
	.byte	W01
	.byte	W02
	.byte	W09
	.byte		N03   
	.byte	W03
	.byte	W08
	.byte		N02   , Gn5 , v068
	.byte	W01
	.byte		N11   , Fs5 , v112
	.byte	W01
	.byte	W10
	.byte	W01
	.byte		N03   , En5 , v108
	.byte	W03
	.byte	W05
	.byte		        Dn5 , v112
	.byte	W03
	.byte	W01
	.byte		N08   , Cs5 , v120
	.byte	W08
	.byte	W04
	.byte		N03   , Bn4 , v084
	.byte	W03
	.byte	W05
	.byte		        Cs5 , v108
	.byte	W03
	.byte	W01
@ 030   ----------------------------------------
	.byte		        Dn5 
	.byte	W03
	.byte	W09
	.byte		        Fs5 
	.byte	W03
	.byte	W08
	.byte		N16   , En5 
	.byte	W16
	.byte	W03
	.byte		N02   , Dn5 , v112
	.byte	W02
	.byte	W02
	.byte		N24   , Dn5 , v120, gtp1
	.byte	W24
	.byte	W01
	.byte	W24
	.byte	W01
@ 031   ----------------------------------------
	.byte	W96
@ 032   ----------------------------------------
	.byte	W84
	.byte		N07   , Fs4 , v104
	.byte	W07
	.byte	W01
	.byte		N03   , Gn4 , v112
	.byte	W03
	.byte	W01
@ 033   ----------------------------------------
	.byte		N11   , An4 , v120
	.byte	W11
	.byte	W01
	.byte		N05   , Fs4 
	.byte	W05
	.byte	W07
	.byte		N12   , Dn5 , v104
	.byte	W12
	.byte		N06   , Cs5 , v120
	.byte	W06
	.byte	W06
	.byte		N24   , An4 , v108
	.byte	W24
	.byte		N11   , Fs4 , v120
	.byte	W11
	.byte	W01
	.byte		        An4 , v104
	.byte	W11
	.byte	W01
@ 034   ----------------------------------------
	.byte		N36   , Gn4 , v120
	.byte	W36
	.byte	W12
	.byte		N11   , Gn4 , v108
	.byte	W11
	.byte	W01
	.byte		        Fs4 
	.byte	W11
	.byte	W01
	.byte		N17   , En4 
	.byte	W17
	.byte	W03
	.byte		N03   , Dn4 , v104
	.byte	W03
	.byte	W01
@ 035   ----------------------------------------
	.byte	PATT
	 .word	treasuretown_1_021
	.byte	W15
	.byte		N01   , An5 , v108
	.byte	W01
	.byte	W11
@ 036   ----------------------------------------
	.byte		N20   , An5 , v104
	.byte	W20
	.byte	W02
	.byte		N03   , An5 , v080
	.byte	W01
	.byte		N05   , Bn5 , v048
	.byte	W02
	.byte	W03
	.byte		N03   , An5 , v052
	.byte	W03
	.byte		N02   , Bn5 
	.byte	W03
	.byte		        An5 , v064
	.byte	W02
	.byte		        Bn5 , v056
	.byte	W02
	.byte		        An5 , v084
	.byte	W03
	.byte		        Bn5 , v052
	.byte	W02
	.byte		        An5 , v084
	.byte	W02
	.byte		N03   , Bn5 , v088
	.byte	W03
	.byte		N02   , An5 , v108
	.byte	W02
	.byte	W32
	.byte	W02
	.byte		N07   , Fs4 
	.byte	W07
	.byte	W01
	.byte		N03   , Gn4 
	.byte	W03
	.byte	W01
@ 037   ----------------------------------------
	.byte		        An4 
	.byte	W03
	.byte	W09
	.byte		N03   
	.byte	W03
	.byte	W08
	.byte		N01   , Bn4 , v052
	.byte	W01
	.byte		N03   , An4 , v108
	.byte	W03
	.byte	W09
	.byte		N03   
	.byte	W03
	.byte	W07
	.byte		N01   , Bn4 , v052
	.byte	W01
	.byte		        Fs4 
	.byte	W01
	.byte		N11   , An4 , v112
	.byte	W11
	.byte		N01   , Bn4 , v052
	.byte	W01
	.byte		N03   , Gn4 , v108
	.byte	W03
	.byte	W05
	.byte		        Fs4 , v112
	.byte	W03
	.byte	W01
	.byte		N08   , En4 , v120
	.byte	W08
	.byte	W04
	.byte		N03   , Fs4 , v104
	.byte	W03
	.byte	W05
	.byte		        Gn4 , v108
	.byte	W03
	.byte	W01
@ 038   ----------------------------------------
	.byte		        An4 
	.byte	W03
	.byte	W09
	.byte		        Dn5 , v127
	.byte	W03
	.byte	W08
	.byte		N01   , Fs4 , v052
	.byte	W01
	.byte		N08   , An4 , v108
	.byte	W08
	.byte	W04
	.byte		N03   , Gn4 , v116
	.byte	W03
	.byte	W05
	.byte		        Fs4 , v112
	.byte	W03
	.byte	W01
	.byte		N24   , En4 , v120
	.byte	W24
	.byte	W12
	.byte		N03   , Dn4 , v108
	.byte	W03
	.byte	W05
	.byte		        En4 
	.byte	W03
	.byte	W01
@ 039   ----------------------------------------
	.byte		        Fs4 
	.byte	W03
	.byte	W09
	.byte		N03   
	.byte	W03
	.byte	W08
	.byte		N01   , Gn4 , v052
	.byte	W01
	.byte		N03   , Fs4 , v108
	.byte	W03
	.byte	W09
	.byte		N03   
	.byte	W03
	.byte	W08
	.byte		N01   , Gn4 , v052
	.byte	W01
	.byte		N11   , Fs4 , v112
	.byte	W11
	.byte	W01
	.byte		N03   , En4 , v108
	.byte	W03
	.byte	W05
	.byte		        Dn4 , v112
	.byte	W03
	.byte	W01
	.byte		N08   , Cs4 , v120
	.byte	W08
	.byte	W04
	.byte		N03   , Bn3 , v092
	.byte	W03
	.byte	W05
	.byte		        Cs4 , v108
	.byte	W03
	.byte	W01
@ 040   ----------------------------------------
	.byte		        Dn4 
	.byte	W03
	.byte	W09
	.byte		        Fs4 
	.byte	W03
	.byte	W08
	.byte		N16   , En4 
	.byte	W16
	.byte	W03
	.byte		N02   , Dn4 , v112
	.byte	W02
	.byte	W02
	.byte		N24   , Dn4 , v120, gtp1
	.byte	W24
	.byte	W01
	.byte	W24
	.byte	W01
@ 041   ----------------------------------------
	.byte		N03   , An5 , v108
	.byte	W03
	.byte	W09
	.byte		N03   
	.byte	W03
	.byte	W08
	.byte		N02   , Bn5 , v068
	.byte	W01
	.byte		N03   , An5 , v108
	.byte	W01
	.byte	W02
	.byte	W09
	.byte		N03   
	.byte	W03
	.byte	W07
	.byte		N01   , Bn5 , v080
	.byte	W01
	.byte		        Fs5 , v052
	.byte	W01
	.byte		N11   , An5 , v112
	.byte	W01
	.byte	W10
	.byte		N02   , Bn5 , v068
	.byte	W01
	.byte		N03   , Gn5 , v108
	.byte	W01
	.byte	W02
	.byte	W05
	.byte		        Fs5 , v112
	.byte	W03
	.byte	W01
	.byte		N08   , En5 , v120
	.byte	W08
	.byte	W04
	.byte		N03   , Fs5 , v108
	.byte	W03
	.byte	W05
	.byte		        Gn5 
	.byte	W03
	.byte	W01
@ 042   ----------------------------------------
	.byte		        An5 
	.byte	W03
	.byte	W09
	.byte		        Dn6 , v127
	.byte	W03
	.byte	W08
	.byte		N01   , Fs5 , v052
	.byte	W01
	.byte		N08   , An5 , v108
	.byte	W01
	.byte	W07
	.byte	W04
	.byte		N03   , Gn5 , v116
	.byte	W03
	.byte	W05
	.byte		        Fs5 , v112
	.byte	W03
	.byte	W01
	.byte		N24   , En5 , v120
	.byte	W24
	.byte	W12
	.byte		N03   , Dn5 , v108
	.byte	W03
	.byte	W05
	.byte		        En5 
	.byte	W03
	.byte	W01
@ 043   ----------------------------------------
	.byte	FINE

@**************** Track 2 (Midi-Chn.2) ****************@

treasuretown_2:
	.byte	KEYSH , treasuretown_key+0
@ 000   ----------------------------------------
	.byte	W24
@ 001   ----------------------------------------
	.byte		VOICE , 40
	.byte		VOL   , 30*treasuretown_mvl/mxv
	.byte		PAN   , c_v+15
	.byte	W96
@ 002   ----------------------------------------
	.byte	W96
@ 003   ----------------------------------------
	.byte	W09
	.byte		N02   , An4 , v088
	.byte	W02
	.byte	W01
	.byte		N08   , Dn5 
	.byte	W08
	.byte	W01
	.byte		N02   , Cs5 , v080
	.byte	W02
	.byte	W01
	.byte		N08   , Dn5 , v088
	.byte	W08
	.byte	W01
	.byte		N02   , An4 , v080
	.byte	W02
	.byte	W01
	.byte		N08   , Bn4 , v088
	.byte	W08
	.byte	W01
	.byte		N02   , Gn4 , v080
	.byte	W02
	.byte	W01
	.byte		N08   , An4 , v088
	.byte	W08
	.byte	W01
	.byte		N02   , Fs4 , v080
	.byte	W02
	.byte	W01
	.byte		N08   , Gn4 , v088
	.byte	W08
	.byte	W01
	.byte		N02   , Bn4 , v080
	.byte	W02
	.byte	W01
	.byte		N08   , An4 , v088
	.byte	W08
	.byte		N01   , Gn4 
	.byte	W01
	.byte		        An4 
	.byte	W01
	.byte		        Gn4 
	.byte	W01
	.byte	W01
	.byte		N09   , Fs4 
	.byte	W09
	.byte		N02   , En4 
	.byte	W02
	.byte	W01
@ 004   ----------------------------------------
	.byte	W09
	.byte		        Dn5 
	.byte	W02
	.byte	W01
	.byte		N08   , En5 
	.byte	W08
	.byte	W01
	.byte		N02   , Dn5 , v080
	.byte	W02
	.byte	W01
	.byte		N08   , Gn5 , v088
	.byte	W08
	.byte		N01   , Fn5 
	.byte	W01
	.byte		        Gn5 
	.byte	W01
	.byte		        Fn5 
	.byte	W01
	.byte	W01
	.byte		N08   , En5 
	.byte	W08
	.byte	W01
	.byte		N02   , Dn5 , v080
	.byte	W02
	.byte	W01
	.byte		N23   , En5 , v088
	.byte	W23
	.byte	W13
	.byte		N08   , Dn5 
	.byte	W08
	.byte	W01
	.byte		N02   , En5 , v080
	.byte	W02
	.byte	W01
@ 005   ----------------------------------------
	.byte		N96   , Dn5 , v088
	.byte	W96
@ 006   ----------------------------------------
	.byte	W96
@ 007   ----------------------------------------
	.byte	W96
@ 008   ----------------------------------------
	.byte	W96
@ 009   ----------------------------------------
	.byte	W96
@ 010   ----------------------------------------
	.byte	W96
@ 011   ----------------------------------------
	.byte	W96
@ 012   ----------------------------------------
	.byte	W96
@ 013   ----------------------------------------
	.byte		N03   , An4 , v108
	.byte	W03
	.byte	W09
	.byte		N03   
	.byte	W03
	.byte	W09
	.byte		N03   
	.byte	W03
	.byte	W09
	.byte		N03   
	.byte	W03
	.byte	W09
	.byte		N11   , An4 , v112
	.byte	W11
	.byte	W01
	.byte		N03   , Gn4 , v108
	.byte	W03
	.byte	W05
	.byte		        Fs4 , v112
	.byte	W03
	.byte	W01
	.byte		N08   , En4 , v120
	.byte	W08
	.byte	W04
	.byte		N03   , Fs4 , v104
	.byte	W03
	.byte	W05
	.byte		        Gn4 , v108
	.byte	W03
	.byte	W01
@ 014   ----------------------------------------
	.byte		        An4 
	.byte	W03
	.byte	W09
	.byte		        Dn5 , v127
	.byte	W03
	.byte	W09
	.byte		N08   , An4 , v108
	.byte	W08
	.byte	W04
	.byte		N03   , Gn4 , v116
	.byte	W03
	.byte	W05
	.byte		        Fs4 , v112
	.byte	W03
	.byte	W01
	.byte		N24   , En4 , v120
	.byte	W24
	.byte	W12
	.byte		N03   , Dn4 , v108
	.byte	W03
	.byte	W05
	.byte		        En4 
	.byte	W03
	.byte	W01
@ 015   ----------------------------------------
	.byte		        Fs4 
	.byte	W03
	.byte	W09
	.byte		N03   
	.byte	W03
	.byte	W09
	.byte		N03   
	.byte	W03
	.byte	W09
	.byte		N03   
	.byte	W03
	.byte	W09
	.byte		N11   , Fs4 , v112
	.byte	W11
	.byte	W01
	.byte		N03   , En4 , v108
	.byte	W03
	.byte	W05
	.byte		        Dn4 , v112
	.byte	W03
	.byte	W01
	.byte		N08   , Cs4 , v120
	.byte	W08
	.byte	W04
	.byte		N03   , Bn3 , v104
	.byte	W03
	.byte	W05
	.byte		        Cs4 , v108
	.byte	W03
	.byte	W01
@ 016   ----------------------------------------
	.byte		        Dn4 
	.byte	W03
	.byte	W09
	.byte		        Fs4 
	.byte	W03
	.byte	W08
	.byte		N16   , En4 
	.byte	W16
	.byte	W03
	.byte		N02   , Dn4 , v112
	.byte	W02
	.byte	W02
	.byte		N24   , Dn4 , v120, gtp1
	.byte	W24
	.byte	W01
	.byte	W24
	.byte	W01
@ 017   ----------------------------------------
	.byte	W96
@ 018   ----------------------------------------
	.byte	W84
	.byte		N07   , Fs4 , v080
	.byte	W07
	.byte	W01
	.byte		N03   , Gn4 , v092
	.byte	W03
	.byte	W01
@ 019   ----------------------------------------
	.byte		N11   , An4 , v100
	.byte	W11
	.byte	W01
	.byte		N05   , Fs4 
	.byte	W05
	.byte	W07
	.byte		N12   , Dn5 , v080
	.byte	W12
	.byte		N06   , Cs5 , v096
	.byte	W06
	.byte	W06
	.byte		N24   , An4 , v088
	.byte	W24
	.byte		N11   , Fs4 , v096
	.byte	W11
	.byte	W01
	.byte		        An4 , v088
	.byte	W11
	.byte	W01
@ 020   ----------------------------------------
	.byte		N36   , Gn4 , v100
	.byte	W36
	.byte	W12
	.byte		N11   , Gn4 , v084
	.byte	W11
	.byte	W01
	.byte		        Fs4 
	.byte	W11
	.byte	W01
	.byte		N17   , En4 
	.byte	W17
	.byte	W03
	.byte		N03   , Dn4 , v080
	.byte	W03
	.byte	W01
@ 021   ----------------------------------------
treasuretown_2_021:
	.byte		N92   , An4 , v084, gtp1
	.byte	W08
	.byte		N02   , An3 , v100
	.byte	W02
	.byte	PEND
	.byte	W01
	.byte		N08   , Dn4 
	.byte	W08
	.byte	W01
	.byte		N02   , An3 , v072
	.byte	W02
	.byte	W01
	.byte		N08   , En4 , v100
	.byte	W08
	.byte	W01
	.byte		N02   , An3 , v072
	.byte	W02
	.byte	W01
	.byte		N08   , Gn4 , v100
	.byte	W08
	.byte	W01
	.byte		N02   , Fs4 , v072
	.byte	W02
	.byte	W01
	.byte		N08   , En4 , v100
	.byte	W08
	.byte	W01
	.byte		N02   , An3 , v072
	.byte	W02
	.byte	W01
	.byte		N08   , Bn3 , v100
	.byte	W08
	.byte	W01
	.byte		N02   , Gn3 , v072
	.byte	W02
	.byte	W01
	.byte		N08   , An3 , v100
	.byte	W08
	.byte	W01
	.byte		N02   , Gn3 , v072
	.byte	W02
	.byte	W01
	.byte		N09   , Fs3 , v100
	.byte	W09
	.byte		N02   , Gn3 
	.byte	W01
	.byte	W01
	.byte	W02
@ 022   ----------------------------------------
	.byte	W08
	.byte		        An3 
	.byte	W02
	.byte	W01
	.byte		N08   , Dn4 
	.byte	W08
	.byte	W01
	.byte		N02   , An3 , v072
	.byte	W02
	.byte	W01
	.byte		N08   , En4 , v100
	.byte	W08
	.byte	W01
	.byte		N02   , An3 , v072
	.byte	W02
	.byte	W01
	.byte		N08   , Gn4 , v100
	.byte	W08
	.byte	W01
	.byte		N02   , Fs4 , v072
	.byte	W02
	.byte	W01
	.byte		N06   , En4 , v100
	.byte	W06
	.byte	W42
	.byte	W01
@ 023   ----------------------------------------
	.byte	W96
@ 024   ----------------------------------------
	.byte	W96
@ 025   ----------------------------------------
	.byte	W96
@ 026   ----------------------------------------
	.byte	W96
@ 027   ----------------------------------------
	.byte		N03   , An4 , v108
	.byte	W03
	.byte	W09
	.byte		N03   
	.byte	W03
	.byte	W09
	.byte		N03   
	.byte	W03
	.byte	W09
	.byte		N03   
	.byte	W03
	.byte	W09
	.byte		N11   , An4 , v112
	.byte	W11
	.byte	W01
	.byte		N03   , Gn4 , v108
	.byte	W03
	.byte	W05
	.byte		        Fs4 , v112
	.byte	W03
	.byte	W01
	.byte		N08   , En4 , v120
	.byte	W08
	.byte	W04
	.byte		N03   , Fs4 , v104
	.byte	W03
	.byte	W05
	.byte		        Gn4 , v108
	.byte	W03
	.byte	W01
@ 028   ----------------------------------------
	.byte		        An4 
	.byte	W03
	.byte	W09
	.byte		        Dn5 , v127
	.byte	W03
	.byte	W09
	.byte		N08   , An4 , v108
	.byte	W08
	.byte	W04
	.byte		N03   , Gn4 , v116
	.byte	W03
	.byte	W05
	.byte		        Fs4 , v112
	.byte	W03
	.byte	W01
	.byte		N24   , En4 , v120
	.byte	W24
	.byte	W12
	.byte		N03   , Dn4 , v108
	.byte	W03
	.byte	W05
	.byte		        En4 
	.byte	W03
	.byte	W01
@ 029   ----------------------------------------
	.byte		        Fs4 
	.byte	W03
	.byte	W09
	.byte		N03   
	.byte	W03
	.byte	W09
	.byte		N03   
	.byte	W03
	.byte	W09
	.byte		N03   
	.byte	W03
	.byte	W09
	.byte		N11   , Fs4 , v112
	.byte	W11
	.byte	W01
	.byte		N03   , En4 , v108
	.byte	W03
	.byte	W05
	.byte		        Dn4 , v112
	.byte	W03
	.byte	W01
	.byte		N08   , Cs4 , v120
	.byte	W08
	.byte	W04
	.byte		N03   , Bn3 , v104
	.byte	W03
	.byte	W05
	.byte		        Cs4 , v108
	.byte	W03
	.byte	W01
@ 030   ----------------------------------------
	.byte		        Dn4 
	.byte	W03
	.byte	W09
	.byte		        Fs4 
	.byte	W03
	.byte	W08
	.byte		N16   , En4 
	.byte	W16
	.byte	W03
	.byte		N02   , Dn4 , v112
	.byte	W02
	.byte	W02
	.byte		N24   , Dn4 , v120, gtp1
	.byte	W24
	.byte	W01
	.byte	W24
	.byte	W01
@ 031   ----------------------------------------
	.byte	W96
@ 032   ----------------------------------------
	.byte	W84
	.byte		N07   , Fs4 , v080
	.byte	W07
	.byte	W01
	.byte		N03   , Gn4 , v092
	.byte	W03
	.byte	W01
@ 033   ----------------------------------------
	.byte		N11   , An4 , v100
	.byte	W11
	.byte	W01
	.byte		N05   , Fs4 
	.byte	W05
	.byte	W07
	.byte		N12   , Dn5 , v080
	.byte	W12
	.byte		N06   , Cs5 , v096
	.byte	W06
	.byte	W06
	.byte		N24   , An4 , v088
	.byte	W24
	.byte		N11   , Fs4 , v096
	.byte	W11
	.byte	W01
	.byte		        An4 , v088
	.byte	W11
	.byte	W01
@ 034   ----------------------------------------
	.byte		N36   , Gn4 , v100
	.byte	W36
	.byte	W12
	.byte		N11   , Gn4 , v084
	.byte	W11
	.byte	W01
	.byte		        Fs4 
	.byte	W11
	.byte	W01
	.byte		N17   , En4 
	.byte	W17
	.byte	W03
	.byte		N03   , Dn4 , v080
	.byte	W03
	.byte	W01
@ 035   ----------------------------------------
	.byte	PATT
	 .word	treasuretown_2_021
	.byte	W01
	.byte		N08   , Dn4 , v100
	.byte	W08
	.byte	W01
	.byte		N02   , An3 , v072
	.byte	W02
	.byte	W01
	.byte		N08   , En4 , v100
	.byte	W08
	.byte	W01
	.byte		N02   , An3 , v072
	.byte	W02
	.byte	W01
	.byte		N08   , Gn4 , v100
	.byte	W08
	.byte	W01
	.byte		N02   , Fs4 , v072
	.byte	W02
	.byte	W01
	.byte		N08   , En4 , v100
	.byte	W08
	.byte	W01
	.byte		N02   , An3 , v072
	.byte	W02
	.byte	W01
	.byte		N08   , Bn3 , v100
	.byte	W08
	.byte	W01
	.byte		N02   , Gn3 , v072
	.byte	W02
	.byte	W01
	.byte		N08   , An3 , v100
	.byte	W08
	.byte	W01
	.byte		N02   , Gn3 , v072
	.byte	W02
	.byte	W01
	.byte		N09   , Fs3 , v100
	.byte	W09
	.byte		N02   , Gn3 
	.byte	W01
	.byte	W01
	.byte	W02
@ 036   ----------------------------------------
	.byte	W08
	.byte		        An3 
	.byte	W02
	.byte	W01
	.byte		N08   , Dn4 
	.byte	W08
	.byte	W01
	.byte		N02   , An3 , v072
	.byte	W02
	.byte	W01
	.byte		N08   , En4 , v100
	.byte	W08
	.byte	W01
	.byte		N02   , An3 , v072
	.byte	W02
	.byte	W01
	.byte		N08   , Gn4 , v100
	.byte	W08
	.byte	W01
	.byte		N02   , Fs4 , v072
	.byte	W02
	.byte	W01
	.byte		N06   , En4 , v100
	.byte	W06
	.byte	W42
	.byte	W01
@ 037   ----------------------------------------
	.byte	W96
@ 038   ----------------------------------------
	.byte	W96
@ 039   ----------------------------------------
	.byte	W96
@ 040   ----------------------------------------
	.byte	W96
@ 041   ----------------------------------------
	.byte		N03   , An4 , v108
	.byte	W03
	.byte	W09
	.byte		N03   
	.byte	W03
	.byte	W09
	.byte		N03   
	.byte	W03
	.byte	W09
	.byte		N03   
	.byte	W03
	.byte	W09
	.byte		N11   , An4 , v112
	.byte	W11
	.byte	W01
	.byte		N03   , Gn4 , v108
	.byte	W03
	.byte	W05
	.byte		        Fs4 , v112
	.byte	W03
	.byte	W01
	.byte		N08   , En4 , v120
	.byte	W08
	.byte	W04
	.byte		N03   , Fs4 , v104
	.byte	W03
	.byte	W05
	.byte		        Gn4 , v108
	.byte	W03
	.byte	W01
@ 042   ----------------------------------------
	.byte		        An4 
	.byte	W03
	.byte	W09
	.byte		        Dn5 , v127
	.byte	W03
	.byte	W09
	.byte		N08   , An4 , v108
	.byte	W08
	.byte	W04
	.byte		N03   , Gn4 , v116
	.byte	W03
	.byte	W05
	.byte		        Fs4 , v112
	.byte	W03
	.byte	W01
	.byte		N24   , En4 , v120
	.byte	W24
	.byte	W12
	.byte		N03   , Dn4 , v108
	.byte	W03
	.byte	W05
	.byte		        En4 
	.byte	W03
	.byte	W01
@ 043   ----------------------------------------
	.byte	FINE

@**************** Track 3 (Midi-Chn.3) ****************@

treasuretown_3:
	.byte	KEYSH , treasuretown_key-12
@ 000   ----------------------------------------
	.byte	W24
@ 001   ----------------------------------------
	.byte		VOICE , 110
	.byte		VOL   , 95*treasuretown_mvl/mxv
	.byte		PAN   , c_v+0
	.byte	W96
@ 002   ----------------------------------------
	.byte	W96
@ 003   ----------------------------------------
	.byte	W96
@ 004   ----------------------------------------
	.byte	W96
@ 005   ----------------------------------------
	.byte	W09
	.byte		N02   , An3 , v100
	.byte	W02
	.byte	W01
	.byte		N08   , Dn4 
	.byte	W08
	.byte	W01
	.byte		N02   , An3 , v080
	.byte	W02
	.byte	W01
	.byte		N08   , En4 , v100
	.byte	W08
	.byte	W01
	.byte		N02   , An3 , v080
	.byte	W02
	.byte	W01
	.byte		N08   , Gn4 , v100
	.byte	W08
	.byte	W01
	.byte		N02   , Fs4 , v080
	.byte	W02
	.byte	W01
	.byte		N08   , En4 , v100
	.byte	W08
	.byte	W01
	.byte		N02   , An3 , v080
	.byte	W02
	.byte	W01
	.byte		N08   , Bn3 , v100
	.byte	W08
	.byte	W01
	.byte		N02   , Gn3 , v080
	.byte	W02
	.byte	W01
	.byte		N08   , An3 , v100
	.byte	W08
	.byte	W01
	.byte		N02   , Gn3 , v080
	.byte	W02
	.byte	W01
	.byte		N09   , Fs3 , v100
	.byte	W09
	.byte		N02   , Gn3 
	.byte	W02
	.byte	W01
@ 006   ----------------------------------------
	.byte	W09
	.byte		        An3 
	.byte	W02
	.byte	W01
	.byte		N08   , Dn4 
	.byte	W08
	.byte	W01
	.byte		N02   , An3 , v080
	.byte	W02
	.byte	W01
	.byte		N08   , En4 , v100
	.byte	W08
	.byte	W01
	.byte		N02   , An3 , v080
	.byte	W02
	.byte	W01
	.byte		N08   , Gn4 , v100
	.byte	W08
	.byte	W01
	.byte		N02   , Fs4 , v080
	.byte	W02
	.byte	W01
	.byte		N08   , En4 , v100
	.byte	W08
	.byte	W01
	.byte		N02   , An3 , v080
	.byte	W02
	.byte	W01
	.byte		N08   , Bn3 , v100
	.byte	W08
	.byte	W01
	.byte		N02   , Gn3 , v080
	.byte	W02
	.byte	W01
	.byte		N11   , An3 , v100
	.byte	W11
	.byte	W01
	.byte		N09   , Fs3 
	.byte	W09
	.byte		N02   , Gn3 
	.byte	W02
	.byte	W01
@ 007   ----------------------------------------
	.byte	W09
	.byte		        An3 
	.byte	W02
	.byte	W01
	.byte		N08   , Dn4 
	.byte	W08
	.byte	W01
	.byte		N02   , An3 , v080
	.byte	W02
	.byte	W01
	.byte		N08   , En4 , v100
	.byte	W08
	.byte	W01
	.byte		N02   , An3 , v080
	.byte	W02
	.byte	W01
	.byte		N08   , Gn4 , v100
	.byte	W08
	.byte	W01
	.byte		N02   , Fs4 , v080
	.byte	W02
	.byte	W01
	.byte		N08   , En4 , v100
	.byte	W08
	.byte	W01
	.byte		N02   , An3 , v080
	.byte	W02
	.byte	W01
	.byte		N08   , Bn3 , v100
	.byte	W08
	.byte	W01
	.byte		N02   , Gn3 , v080
	.byte	W02
	.byte	W01
	.byte		N08   , An3 , v100
	.byte	W08
	.byte	W01
	.byte		N02   , Gn3 , v080
	.byte	W02
	.byte	W01
	.byte		N09   , Fs3 , v100
	.byte	W09
	.byte		N02   , Gn3 
	.byte	W02
	.byte	W01
@ 008   ----------------------------------------
	.byte	W09
	.byte		        An3 
	.byte	W02
	.byte	W01
	.byte		N08   , Dn4 
	.byte	W08
	.byte	W01
	.byte		N02   , An3 , v080
	.byte	W02
	.byte	W01
	.byte		N08   , En4 , v100
	.byte	W08
	.byte	W01
	.byte		N02   , An3 , v080
	.byte	W02
	.byte	W01
	.byte		N08   , Gn4 , v100
	.byte	W08
	.byte	W01
	.byte		N02   , Fs4 , v080
	.byte	W02
	.byte	W01
	.byte		N06   , En4 , v100
	.byte	W06
	.byte	W42
@ 009   ----------------------------------------
	.byte	W96
@ 010   ----------------------------------------
	.byte	W96
@ 011   ----------------------------------------
	.byte	W96
@ 012   ----------------------------------------
	.byte	W96
@ 013   ----------------------------------------
	.byte	W96
@ 014   ----------------------------------------
	.byte	W96
@ 015   ----------------------------------------
treasuretown_3_015:
	.byte	W14
	.byte		VOICE , 110
	.byte	W01
	.byte		VOL   , 95*treasuretown_mvl/mxv
	.byte		PAN   , c_v+0
	.byte	W80
	.byte	W01
	.byte	PEND
@ 016   ----------------------------------------
treasuretown_3_016:
	.byte	W80
	.byte	W02
	.byte		N03   , Cs3 , v060
	.byte	W02
	.byte		N08   , Dn3 , v100
	.byte	W02
	.byte	PEND
	.byte	W06
	.byte		N03   , Cs3 , v108
	.byte	W03
	.byte	W01
@ 017   ----------------------------------------
	.byte		N11   , Bn2 , v100
	.byte	W11
	.byte	W01
	.byte		N07   , Dn3 
	.byte	W07
	.byte	W01
	.byte		N03   , Cs3 , v044
	.byte	W03
	.byte	W01
	.byte		N11   , Dn3 , v100
	.byte	W11
	.byte	W01
	.byte		        Bn3 , v120
	.byte	W10
	.byte		N03   , Gn3 , v048
	.byte	W01
	.byte	W01
	.byte		N24   , An3 , v100
	.byte	W02
	.byte	W22
	.byte		N23   , Fs3 
	.byte	W22
	.byte		N03   , An3 , v052
	.byte	W02
@ 018   ----------------------------------------
	.byte		N11   , Gn3 , v096
	.byte	W02
	.byte	W09
	.byte	W01
	.byte		        Fs3 , v100
	.byte	W10
	.byte		N03   , Dn3 , v076
	.byte	W01
	.byte	W01
	.byte		N11   , En3 , v108
	.byte	W02
	.byte	W09
	.byte	W01
	.byte		N07   , Dn3 
	.byte	W07
	.byte	W01
	.byte		N03   , En3 , v088
	.byte	W02
	.byte		        An3 , v060
	.byte	W01
	.byte	W01
	.byte		N23   , Fs3 , v108
	.byte	W02
	.byte	W21
	.byte	W24
	.byte	W01
@ 019   ----------------------------------------
	.byte	W96
@ 020   ----------------------------------------
	.byte	W96
@ 021   ----------------------------------------
	.byte	W08
	.byte		N02   , An3 , v088
	.byte	W02
	.byte	W01
	.byte		N08   , Dn4 
	.byte	W08
	.byte	W01
	.byte		N02   , An3 , v056
	.byte	W02
	.byte	W01
	.byte		N08   , En4 , v088
	.byte	W08
	.byte	W01
	.byte		N02   , An3 , v056
	.byte	W02
	.byte	W01
	.byte		N08   , Gn4 , v088
	.byte	W08
	.byte	W01
	.byte		N02   , Fs4 , v056
	.byte	W02
	.byte	W01
	.byte		N08   , En4 , v088
	.byte	W08
	.byte	W01
	.byte		N02   , An3 , v056
	.byte	W02
	.byte	W01
	.byte		N08   , Bn3 , v088
	.byte	W08
	.byte	W01
	.byte		N02   , Gn3 , v056
	.byte	W02
	.byte	W01
	.byte		N08   , An3 , v088
	.byte	W08
	.byte	W01
	.byte		N02   , Gn3 , v056
	.byte	W02
	.byte	W01
	.byte		N09   , Fs3 , v088
	.byte	W09
	.byte		N02   , Gn3 
	.byte	W02
	.byte	W02
@ 022   ----------------------------------------
	.byte	W08
	.byte		        An3 
	.byte	W02
	.byte	W01
	.byte		N08   , Dn4 
	.byte	W08
	.byte	W01
	.byte		N02   , An3 , v056
	.byte	W02
	.byte	W01
	.byte		N08   , En4 , v088
	.byte	W08
	.byte	W01
	.byte		N02   , An3 , v056
	.byte	W02
	.byte	W01
	.byte		N08   , Gn4 , v088
	.byte	W08
	.byte	W01
	.byte		N02   , Fs4 , v056
	.byte	W02
	.byte	W01
	.byte		N06   , En4 , v088
	.byte	W06
	.byte	W42
	.byte	W01
@ 023   ----------------------------------------
	.byte	W96
@ 024   ----------------------------------------
	.byte	W96
@ 025   ----------------------------------------
	.byte	W96
@ 026   ----------------------------------------
	.byte	PATT
	 .word	treasuretown_3_015
@ 027   ----------------------------------------
	.byte	W96
@ 028   ----------------------------------------
	.byte	W96
@ 029   ----------------------------------------
	.byte	PATT
	 .word	treasuretown_3_015
@ 030   ----------------------------------------
	.byte	PATT
	 .word	treasuretown_3_016
	.byte	W06
	.byte		N03   , Cs3 , v108
	.byte	W03
	.byte	W01
@ 031   ----------------------------------------
	.byte		N11   , Bn2 , v100
	.byte	W11
	.byte	W01
	.byte		N07   , Dn3 
	.byte	W07
	.byte	W01
	.byte		N03   , Cs3 , v044
	.byte	W03
	.byte	W01
	.byte		N11   , Dn3 , v100
	.byte	W11
	.byte	W01
	.byte		        Bn3 , v120
	.byte	W10
	.byte		N03   , Gn3 , v048
	.byte	W01
	.byte	W01
	.byte		N24   , An3 , v100
	.byte	W02
	.byte	W22
	.byte		N23   , Fs3 
	.byte	W22
	.byte		N03   , An3 , v052
	.byte	W02
@ 032   ----------------------------------------
	.byte		N11   , Gn3 , v096
	.byte	W02
	.byte	W09
	.byte	W01
	.byte		        Fs3 , v100
	.byte	W10
	.byte		N03   , Dn3 , v076
	.byte	W01
	.byte	W01
	.byte		N11   , En3 , v108
	.byte	W02
	.byte	W09
	.byte	W01
	.byte		N07   , Dn3 
	.byte	W07
	.byte	W01
	.byte		N03   , En3 , v088
	.byte	W02
	.byte		        An3 , v060
	.byte	W01
	.byte	W01
	.byte		N23   , Fs3 , v108
	.byte	W02
	.byte	W21
	.byte	W24
	.byte	W01
@ 033   ----------------------------------------
	.byte	W96
@ 034   ----------------------------------------
	.byte	W96
@ 035   ----------------------------------------
	.byte	W08
	.byte		N02   , An3 , v088
	.byte	W02
	.byte	W01
	.byte		N08   , Dn4 
	.byte	W08
	.byte	W01
	.byte		N02   , An3 , v056
	.byte	W02
	.byte	W01
	.byte		N08   , En4 , v088
	.byte	W08
	.byte	W01
	.byte		N02   , An3 , v056
	.byte	W02
	.byte	W01
	.byte		N08   , Gn4 , v088
	.byte	W08
	.byte	W01
	.byte		N02   , Fs4 , v056
	.byte	W02
	.byte	W01
	.byte		N08   , En4 , v088
	.byte	W08
	.byte	W01
	.byte		N02   , An3 , v056
	.byte	W02
	.byte	W01
	.byte		N08   , Bn3 , v088
	.byte	W08
	.byte	W01
	.byte		N02   , Gn3 , v056
	.byte	W02
	.byte	W01
	.byte		N08   , An3 , v088
	.byte	W08
	.byte	W01
	.byte		N02   , Gn3 , v056
	.byte	W02
	.byte	W01
	.byte		N09   , Fs3 , v088
	.byte	W09
	.byte		N02   , Gn3 
	.byte	W02
	.byte	W02
@ 036   ----------------------------------------
	.byte	W08
	.byte		        An3 
	.byte	W02
	.byte	W01
	.byte		N08   , Dn4 
	.byte	W08
	.byte	W01
	.byte		N02   , An3 , v056
	.byte	W02
	.byte	W01
	.byte		N08   , En4 , v088
	.byte	W08
	.byte	W01
	.byte		N02   , An3 , v056
	.byte	W02
	.byte	W01
	.byte		N08   , Gn4 , v088
	.byte	W08
	.byte	W01
	.byte		N02   , Fs4 , v056
	.byte	W02
	.byte	W01
	.byte		N06   , En4 , v088
	.byte	W06
	.byte	W42
	.byte	W01
@ 037   ----------------------------------------
	.byte	W96
@ 038   ----------------------------------------
	.byte	W96
@ 039   ----------------------------------------
	.byte	W96
@ 040   ----------------------------------------
	.byte	PATT
	 .word	treasuretown_3_015
@ 041   ----------------------------------------
	.byte	W96
@ 042   ----------------------------------------
	.byte	W96
@ 043   ----------------------------------------
	.byte	FINE

@**************** Track 4 (Midi-Chn.4) ****************@

treasuretown_4:
	.byte	KEYSH , treasuretown_key-12 @+0
@ 000   ----------------------------------------
	.byte	W24
@ 001   ----------------------------------------
	.byte		VOICE , 75
	.byte		VOL   , 50*treasuretown_mvl/mxv @100
	.byte		PAN   , c_v+10
	.byte		BEND  , c_v-61
	.byte		        c_v-51
	.byte		TIE   , An3 , v088
	.byte	W01
	.byte		BEND  , c_v-36
	.byte	W01
	.byte		        c_v-23
	.byte	W01
	.byte		        c_v-12
	.byte	W01
	.byte		        c_v+0
	.byte	W92
@ 002   ----------------------------------------
	.byte	W68
	.byte	W03
	.byte		EOT   
	.byte	W24
	.byte		BEND  , c_v-61
	.byte	W01
@ 003   ----------------------------------------
treasuretown_4_003:
	.byte		BEND  , c_v-51
	.byte		TIE   , An3 , v088
	.byte	W01
	.byte		BEND  , c_v-36
	.byte	W01
	.byte		        c_v-23
	.byte	W01
	.byte		        c_v-12
	.byte	W01
	.byte		        c_v+0
	.byte	W92
	.byte	PEND
@ 004   ----------------------------------------
	.byte	W68
	.byte	W03
	.byte		EOT   
	.byte	W24
	.byte		BEND  , c_v-61
	.byte	W01
@ 005   ----------------------------------------
	.byte	PATT
	 .word	treasuretown_4_003
@ 006   ----------------------------------------
	.byte	W68
	.byte	W03
	.byte		EOT   , An3 
	.byte	W24
	.byte		BEND  , c_v-61
	.byte	W01
@ 007   ----------------------------------------
	.byte		        c_v-51
	.byte		TIE   , An3 , v088
	.byte	W01
	.byte		BEND  , c_v-36
	.byte	W01
	.byte		        c_v-23
	.byte	W01
	.byte		        c_v-12
	.byte	W01
	.byte		        c_v+0
	.byte	W90
	.byte	W01
	.byte		        c_v-61
	.byte	W01
@ 008   ----------------------------------------
	.byte		        c_v-51
	.byte	W01
	.byte		        c_v-36
	.byte	W01
	.byte		        c_v-23
	.byte	W01
	.byte		        c_v-12
	.byte	W01
	.byte		        c_v+0
	.byte	W42
	.byte	W01
	.byte		EOT   
	.byte	W48
	.byte	W01
@ 009   ----------------------------------------
	.byte	W96
@ 010   ----------------------------------------
	.byte	W96
@ 011   ----------------------------------------
	.byte	W96
@ 012   ----------------------------------------
	.byte	W96
@ 013   ----------------------------------------
	.byte	W96
@ 014   ----------------------------------------
	.byte	W96
@ 015   ----------------------------------------
	.byte	W96
@ 016   ----------------------------------------
	.byte	W96
@ 017   ----------------------------------------
	.byte	W96
@ 018   ----------------------------------------
	.byte	W96
@ 019   ----------------------------------------
	.byte	W96
@ 020   ----------------------------------------
treasuretown_4_020:
	.byte	W20
	.byte		VOICE , 75
	.byte	W01
	.byte		VOL   , 100*treasuretown_mvl/mxv
	.byte		PAN   , c_v-15
	.byte	W72
	.byte	W02
	.byte		BEND  , c_v-61
	.byte	W01
	.byte	PEND
@ 021   ----------------------------------------
treasuretown_4_021:
	.byte		BEND  , c_v-51
	.byte		N92   , An3 , v088, gtp3
	.byte	W01
	.byte		BEND  , c_v-36
	.byte	W01
	.byte		        c_v-23
	.byte	W01
	.byte		        c_v-12
	.byte	W01
	.byte		        c_v+0
	.byte	W90
	.byte	W01
	.byte	PEND
	.byte		        c_v-61
	.byte	W01
@ 022   ----------------------------------------
treasuretown_4_022:
	.byte		BEND  , c_v-51
	.byte		N44   , An3 , v088, gtp3
	.byte	W01
	.byte		BEND  , c_v-36
	.byte	W01
	.byte		        c_v-23
	.byte	W01
	.byte		        c_v-12
	.byte	W01
	.byte		        c_v+0
	.byte	W42
	.byte	W01
	.byte	PEND
	.byte	W48
	.byte	W01
@ 023   ----------------------------------------
	.byte	W96
@ 024   ----------------------------------------
	.byte	W96
@ 025   ----------------------------------------
	.byte	W96
@ 026   ----------------------------------------
	.byte	W96
@ 027   ----------------------------------------
	.byte	W96
@ 028   ----------------------------------------
	.byte	W96
@ 029   ----------------------------------------
	.byte	W96
@ 030   ----------------------------------------
	.byte	W96
@ 031   ----------------------------------------
	.byte	W96
@ 032   ----------------------------------------
	.byte	W96
@ 033   ----------------------------------------
	.byte	W96
@ 034   ----------------------------------------
	.byte	PATT
	 .word	treasuretown_4_020
@ 035   ----------------------------------------
	.byte	PATT
	 .word	treasuretown_4_021
	.byte		BEND  , c_v-61
	.byte	W01
@ 036   ----------------------------------------
	.byte	PATT
	 .word	treasuretown_4_022
	.byte	W48
	.byte	W01
@ 037   ----------------------------------------
	.byte	W96
@ 038   ----------------------------------------
	.byte	W96
@ 039   ----------------------------------------
	.byte	W96
@ 040   ----------------------------------------
	.byte	W96
@ 041   ----------------------------------------
	.byte	W96
@ 042   ----------------------------------------
	.byte	W96
@ 043   ----------------------------------------
	.byte	FINE

@**************** Track 5 (Midi-Chn.5) ****************@

treasuretown_5:
	.byte	KEYSH , treasuretown_key-12 @+0
@ 000   ----------------------------------------
	.byte	W24
@ 001   ----------------------------------------
	.byte		VOICE , 75
	.byte		VOL   , 50*treasuretown_mvl/mxv @100
	.byte		PAN   , c_v-10
	.byte		BEND  , c_v-61
	.byte		        c_v-51
	.byte		TIE   , Dn3 , v088
	.byte	W01
	.byte		BEND  , c_v-36
	.byte	W01
	.byte		        c_v-23
	.byte	W01
	.byte		        c_v-12
	.byte	W01
	.byte		        c_v+0
	.byte	W92
@ 002   ----------------------------------------
	.byte	W68
	.byte	W03
	.byte		EOT   
	.byte	W24
	.byte		BEND  , c_v-61
	.byte	W01
@ 003   ----------------------------------------
treasuretown_5_003:
	.byte		BEND  , c_v-51
	.byte		TIE   , Dn3 , v088
	.byte	W01
	.byte		BEND  , c_v-36
	.byte	W01
	.byte		        c_v-23
	.byte	W01
	.byte		        c_v-12
	.byte	W01
	.byte		        c_v+0
	.byte	W92
	.byte	PEND
@ 004   ----------------------------------------
	.byte	W68
	.byte	W03
	.byte		EOT   
	.byte	W24
	.byte		BEND  , c_v-61
	.byte	W01
@ 005   ----------------------------------------
	.byte	PATT
	 .word	treasuretown_5_003
@ 006   ----------------------------------------
	.byte	W68
	.byte	W03
	.byte		EOT   , Dn3 
	.byte	W24
	.byte		BEND  , c_v-61
	.byte	W01
@ 007   ----------------------------------------
	.byte		        c_v-51
	.byte		TIE   , Dn3 , v088
	.byte	W01
	.byte		BEND  , c_v-36
	.byte	W01
	.byte		        c_v-23
	.byte	W01
	.byte		        c_v-12
	.byte	W01
	.byte		        c_v+0
	.byte	W90
	.byte	W01
	.byte		        c_v-61
	.byte	W01
@ 008   ----------------------------------------
	.byte		        c_v-51
	.byte	W01
	.byte		        c_v-36
	.byte	W01
	.byte		        c_v-23
	.byte	W01
	.byte		        c_v-12
	.byte	W01
	.byte		        c_v+0
	.byte	W42
	.byte	W01
	.byte		EOT   
	.byte	W48
	.byte	W01
@ 009   ----------------------------------------
	.byte	W96
@ 010   ----------------------------------------
	.byte	W96
@ 011   ----------------------------------------
	.byte	W96
@ 012   ----------------------------------------
	.byte	W96
@ 013   ----------------------------------------
	.byte	W96
@ 014   ----------------------------------------
	.byte	W96
@ 015   ----------------------------------------
	.byte	W96
@ 016   ----------------------------------------
	.byte	W96
@ 017   ----------------------------------------
	.byte	W96
@ 018   ----------------------------------------
	.byte	W96
@ 019   ----------------------------------------
	.byte	W96
@ 020   ----------------------------------------
treasuretown_5_020:
	.byte	W24
	.byte	W02
	.byte		VOICE , 75
	.byte	W01
	.byte		VOL   , 100*treasuretown_mvl/mxv
	.byte		PAN   , c_v+15
	.byte	W68
	.byte		BEND  , c_v-61
	.byte	W01
	.byte	PEND
@ 021   ----------------------------------------
treasuretown_5_021:
	.byte		BEND  , c_v-51
	.byte		N92   , En4 , v088, gtp3
	.byte	W01
	.byte		BEND  , c_v-36
	.byte	W01
	.byte		        c_v-23
	.byte	W01
	.byte		        c_v-12
	.byte	W01
	.byte		        c_v+0
	.byte	W90
	.byte	W01
	.byte	PEND
	.byte		        c_v-61
	.byte	W01
@ 022   ----------------------------------------
treasuretown_5_022:
	.byte		BEND  , c_v-51
	.byte		N44   , En4 , v088, gtp3
	.byte	W01
	.byte		BEND  , c_v-36
	.byte	W01
	.byte		        c_v-23
	.byte	W01
	.byte		        c_v-12
	.byte	W01
	.byte		        c_v+0
	.byte	W42
	.byte	W01
	.byte	PEND
	.byte	W48
	.byte	W01
@ 023   ----------------------------------------
	.byte	W96
@ 024   ----------------------------------------
	.byte	W96
@ 025   ----------------------------------------
	.byte	W96
@ 026   ----------------------------------------
	.byte	W96
@ 027   ----------------------------------------
	.byte	W96
@ 028   ----------------------------------------
	.byte	W96
@ 029   ----------------------------------------
	.byte	W96
@ 030   ----------------------------------------
	.byte	W96
@ 031   ----------------------------------------
	.byte	W96
@ 032   ----------------------------------------
	.byte	W96
@ 033   ----------------------------------------
	.byte	W96
@ 034   ----------------------------------------
	.byte	PATT
	 .word	treasuretown_5_020
@ 035   ----------------------------------------
	.byte	PATT
	 .word	treasuretown_5_021
	.byte		BEND  , c_v-61
	.byte	W01
@ 036   ----------------------------------------
	.byte	PATT
	 .word	treasuretown_5_022
	.byte	W48
	.byte	W01
@ 037   ----------------------------------------
	.byte	W96
@ 038   ----------------------------------------
	.byte	W96
@ 039   ----------------------------------------
	.byte	W96
@ 040   ----------------------------------------
	.byte	W96
@ 041   ----------------------------------------
	.byte	W96
@ 042   ----------------------------------------
	.byte	W96
@ 043   ----------------------------------------
	.byte	FINE

@**************** Track 6 (Midi-Chn.6) ****************@

treasuretown_6:
	.byte	KEYSH , treasuretown_key+0
@ 000   ----------------------------------------
	.byte	W24
@ 001   ----------------------------------------
	.byte		VOICE , 48
	.byte		VOL   , 110*treasuretown_mvl/mxv
	.byte		PAN   , c_v+0
	.byte	W96
@ 002   ----------------------------------------
	.byte	W96
@ 003   ----------------------------------------
	.byte	W96
@ 004   ----------------------------------------
	.byte	W96
@ 005   ----------------------------------------
	.byte	W96
@ 006   ----------------------------------------
	.byte	W96
@ 007   ----------------------------------------
	.byte	W96
@ 008   ----------------------------------------
	.byte	W96
@ 009   ----------------------------------------
	.byte	W96
@ 010   ----------------------------------------
	.byte	W96
@ 011   ----------------------------------------
	.byte	W96
@ 012   ----------------------------------------
	.byte	W96
@ 013   ----------------------------------------
	.byte	W96
@ 014   ----------------------------------------
	.byte	W96
@ 015   ----------------------------------------
	.byte	W96
@ 016   ----------------------------------------
	.byte		N23   , Bn2 , v092
	.byte	W23
	.byte	W01
	.byte		        Cs3 
	.byte	W23
	.byte	W01
	.byte		        Dn3 
	.byte	W23
	.byte	W24
	.byte	W01
@ 017   ----------------------------------------
treasuretown_6_017:
	.byte		N44   , Gn2 , v088, gtp3
	.byte	W44
	.byte	W03
	.byte	PEND
	.byte	W01
	.byte		        Fs2 , v088, gtp3
	.byte	W44
	.byte	W03
	.byte	W01
@ 018   ----------------------------------------
treasuretown_6_018:
	.byte		N44   , Gn2 , v084, gtp3
	.byte	W44
	.byte	W03
	.byte	PEND
	.byte	W01
	.byte		        Fs2 , v084, gtp2
	.byte	W44
	.byte	W02
	.byte	W02
@ 019   ----------------------------------------
treasuretown_6_019:
	.byte		N12   , Gn2 , v100
	.byte		N12   , Dn3 
	.byte		N12   , Bn3 
	.byte	W12
	.byte	PEND
	.byte	W12
	.byte		        An2 
	.byte		N12   , En3 
	.byte		N12   , Cs4 
	.byte	W12
	.byte	W12
	.byte		N23   , Bn2 , v088
	.byte		N23   
	.byte		N23   , Fs3 
	.byte		N23   , Dn4 
	.byte	W23
	.byte	W01
	.byte		        Fs2 
	.byte	W23
	.byte	W01
@ 020   ----------------------------------------
	.byte		N36   , Gn2 
	.byte	W36
	.byte	W12
	.byte		N11   
	.byte		N11   , Bn3 
	.byte	W11
	.byte	W13
	.byte		        Gs2 
	.byte		N12   , Bn3 
	.byte	W11
	.byte	W01
	.byte	W12
@ 021   ----------------------------------------
	.byte		TIE   , An2 
	.byte	W96
@ 022   ----------------------------------------
	.byte	W48
	.byte	W01
	.byte		EOT   
	.byte	W44
	.byte	W03
@ 023   ----------------------------------------
	.byte	W96
@ 024   ----------------------------------------
	.byte	W96
@ 025   ----------------------------------------
	.byte	W96
@ 026   ----------------------------------------
	.byte	W96
@ 027   ----------------------------------------
	.byte	W96
@ 028   ----------------------------------------
	.byte	W96
@ 029   ----------------------------------------
	.byte	W96
@ 030   ----------------------------------------
	.byte		N23   , Bn2 , v092
	.byte	W23
	.byte	W01
	.byte		        Cs3 
	.byte	W23
	.byte	W01
	.byte		        Dn3 
	.byte	W23
	.byte	W24
	.byte	W01
@ 031   ----------------------------------------
	.byte	PATT
	 .word	treasuretown_6_017
	.byte	W01
	.byte		N44   , Fs2 , v088, gtp3
	.byte	W44
	.byte	W03
	.byte	W01
@ 032   ----------------------------------------
	.byte	PATT
	 .word	treasuretown_6_018
	.byte	W01
	.byte		N44   , Fs2 , v084, gtp2
	.byte	W44
	.byte	W02
	.byte	W02
@ 033   ----------------------------------------
	.byte	PATT
	 .word	treasuretown_6_019
	.byte	W12
	.byte		N12   , An2 , v100
	.byte		N12   , En3 
	.byte		N12   , Cs4 
	.byte	W12
	.byte	W12
	.byte		N23   , Bn2 , v088
	.byte		N23   
	.byte		N23   , Fs3 
	.byte		N23   , Dn4 
	.byte	W23
	.byte	W01
	.byte		        Fs2 
	.byte	W23
	.byte	W01
@ 034   ----------------------------------------
	.byte		N36   , Gn2 
	.byte	W36
	.byte	W12
	.byte		N11   
	.byte		N11   , Bn3 
	.byte	W11
	.byte	W13
	.byte		        Gs2 
	.byte		N12   , Bn3 
	.byte	W11
	.byte	W01
	.byte	W12
@ 035   ----------------------------------------
	.byte		TIE   , An2 
	.byte	W96
@ 036   ----------------------------------------
	.byte	W48
	.byte	W01
	.byte		EOT   
	.byte	W44
	.byte	W03
@ 037   ----------------------------------------
	.byte	W96
@ 038   ----------------------------------------
	.byte	W96
@ 039   ----------------------------------------
	.byte	W96
@ 040   ----------------------------------------
	.byte	W96
@ 041   ----------------------------------------
	.byte	W96
@ 042   ----------------------------------------
	.byte	W96
@ 043   ----------------------------------------
	.byte	FINE

@**************** Track 7 (Midi-Chn.7) ****************@

treasuretown_7:
	.byte	KEYSH , treasuretown_key+0
@ 000   ----------------------------------------
	.byte	W24
@ 001   ----------------------------------------
	.byte		VOICE , 48
	.byte		VOL   , 100*treasuretown_mvl/mxv
	.byte		PAN   , c_v+0
	.byte		TIE   , Dn3 , v096
	.byte	W96
@ 002   ----------------------------------------
	.byte	W68
	.byte	W03
	.byte		EOT   
	.byte	W24
	.byte	W01
@ 003   ----------------------------------------
	.byte		TIE   
	.byte	W96
@ 004   ----------------------------------------
	.byte	W68
	.byte	W03
	.byte		EOT   
	.byte	W24
	.byte	W01
@ 005   ----------------------------------------
	.byte		TIE   
	.byte	W96
@ 006   ----------------------------------------
	.byte	W68
	.byte	W03
	.byte		EOT   
	.byte	W24
	.byte	W01
@ 007   ----------------------------------------
	.byte		TIE   
	.byte	W96
@ 008   ----------------------------------------
	.byte	W44
	.byte	W03
	.byte		EOT   
	.byte	W48
	.byte	W01
@ 009   ----------------------------------------
	.byte	W96
@ 010   ----------------------------------------
	.byte	W96
@ 011   ----------------------------------------
	.byte	W36
	.byte	W02
	.byte		VOICE , 48
	.byte	W01
	.byte		VOL   , 110*treasuretown_mvl/mxv
	.byte		PAN   , c_v-30
	.byte	W56
	.byte	W01
@ 012   ----------------------------------------
	.byte	W96
@ 013   ----------------------------------------
	.byte	W96
@ 014   ----------------------------------------
	.byte	W60
	.byte		N11   , Bn3 , v092
	.byte	W11
	.byte	W01
	.byte		        An3 
	.byte	W11
	.byte	W01
	.byte		        Bn3 
	.byte	W11
	.byte	W01
@ 015   ----------------------------------------
treasuretown_7_015:
	.byte		N44   , An3 , v092, gtp3
	.byte	W44
	.byte	W03
	.byte	PEND
	.byte	W01
	.byte		N23   , An2 
	.byte	W23
	.byte	W01
	.byte		        Cs3 
	.byte	W23
	.byte	W01
@ 016   ----------------------------------------
	.byte		        Dn3 
	.byte	W23
	.byte	W01
	.byte		        En3 
	.byte	W23
	.byte	W01
	.byte		        Fs3 
	.byte	W23
	.byte	W24
	.byte	W01
@ 017   ----------------------------------------
treasuretown_7_017:
	.byte		N44   , Dn3 , v084, gtp3
	.byte	W44
	.byte	W03
	.byte	PEND
	.byte	W01
	.byte		        Dn3 , v084, gtp3
	.byte	W44
	.byte	W03
	.byte	W01
@ 018   ----------------------------------------
	.byte		N23   , Bn2 
	.byte	W23
	.byte	W01
	.byte		        Cs3 
	.byte	W23
	.byte	W01
	.byte		N44   , Dn3 , v084, gtp2
	.byte	W44
	.byte	W02
	.byte	W02
@ 019   ----------------------------------------
	.byte	W72
	.byte		N23   , Dn3 , v088
	.byte	W23
	.byte	W01
@ 020   ----------------------------------------
	.byte		N36   
	.byte	W36
	.byte	W12
	.byte		N11   
	.byte	W11
	.byte	W13
	.byte		N11   
	.byte	W11
	.byte	W13
@ 021   ----------------------------------------
	.byte		TIE   , En3 
	.byte	W96
@ 022   ----------------------------------------
	.byte	W48
	.byte	W01
	.byte		EOT   
	.byte	W44
	.byte	W03
@ 023   ----------------------------------------
	.byte	W96
@ 024   ----------------------------------------
	.byte	W96
@ 025   ----------------------------------------
	.byte	W96
@ 026   ----------------------------------------
	.byte	W96
@ 027   ----------------------------------------
	.byte	W96
@ 028   ----------------------------------------
	.byte	W60
	.byte		N11   , Bn3 , v104
	.byte	W11
	.byte	W01
	.byte		        An3 
	.byte	W11
	.byte	W01
	.byte		        Bn3 
	.byte	W11
	.byte	W01
@ 029   ----------------------------------------
	.byte	PATT
	 .word	treasuretown_7_015
	.byte	W01
	.byte		N23   , An2 , v092
	.byte	W23
	.byte	W01
	.byte		        Cs3 
	.byte	W23
	.byte	W01
@ 030   ----------------------------------------
	.byte		        Dn3 
	.byte	W23
	.byte	W01
	.byte		        En3 
	.byte	W23
	.byte	W01
	.byte		        Fs3 
	.byte	W23
	.byte	W24
	.byte	W01
@ 031   ----------------------------------------
	.byte	PATT
	 .word	treasuretown_7_017
	.byte	W01
	.byte		N44   , Dn3 , v084, gtp3
	.byte	W44
	.byte	W03
	.byte	W01
@ 032   ----------------------------------------
	.byte		N23   , Bn2 
	.byte	W23
	.byte	W01
	.byte		        Cs3 
	.byte	W23
	.byte	W01
	.byte		N44   , Dn3 , v084, gtp2
	.byte	W44
	.byte	W02
	.byte	W02
@ 033   ----------------------------------------
	.byte	W72
	.byte		N23   , Dn3 , v088
	.byte	W23
	.byte	W01
@ 034   ----------------------------------------
	.byte		N36   
	.byte	W36
	.byte	W12
	.byte		N11   
	.byte	W11
	.byte	W13
	.byte		N11   
	.byte	W11
	.byte	W13
@ 035   ----------------------------------------
	.byte		TIE   , En3 
	.byte	W96
@ 036   ----------------------------------------
	.byte	W48
	.byte	W01
	.byte		EOT   
	.byte	W44
	.byte	W03
@ 037   ----------------------------------------
	.byte	W96
@ 038   ----------------------------------------
	.byte	W96
@ 039   ----------------------------------------
	.byte	W96
@ 040   ----------------------------------------
	.byte	W96
@ 041   ----------------------------------------
	.byte	W96
@ 042   ----------------------------------------
	.byte	W60
	.byte		N11   , Bn3 , v104
	.byte	W11
	.byte	W01
	.byte		        An3 
	.byte	W11
	.byte	W01
	.byte		        Bn3 
	.byte	W11
	.byte	W01
@ 043   ----------------------------------------
	.byte	FINE

@**************** Track 8 (Midi-Chn.8) ****************@

treasuretown_8:
	.byte	KEYSH , treasuretown_key+0
@ 000   ----------------------------------------
	.byte	W24
@ 001   ----------------------------------------
	.byte		VOICE , 48
	.byte		VOL   , 100*treasuretown_mvl/mxv
	.byte		PAN   , c_v+0
	.byte		TIE   , An2 , v096
	.byte	W96
@ 002   ----------------------------------------
	.byte	W68
	.byte	W03
	.byte		EOT   
	.byte	W24
	.byte	W01
@ 003   ----------------------------------------
	.byte		TIE   
	.byte	W96
@ 004   ----------------------------------------
	.byte	W68
	.byte	W03
	.byte		EOT   
	.byte	W24
	.byte	W01
@ 005   ----------------------------------------
	.byte		TIE   
	.byte	W96
@ 006   ----------------------------------------
	.byte	W68
	.byte	W03
	.byte		EOT   
	.byte	W24
	.byte	W01
@ 007   ----------------------------------------
	.byte		TIE   
	.byte	W96
@ 008   ----------------------------------------
	.byte	W44
	.byte	W03
	.byte		EOT   
	.byte	W48
	.byte	W01
@ 009   ----------------------------------------
	.byte	W96
@ 010   ----------------------------------------
	.byte	W96
@ 011   ----------------------------------------
	.byte	W42
	.byte		VOICE , 48
	.byte	W01
	.byte		VOL   , 110*treasuretown_mvl/mxv
	.byte		PAN   , c_v+30
	.byte	W52
	.byte	W01
@ 012   ----------------------------------------
	.byte	W60
	.byte		N11   , Dn3 , v092
	.byte	W11
	.byte	W01
	.byte		        Fs3 
	.byte	W11
	.byte	W01
	.byte		        Gn3 
	.byte	W11
	.byte	W01
@ 013   ----------------------------------------
	.byte		N44   , An3 , v092, gtp3
	.byte	W44
	.byte	W03
	.byte	W13
	.byte		N11   
	.byte	W11
	.byte	W01
	.byte		        Dn4 
	.byte	W11
	.byte	W01
	.byte		        Cs4 
	.byte	W11
	.byte	W01
@ 014   ----------------------------------------
	.byte		N56   , An3 , v092, gtp3
	.byte	W56
	.byte	W03
	.byte	W01
	.byte		N11   , Dn4 
	.byte	W11
	.byte	W01
	.byte		        Cs4 
	.byte	W11
	.byte	W01
	.byte		        Dn4 
	.byte	W11
	.byte	W01
@ 015   ----------------------------------------
treasuretown_8_015:
	.byte		N44   , Fs4 , v092, gtp3
	.byte	W44
	.byte	W03
	.byte	PEND
	.byte	W01
	.byte		N23   , Cs4 
	.byte	W23
	.byte	W01
	.byte		        En4 
	.byte	W23
	.byte	W01
@ 016   ----------------------------------------
	.byte		        Bn3 
	.byte	W23
	.byte	W01
	.byte		        Cs4 
	.byte	W23
	.byte	W01
	.byte		        Dn4 
	.byte	W23
	.byte	W24
	.byte	W01
@ 017   ----------------------------------------
treasuretown_8_017:
	.byte		N44   , An3 , v080, gtp3
	.byte	W44
	.byte	W03
	.byte	PEND
	.byte	W01
	.byte		        An3 , v076, gtp3
	.byte	W44
	.byte	W03
	.byte	W01
@ 018   ----------------------------------------
	.byte		N23   , Bn3 , v084
	.byte	W23
	.byte	W01
	.byte		        An3 
	.byte	W23
	.byte	W01
	.byte		N44   , An3 , v084, gtp2
	.byte	W44
	.byte	W02
	.byte	W02
@ 019   ----------------------------------------
	.byte	W72
	.byte		N23   , An3 , v088
	.byte	W23
	.byte	W01
@ 020   ----------------------------------------
	.byte		N36   , Bn3 
	.byte	W36
	.byte	W12
	.byte		N11   , Gn3 
	.byte	W11
	.byte	W13
	.byte		N12   , Gs3 
	.byte	W12
	.byte	W12
@ 021   ----------------------------------------
	.byte		TIE   , An3 
	.byte	W96
@ 022   ----------------------------------------
	.byte	W48
	.byte	W01
	.byte		EOT   
	.byte	W44
	.byte	W03
@ 023   ----------------------------------------
	.byte	W96
@ 024   ----------------------------------------
	.byte	W96
@ 025   ----------------------------------------
	.byte	W96
@ 026   ----------------------------------------
	.byte	W60
	.byte		N11   , Dn3 , v100
	.byte	W11
	.byte	W01
	.byte		        Fs3 
	.byte	W11
	.byte	W01
	.byte		        Gn3 
	.byte	W11
	.byte	W01
@ 027   ----------------------------------------
treasuretown_8_027:
	.byte		N44   , An3 , v100, gtp3
	.byte	W44
	.byte	W03
	.byte	PEND
	.byte	W13
	.byte		N11   
	.byte	W11
	.byte	W01
	.byte		        Dn4 
	.byte	W11
	.byte	W01
	.byte		        Cs4 
	.byte	W11
	.byte	W01
@ 028   ----------------------------------------
treasuretown_8_028:
	.byte		N56   , An3 , v100, gtp3
	.byte	W56
	.byte	W03
	.byte	PEND
	.byte	W01
	.byte		N11   , Dn4 
	.byte	W11
	.byte	W01
	.byte		        Cs4 
	.byte	W11
	.byte	W01
	.byte		        Dn4 
	.byte	W11
	.byte	W01
@ 029   ----------------------------------------
	.byte	PATT
	 .word	treasuretown_8_015
	.byte	W01
	.byte		N23   , Cs4 , v092
	.byte	W23
	.byte	W01
	.byte		        En4 
	.byte	W23
	.byte	W01
@ 030   ----------------------------------------
	.byte		        Bn3 
	.byte	W23
	.byte	W01
	.byte		        Cs4 
	.byte	W23
	.byte	W01
	.byte		        Dn4 
	.byte	W23
	.byte	W24
	.byte	W01
@ 031   ----------------------------------------
	.byte	PATT
	 .word	treasuretown_8_017
	.byte	W01
	.byte		N44   , An3 , v076, gtp3
	.byte	W44
	.byte	W03
	.byte	W01
@ 032   ----------------------------------------
	.byte		N23   , Bn3 , v084
	.byte	W23
	.byte	W01
	.byte		        An3 
	.byte	W23
	.byte	W01
	.byte		N44   , An3 , v084, gtp2
	.byte	W44
	.byte	W02
	.byte	W02
@ 033   ----------------------------------------
	.byte	W72
	.byte		N23   , An3 , v088
	.byte	W23
	.byte	W01
@ 034   ----------------------------------------
	.byte		N36   , Bn3 
	.byte	W36
	.byte	W12
	.byte		N11   , Gn3 
	.byte	W11
	.byte	W13
	.byte		N12   , Gs3 
	.byte	W12
	.byte	W12
@ 035   ----------------------------------------
	.byte		TIE   , An3 
	.byte	W96
@ 036   ----------------------------------------
	.byte	W48
	.byte	W01
	.byte		EOT   
	.byte	W44
	.byte	W03
@ 037   ----------------------------------------
	.byte	W96
@ 038   ----------------------------------------
	.byte	W96
@ 039   ----------------------------------------
	.byte	W96
@ 040   ----------------------------------------
	.byte	W60
	.byte		N11   , Dn3 , v100
	.byte	W11
	.byte	W01
	.byte		        Fs3 
	.byte	W11
	.byte	W01
	.byte		        Gn3 
	.byte	W11
	.byte	W01
@ 041   ----------------------------------------
	.byte	PATT
	 .word	treasuretown_8_027
	.byte	W13
	.byte		N11   , An3 , v100
	.byte	W11
	.byte	W01
	.byte		        Dn4 
	.byte	W11
	.byte	W01
	.byte		        Cs4 
	.byte	W11
	.byte	W01
@ 042   ----------------------------------------
	.byte	PATT
	 .word	treasuretown_8_028
	.byte	W01
	.byte		N11   , Dn4 , v100
	.byte	W11
	.byte	W01
	.byte		        Cs4 
	.byte	W11
	.byte	W01
	.byte		        Dn4 
	.byte	W11
	.byte	W01
@ 043   ----------------------------------------
	.byte	FINE

@**************** Track 9 (Midi-Chn.9) ****************@

treasuretown_9:
	.byte	KEYSH , treasuretown_key+0
@ 000   ----------------------------------------
	.byte	W24
@ 001   ----------------------------------------
	.byte		VOICE , 0
	.byte		VOL   , 110*treasuretown_mvl/mxv
	.byte		PAN   , c_v+0
	.byte	W96
@ 002   ----------------------------------------
	.byte	W96
@ 003   ----------------------------------------
	.byte	W96
@ 004   ----------------------------------------
	.byte	W96
@ 005   ----------------------------------------
	.byte	W96
@ 006   ----------------------------------------
	.byte	W96
@ 007   ----------------------------------------
	.byte	W96
@ 008   ----------------------------------------
	.byte	W96
@ 009   ----------------------------------------
	.byte	W96
@ 010   ----------------------------------------
	.byte	W96
@ 011   ----------------------------------------
	.byte	W96
@ 012   ----------------------------------------
	.byte	W96
@ 013   ----------------------------------------
	.byte	W96
@ 014   ----------------------------------------
	.byte	W96
@ 015   ----------------------------------------
	.byte	W96
@ 016   ----------------------------------------
treasuretown_9_016:
	.byte	W80
	.byte	W02
	.byte		N03   , Cs3 , v032
	.byte	W02
	.byte		N08   , Dn3 , v072
	.byte	W02
	.byte	PEND
	.byte	W06
	.byte		N03   , Cs3 , v080
	.byte	W03
	.byte	W01
@ 017   ----------------------------------------
	.byte		N11   , Bn2 , v072
	.byte	W11
	.byte	W01
	.byte		N07   , Dn3 
	.byte	W07
	.byte	W01
	.byte		N03   , Cs3 , v016
	.byte	W03
	.byte	W01
	.byte		N11   , Dn3 , v072
	.byte	W11
	.byte	W01
	.byte		        Bn3 , v092
	.byte	W10
	.byte		N03   , Gn3 , v020
	.byte	W01
	.byte	W01
	.byte		N24   , An3 , v072
	.byte	W02
	.byte	W22
	.byte		N23   , Fs3 
	.byte	W22
	.byte		N03   , An3 , v024
	.byte	W02
@ 018   ----------------------------------------
	.byte		N11   , Gn3 , v072
	.byte	W02
	.byte	W09
	.byte	W01
	.byte		        Fs3 
	.byte	W10
	.byte		N03   , Dn3 , v048
	.byte	W01
	.byte	W01
	.byte		N11   , En3 , v080
	.byte	W02
	.byte	W09
	.byte	W01
	.byte		N07   , Dn3 
	.byte	W07
	.byte	W01
	.byte		N03   , En3 , v060
	.byte	W02
	.byte		        An3 , v032
	.byte	W01
	.byte	W01
	.byte		N23   , Fs3 , v080
	.byte	W02
	.byte	W21
	.byte	W24
	.byte	W01
@ 019   ----------------------------------------
	.byte	W96
@ 020   ----------------------------------------
	.byte	W96
@ 021   ----------------------------------------
	.byte	W08
	.byte		N02   , An3 , v088
	.byte	W02
	.byte	W01
	.byte		N08   , Dn4 
	.byte	W08
	.byte	W01
	.byte		N02   , An3 , v056
	.byte	W02
	.byte	W01
	.byte		N08   , En4 , v088
	.byte	W08
	.byte	W01
	.byte		N02   , An3 , v056
	.byte	W02
	.byte	W01
	.byte		N08   , Gn4 , v088
	.byte	W08
	.byte	W01
	.byte		N02   , Fs4 , v056
	.byte	W02
	.byte	W01
	.byte		N08   , En4 , v088
	.byte	W08
	.byte	W01
	.byte		N02   , An3 , v056
	.byte	W02
	.byte	W01
	.byte		N08   , Bn3 , v088
	.byte	W08
	.byte	W01
	.byte		N02   , Gn3 , v056
	.byte	W02
	.byte	W01
	.byte		N08   , An3 , v088
	.byte	W08
	.byte	W01
	.byte		N02   , Gn3 , v056
	.byte	W02
	.byte	W01
	.byte		N09   , Fs3 , v088
	.byte	W09
	.byte		N02   , Gn3 
	.byte	W02
	.byte	W02
@ 022   ----------------------------------------
	.byte	W08
	.byte		        An3 
	.byte	W02
	.byte	W01
	.byte		N08   , Dn4 
	.byte	W08
	.byte	W01
	.byte		N02   , An3 , v056
	.byte	W02
	.byte	W01
	.byte		N08   , En4 , v088
	.byte	W08
	.byte	W01
	.byte		N02   , An3 , v056
	.byte	W02
	.byte	W01
	.byte		N08   , Gn4 , v088
	.byte	W08
	.byte	W01
	.byte		N02   , Fs4 , v056
	.byte	W02
	.byte	W01
	.byte		N06   , En4 , v088
	.byte	W06
	.byte	W42
	.byte	W01
@ 023   ----------------------------------------
	.byte	W96
@ 024   ----------------------------------------
	.byte	W96
@ 025   ----------------------------------------
	.byte	W96
@ 026   ----------------------------------------
	.byte	W96
@ 027   ----------------------------------------
	.byte	W96
@ 028   ----------------------------------------
	.byte	W96
@ 029   ----------------------------------------
	.byte	W96
@ 030   ----------------------------------------
	.byte	PATT
	 .word	treasuretown_9_016
	.byte	W06
	.byte		N03   , Cs3 , v080
	.byte	W03
	.byte	W01
@ 031   ----------------------------------------
	.byte		N11   , Bn2 , v072
	.byte	W11
	.byte	W01
	.byte		N07   , Dn3 
	.byte	W07
	.byte	W01
	.byte		N03   , Cs3 , v016
	.byte	W03
	.byte	W01
	.byte		N11   , Dn3 , v072
	.byte	W11
	.byte	W01
	.byte		        Bn3 , v092
	.byte	W10
	.byte		N03   , Gn3 , v020
	.byte	W01
	.byte	W01
	.byte		N24   , An3 , v072
	.byte	W02
	.byte	W22
	.byte		N23   , Fs3 
	.byte	W22
	.byte		N03   , An3 , v024
	.byte	W02
@ 032   ----------------------------------------
	.byte		N11   , Gn3 , v072
	.byte	W02
	.byte	W09
	.byte	W01
	.byte		        Fs3 
	.byte	W10
	.byte		N03   , Dn3 , v048
	.byte	W01
	.byte	W01
	.byte		N11   , En3 , v080
	.byte	W02
	.byte	W09
	.byte	W01
	.byte		N07   , Dn3 
	.byte	W07
	.byte	W01
	.byte		N03   , En3 , v060
	.byte	W02
	.byte		        An3 , v032
	.byte	W01
	.byte	W01
	.byte		N23   , Fs3 , v080
	.byte	W02
	.byte	W21
	.byte	W24
	.byte	W01
@ 033   ----------------------------------------
	.byte	W96
@ 034   ----------------------------------------
	.byte	W96
@ 035   ----------------------------------------
	.byte	W08
	.byte		N02   , An3 , v088
	.byte	W02
	.byte	W01
	.byte		N08   , Dn4 
	.byte	W08
	.byte	W01
	.byte		N02   , An3 , v056
	.byte	W02
	.byte	W01
	.byte		N08   , En4 , v088
	.byte	W08
	.byte	W01
	.byte		N02   , An3 , v056
	.byte	W02
	.byte	W01
	.byte		N08   , Gn4 , v088
	.byte	W08
	.byte	W01
	.byte		N02   , Fs4 , v056
	.byte	W02
	.byte	W01
	.byte		N08   , En4 , v088
	.byte	W08
	.byte	W01
	.byte		N02   , An3 , v056
	.byte	W02
	.byte	W01
	.byte		N08   , Bn3 , v088
	.byte	W08
	.byte	W01
	.byte		N02   , Gn3 , v056
	.byte	W02
	.byte	W01
	.byte		N08   , An3 , v088
	.byte	W08
	.byte	W01
	.byte		N02   , Gn3 , v056
	.byte	W02
	.byte	W01
	.byte		N09   , Fs3 , v088
	.byte	W09
	.byte		N02   , Gn3 
	.byte	W02
	.byte	W02
@ 036   ----------------------------------------
	.byte	W08
	.byte		        An3 
	.byte	W02
	.byte	W01
	.byte		N08   , Dn4 
	.byte	W08
	.byte	W01
	.byte		N02   , An3 , v056
	.byte	W02
	.byte	W01
	.byte		N08   , En4 , v088
	.byte	W08
	.byte	W01
	.byte		N02   , An3 , v056
	.byte	W02
	.byte	W01
	.byte		N08   , Gn4 , v088
	.byte	W08
	.byte	W01
	.byte		N02   , Fs4 , v056
	.byte	W02
	.byte	W01
	.byte		N06   , En4 , v088
	.byte	W06
	.byte	W42
	.byte	W01
@ 037   ----------------------------------------
	.byte	W96
@ 038   ----------------------------------------
	.byte	W96
@ 039   ----------------------------------------
	.byte	W96
@ 040   ----------------------------------------
	.byte	W96
@ 041   ----------------------------------------
	.byte	W96
@ 042   ----------------------------------------
	.byte	W96
@ 043   ----------------------------------------
	.byte	FINE

@**************** Track 10 (Midi-Chn.10) ****************@

treasuretown_10:
	.byte	KEYSH , treasuretown_key+0
@ 000   ----------------------------------------
	.byte	W24
@ 001   ----------------------------------------
	.byte		VOICE , 16
	.byte		VOL   , 127*treasuretown_mvl/mxv @127
	.byte		PAN   , c_v+0
	.byte		N03   , Gs1 , v100
	.byte	W03
	.byte	W05
	.byte		        Gs1 , v032
	.byte	W03
	.byte	W13
	.byte		N21   , Ds1 , v112
	.byte		N03   , Gs1 , v100
	.byte	W03
	.byte	W09
	.byte		N03   
	.byte	W03
	.byte	W05
	.byte		        Gs1 , v052
	.byte	W01
	.byte	W02
	.byte	W01
	.byte		        Gs1 , v100
	.byte	W03
	.byte	W05
	.byte		        Gs1 , v032
	.byte	W03
	.byte	W13
	.byte		N21   , Ds1 , v112
	.byte		N03   , Gs1 , v100
	.byte	W03
	.byte	W09
	.byte		N03   
	.byte	W03
	.byte	W05
	.byte		        Gs1 , v052
	.byte	W01
	.byte	W02
	.byte	W01
@ 002   ----------------------------------------
	.byte		        Gs1 , v100
	.byte	W03
	.byte	W05
	.byte		        Gs1 , v032
	.byte	W03
	.byte	W13
	.byte		N21   , Ds1 , v112
	.byte		N03   , Gs1 , v100
	.byte	W03
	.byte	W09
	.byte		N03   
	.byte	W03
	.byte	W05
	.byte		        Gs1 , v052
	.byte	W01
	.byte	W02
	.byte	W01
	.byte		        Gs1 , v100
	.byte	W03
	.byte	W05
	.byte		        Gs1 , v032
	.byte	W03
	.byte	W13
	.byte		N21   , Ds1 , v112
	.byte		N03   , Gs1 , v100
	.byte	W03
	.byte	W09
	.byte		N03   
	.byte	W03
	.byte	W05
	.byte		        Gs1 , v052
	.byte	W01
	.byte	W02
	.byte	W01
@ 003   ----------------------------------------
	.byte		        Gs1 , v100
	.byte	W03
	.byte	W05
	.byte		        Gs1 , v032
	.byte	W03
	.byte	W13
	.byte		        Ds1 , v112
	.byte		N03   , Gs1 , v100
	.byte	W03
	.byte	W05
	.byte		        Ds1 , v032
	.byte	W03
	.byte	W01
	.byte		        Ds1 , v056
	.byte		N03   , Gs1 , v100
	.byte	W03
	.byte	W05
	.byte		        Ds1 , v032
	.byte		N03   , Gs1 , v052
	.byte	W03
	.byte	W01
	.byte		        Gs1 , v100
	.byte	W03
	.byte	W05
	.byte		        Gs1 , v032
	.byte	W03
	.byte	W13
	.byte		        Ds1 , v112
	.byte		N03   , Gs1 , v100
	.byte	W03
	.byte	W05
	.byte		        Ds1 , v032
	.byte	W03
	.byte	W01
	.byte		        Ds1 , v056
	.byte		N03   , Gs1 , v100
	.byte	W03
	.byte	W05
	.byte		        Ds1 , v032
	.byte		N03   , Gs1 , v052
	.byte	W03
	.byte	W01
@ 004   ----------------------------------------
	.byte		        Gs1 , v100
	.byte	W03
	.byte	W05
	.byte		        Gs1 , v032
	.byte	W03
	.byte	W13
	.byte		        Ds1 , v112
	.byte		N03   , Gs1 , v100
	.byte	W03
	.byte	W05
	.byte		        Ds1 , v032
	.byte	W03
	.byte	W01
	.byte		        Ds1 , v056
	.byte		N03   , Gs1 , v100
	.byte	W03
	.byte	W05
	.byte		        Ds1 , v032
	.byte		N03   , Gs1 , v052
	.byte	W03
	.byte	W01
	.byte		        Gs1 , v100
	.byte	W03
	.byte	W05
	.byte		        Gs1 , v032
	.byte	W03
	.byte	W13
	.byte		        Ds1 , v112
	.byte		N03   , Gs1 , v100
	.byte	W03
	.byte	W05
	.byte		        Ds1 , v032
	.byte	W03
	.byte	W01
	.byte		        Ds1 , v056
	.byte		N03   , Gs1 , v100
	.byte	W03
	.byte	W05
	.byte		        Ds1 , v032
	.byte		N03   , Gs1 , v052
	.byte	W03
	.byte	W01
@ 005   ----------------------------------------
	.byte		        Gs1 , v080
	.byte	W03
	.byte	W05
	.byte		        Gs1 , v032
	.byte	W03
	.byte	W01
	.byte		        Gs1 , v100
	.byte	W03
	.byte	W05
	.byte		        Gs1 , v052
	.byte	W03
	.byte	W01
	.byte		        Ds1 , v112
	.byte		N03   , Gs1 , v080
	.byte	W03
	.byte	W05
	.byte		        Ds1 , v032
	.byte		N03   , Gs1 
	.byte	W03
	.byte	W01
	.byte		        Ds1 , v056
	.byte		N03   , Gs1 , v100
	.byte	W03
	.byte	W05
	.byte		        Ds1 , v032
	.byte		N03   , Gs1 , v052
	.byte	W03
	.byte	W01
	.byte		        Gs1 , v080
	.byte	W03
	.byte	W05
	.byte		        Gs1 , v032
	.byte	W03
	.byte	W01
	.byte		        Gs1 , v100
	.byte	W03
	.byte	W05
	.byte		        Gs1 , v052
	.byte	W03
	.byte	W01
	.byte		        Ds1 , v112
	.byte		N03   , Gs1 , v080
	.byte	W03
	.byte	W05
	.byte		        Ds1 , v032
	.byte		N03   , Gs1 
	.byte	W03
	.byte	W01
	.byte		        Ds1 , v056
	.byte		N03   , Gs1 , v100
	.byte	W03
	.byte	W05
	.byte		        Ds1 , v032
	.byte		N03   , Gs1 , v052
	.byte	W03
	.byte	W01
@ 006   ----------------------------------------
	.byte		        Gs1 , v080
	.byte	W03
	.byte	W05
	.byte		        Gs1 , v032
	.byte	W03
	.byte	W01
	.byte		        Gs1 , v100
	.byte	W03
	.byte	W05
	.byte		        Gs1 , v052
	.byte	W03
	.byte	W01
	.byte		        Ds1 , v112
	.byte		N03   , Gs1 , v080
	.byte	W03
	.byte	W05
	.byte		        Ds1 , v032
	.byte		N03   , Gs1 
	.byte	W03
	.byte	W01
	.byte		        Ds1 , v056
	.byte		N03   , Gs1 , v100
	.byte	W03
	.byte	W05
	.byte		        Ds1 , v032
	.byte		N03   , Gs1 , v052
	.byte	W03
	.byte	W01
	.byte		        Gs1 , v080
	.byte	W03
	.byte	W05
	.byte		        Gs1 , v032
	.byte	W03
	.byte	W01
	.byte		        Gs1 , v100
	.byte	W03
	.byte	W05
	.byte		        Gs1 , v052
	.byte	W03
	.byte	W01
	.byte		        Ds1 , v112
	.byte		N03   , Gs1 , v080
	.byte	W03
	.byte	W05
	.byte		        Ds1 , v032
	.byte		N03   , Gs1 
	.byte	W03
	.byte	W01
	.byte		        Ds1 , v056
	.byte		N03   , Gs1 , v100
	.byte	W03
	.byte	W05
	.byte		        Ds1 , v032
	.byte		N03   , Gs1 , v052
	.byte	W03
	.byte	W01
@ 007   ----------------------------------------
	.byte		        Gs1 , v080
	.byte	W03
	.byte	W05
	.byte		        Gs1 , v032
	.byte	W03
	.byte	W01
	.byte		        Gs1 , v100
	.byte	W03
	.byte	W05
	.byte		        Gs1 , v052
	.byte	W03
	.byte	W01
	.byte		        Ds1 , v112
	.byte		N03   , Gs1 , v080
	.byte	W03
	.byte	W05
	.byte		        Ds1 , v032
	.byte		N03   , Gs1 
	.byte	W03
	.byte	W01
	.byte		        Ds1 , v056
	.byte		N03   , Gs1 , v100
	.byte	W03
	.byte	W05
	.byte		        Ds1 , v032
	.byte		N03   , Gs1 , v052
	.byte	W03
	.byte	W01
	.byte		        Gs1 , v080
	.byte	W03
	.byte	W05
	.byte		        Gs1 , v032
	.byte	W03
	.byte	W01
	.byte		        Gs1 , v100
	.byte	W03
	.byte	W05
	.byte		        Gs1 , v052
	.byte	W03
	.byte	W01
	.byte		        Ds1 , v112
	.byte		N03   , Gs1 , v080
	.byte	W03
	.byte	W05
	.byte		        Ds1 , v032
	.byte		N03   , Gs1 
	.byte	W03
	.byte	W01
	.byte		        Ds1 , v056
	.byte		N03   , Gs1 , v100
	.byte	W03
	.byte	W05
	.byte		        Ds1 , v032
	.byte		N03   , Gs1 , v052
	.byte	W03
	.byte	W01
@ 008   ----------------------------------------
	.byte		        Gs1 , v080
	.byte	W03
	.byte	W05
	.byte		        Gs1 , v032
	.byte	W03
	.byte	W01
	.byte		        Gs1 , v100
	.byte	W03
	.byte	W05
	.byte		        Gs1 , v052
	.byte	W03
	.byte	W01
	.byte		        Ds1 , v112
	.byte		N03   , Gs1 , v080
	.byte	W03
	.byte	W05
	.byte		        Gs1 , v032
	.byte	W03
	.byte	W01
	.byte		        Gs1 , v100
	.byte	W03
	.byte	W05
	.byte		        Gs1 , v052
	.byte	W03
	.byte	W01
	.byte		        Gs1 , v080
	.byte	W03
	.byte	W09
	.byte		        Ds1 , v112
	.byte		N03   , Gs1 , v080
	.byte	W03
	.byte	W09
	.byte		        Ds1 , v112
	.byte		N03   , Gs1 , v100
	.byte	W03
	.byte	W21
@ 009   ----------------------------------------
treasuretown_10_009:
	.byte		N03   , Gs1 , v080
	.byte		N08   , En3 
	.byte	W03
	.byte	PEND
	.byte	W05
	.byte		N03   , Gs1 , v032
	.byte	W03
	.byte	W01
	.byte		        Gs1 , v100
	.byte	W03
	.byte	W05
	.byte		        Gs1 , v052
	.byte	W03
	.byte	W01
	.byte		        Ds1 , v112
	.byte		N03   , Gs1 , v080
	.byte		N08   , Ds3 
	.byte	W03
	.byte	W05
	.byte		N03   , Gs1 , v032
	.byte		N03   , Cs3 
	.byte	W03
	.byte	W01
	.byte		        Gs1 , v100
	.byte		N03   , Dn3 
	.byte	W03
	.byte	W05
	.byte		        Gs1 , v052
	.byte	W03
	.byte	W01
	.byte		        Gs1 , v080
	.byte		N08   , En3 , v092
	.byte	W03
	.byte	W05
	.byte		N03   , Gs1 , v032
	.byte	W03
	.byte	W01
	.byte		        Gs1 , v100
	.byte		N07   , Ds3 , v076
	.byte	W03
	.byte	W04
	.byte	W01
	.byte		N03   , Gs1 , v052
	.byte		N03   , Dn3 , v100
	.byte	W03
	.byte	W01
	.byte		        Ds1 , v112
	.byte		N03   , Gs1 , v080
	.byte		N07   , Ds3 , v076
	.byte	W03
	.byte	W04
	.byte	W01
	.byte		N03   , Gs1 , v032
	.byte	W03
	.byte	W01
	.byte		        Gs1 , v100
	.byte		N03   , Dn3 
	.byte	W03
	.byte	W05
	.byte		        Gs1 , v052
	.byte	W03
	.byte	W01
@ 010   ----------------------------------------
	.byte	PATT
	 .word	treasuretown_10_009
	.byte	W05
	.byte		N03   , Gs1 , v032
	.byte	W03
	.byte	W01
	.byte		        Gs1 , v100
	.byte	W03
	.byte	W05
	.byte		        Gs1 , v052
	.byte	W03
	.byte	W01
	.byte		        Ds1 , v112
	.byte		N03   , Gs1 , v080
	.byte		N08   , Ds3 
	.byte	W03
	.byte	W05
	.byte		N03   , Gs1 , v032
	.byte		N03   , Cs3 
	.byte	W03
	.byte	W01
	.byte		        Gs1 , v100
	.byte		N03   , Dn3 
	.byte	W03
	.byte	W05
	.byte		        Gs1 , v052
	.byte	W03
	.byte	W01
	.byte		        Gs1 , v080
	.byte		N08   , En3 , v092
	.byte	W03
	.byte	W05
	.byte		N03   , Gs1 , v032
	.byte	W03
	.byte	W01
	.byte		        Gs1 , v100
	.byte		N07   , Ds3 , v076
	.byte	W03
	.byte	W04
	.byte	W01
	.byte		N03   , Gs1 , v052
	.byte		N03   , Dn3 , v100
	.byte	W03
	.byte	W01
	.byte		        Ds1 , v112
	.byte		N03   , Gs1 , v080
	.byte		N07   , Ds3 , v076
	.byte	W03
	.byte	W04
	.byte	W01
	.byte		N03   , Gs1 , v032
	.byte	W03
	.byte	W01
	.byte		        Gs1 , v100
	.byte		N03   , Dn3 
	.byte	W03
	.byte	W05
	.byte		        Gs1 , v052
	.byte	W03
	.byte	W01
@ 011   ----------------------------------------
	.byte	PATT
	 .word	treasuretown_10_009
	.byte	W05
	.byte		N03   , Gs1 , v032
	.byte	W03
	.byte	W01
	.byte		        Gs1 , v100
	.byte	W03
	.byte	W05
	.byte		        Gs1 , v052
	.byte	W03
	.byte	W01
	.byte		        Ds1 , v112
	.byte		N03   , Gs1 , v080
	.byte		N08   , Ds3 
	.byte	W03
	.byte	W05
	.byte		N03   , Gs1 , v032
	.byte		N03   , Cs3 
	.byte	W03
	.byte	W01
	.byte		        Gs1 , v100
	.byte		N03   , Dn3 
	.byte	W03
	.byte	W05
	.byte		        Gs1 , v052
	.byte	W03
	.byte	W01
	.byte		        Gs1 , v080
	.byte		N08   , En3 , v092
	.byte	W03
	.byte	W05
	.byte		N03   , Gs1 , v032
	.byte	W03
	.byte	W01
	.byte		        Gs1 , v100
	.byte		N07   , Ds3 , v076
	.byte	W03
	.byte	W04
	.byte	W01
	.byte		N03   , Gs1 , v052
	.byte		N03   , Dn3 , v100
	.byte	W03
	.byte	W01
	.byte		        Ds1 , v112
	.byte		N03   , Gs1 , v080
	.byte		N07   , Ds3 , v076
	.byte	W03
	.byte	W04
	.byte	W01
	.byte		N03   , Gs1 , v032
	.byte	W03
	.byte	W01
	.byte		        Gs1 , v100
	.byte		N03   , Dn3 
	.byte	W03
	.byte	W05
	.byte		        Gs1 , v052
	.byte	W03
	.byte	W01
@ 012   ----------------------------------------
	.byte	PATT
	 .word	treasuretown_10_009
	.byte	W05
	.byte		N03   , Gs1 , v032
	.byte	W03
	.byte	W01
	.byte		        Gs1 , v100
	.byte	W03
	.byte	W05
	.byte		        Gs1 , v052
	.byte	W03
	.byte	W01
	.byte		        Ds1 , v112
	.byte		N03   , Gs1 , v080
	.byte		N08   , Ds3 
	.byte	W03
	.byte	W05
	.byte		N03   , Gs1 , v032
	.byte		N03   , Cs3 
	.byte	W03
	.byte	W01
	.byte		        Gs1 , v100
	.byte		N03   , Dn3 
	.byte	W03
	.byte	W05
	.byte		        Gs1 , v052
	.byte	W03
	.byte	W01
	.byte		        Gs1 , v080
	.byte		N08   , En3 , v092
	.byte	W03
	.byte	W05
	.byte		N03   , Gs1 , v032
	.byte	W03
	.byte	W01
	.byte		        Gs1 , v100
	.byte		N07   , Ds3 , v076
	.byte	W03
	.byte	W04
	.byte	W01
	.byte		N03   , Gs1 , v052
	.byte		N03   , Dn3 , v100
	.byte	W03
	.byte	W01
	.byte		        Ds1 , v112
	.byte		N03   , Gs1 , v080
	.byte		N07   , Ds3 , v076
	.byte	W03
	.byte	W04
	.byte	W01
	.byte		N03   , Gs1 , v032
	.byte	W03
	.byte	W01
	.byte		        Gs1 , v100
	.byte		N03   , Dn3 
	.byte	W03
	.byte	W05
	.byte		        Gs1 , v052
	.byte	W03
	.byte	W01
@ 013   ----------------------------------------
	.byte	PATT
	 .word	treasuretown_10_009
	.byte	W05
	.byte		N03   , Gs1 , v032
	.byte	W03
	.byte	W01
	.byte		        Gs1 , v100
	.byte	W03
	.byte	W05
	.byte		        Gs1 , v052
	.byte	W03
	.byte	W01
	.byte		        Ds1 , v112
	.byte		N03   , Gs1 , v080
	.byte		N08   , Ds3 
	.byte	W03
	.byte	W05
	.byte		N03   , Gs1 , v032
	.byte		N03   , Cs3 
	.byte	W03
	.byte	W01
	.byte		        Gs1 , v100
	.byte		N03   , Dn3 
	.byte	W03
	.byte	W05
	.byte		        Gs1 , v052
	.byte	W03
	.byte	W01
	.byte		        Gs1 , v080
	.byte		N08   , En3 , v092
	.byte	W03
	.byte	W05
	.byte		N03   , Gs1 , v032
	.byte	W03
	.byte	W01
	.byte		        Gs1 , v100
	.byte		N07   , Ds3 , v076
	.byte	W03
	.byte	W04
	.byte	W01
	.byte		N03   , Gs1 , v052
	.byte		N03   , Dn3 , v100
	.byte	W03
	.byte	W01
	.byte		        Ds1 , v112
	.byte		N03   , Gs1 , v080
	.byte		N07   , Ds3 , v076
	.byte	W03
	.byte	W04
	.byte	W01
	.byte		N03   , Gs1 , v032
	.byte	W03
	.byte	W01
	.byte		        Gs1 , v100
	.byte		N03   , Dn3 
	.byte	W03
	.byte	W05
	.byte		        Gs1 , v052
	.byte	W03
	.byte	W01
@ 014   ----------------------------------------
	.byte	PATT
	 .word	treasuretown_10_009
	.byte	W05
	.byte		N03   , Gs1 , v032
	.byte	W03
	.byte	W01
	.byte		        Gs1 , v100
	.byte	W03
	.byte	W05
	.byte		        Gs1 , v052
	.byte	W03
	.byte	W01
	.byte		        Ds1 , v112
	.byte		N03   , Gs1 , v080
	.byte		N08   , Ds3 
	.byte	W03
	.byte	W05
	.byte		N03   , Gs1 , v032
	.byte		N03   , Cs3 
	.byte	W03
	.byte	W01
	.byte		        Gs1 , v100
	.byte		N03   , Dn3 
	.byte	W03
	.byte	W05
	.byte		        Gs1 , v052
	.byte	W03
	.byte	W01
	.byte		        Gs1 , v080
	.byte		N08   , En3 , v092
	.byte	W03
	.byte	W05
	.byte		N03   , Gs1 , v032
	.byte	W03
	.byte	W01
	.byte		        Gs1 , v100
	.byte		N07   , Ds3 , v076
	.byte	W03
	.byte	W04
	.byte	W01
	.byte		N03   , Gs1 , v052
	.byte		N03   , Dn3 , v100
	.byte	W03
	.byte	W01
	.byte		        Ds1 , v112
	.byte		N03   , Gs1 , v080
	.byte		N07   , Ds3 , v076
	.byte	W03
	.byte	W04
	.byte	W01
	.byte		N03   , Gs1 , v032
	.byte	W03
	.byte	W01
	.byte		        Gs1 , v100
	.byte		N03   , Dn3 
	.byte	W03
	.byte	W05
	.byte		        Gs1 , v052
	.byte	W03
	.byte	W01
@ 015   ----------------------------------------
	.byte	PATT
	 .word	treasuretown_10_009
	.byte	W05
	.byte		N03   , Gs1 , v032
	.byte	W03
	.byte	W01
	.byte		        Gs1 , v100
	.byte	W03
	.byte	W05
	.byte		        Gs1 , v052
	.byte	W03
	.byte	W01
	.byte		        Ds1 , v112
	.byte		N03   , Gs1 , v080
	.byte		N08   , Ds3 
	.byte	W03
	.byte	W05
	.byte		N03   , Gs1 , v032
	.byte		N03   , Cs3 
	.byte	W03
	.byte	W01
	.byte		        Gs1 , v100
	.byte		N03   , Dn3 
	.byte	W03
	.byte	W05
	.byte		        Gs1 , v052
	.byte	W03
	.byte	W01
	.byte		        Gs1 , v080
	.byte		N08   , En3 , v092
	.byte	W03
	.byte	W05
	.byte		N03   , Gs1 , v032
	.byte	W03
	.byte	W01
	.byte		        Gs1 , v100
	.byte		N07   , Ds3 , v076
	.byte	W03
	.byte	W04
	.byte	W01
	.byte		N03   , Gs1 , v052
	.byte		N03   , Dn3 , v100
	.byte	W03
	.byte	W01
	.byte		        Ds1 , v112
	.byte		N03   , Gs1 , v080
	.byte		N07   , Ds3 , v076
	.byte	W03
	.byte	W04
	.byte	W01
	.byte		N03   , Gs1 , v032
	.byte	W03
	.byte	W01
	.byte		        Gs1 , v100
	.byte		N03   , Dn3 
	.byte	W03
	.byte	W05
	.byte		        Gs1 , v052
	.byte	W03
	.byte	W01
@ 016   ----------------------------------------
	.byte	PATT
	 .word	treasuretown_10_009
	.byte	W05
	.byte		N03   , Gs1 , v032
	.byte	W03
	.byte	W01
	.byte		        Gs1 , v100
	.byte	W03
	.byte	W05
	.byte		        Gs1 , v052
	.byte		N04   , Cs3 
	.byte	W03
	.byte	W01
	.byte		N03   , Ds1 , v112
	.byte		N03   , Gs1 , v080
	.byte		N08   , En3 
	.byte	W03
	.byte	W05
	.byte		N03   , Gs1 , v032
	.byte		N03   , Cs3 
	.byte	W03
	.byte	W01
	.byte		        Gs1 , v100
	.byte		N03   , Dn3 
	.byte	W03
	.byte	W05
	.byte		        Gs1 , v052
	.byte	W03
	.byte	W01
	.byte		        Gs1 , v080
	.byte		N08   , En3 , v092
	.byte	W03
	.byte	W05
	.byte	W04
	.byte		N03   , Ds1 , v112
	.byte		N03   , Dn3 , v100
	.byte	W03
	.byte	W09
	.byte		        Ds1 , v112
	.byte		N03   , Dn3 , v100
	.byte	W03
	.byte	W21
@ 017   ----------------------------------------
	.byte	W24
	.byte		        Ds1 , v112
	.byte	W03
	.byte	W05
	.byte		        Ds1 , v032
	.byte	W03
	.byte	W01
	.byte		        Ds1 , v056
	.byte	W03
	.byte	W05
	.byte		        Ds1 , v032
	.byte	W03
	.byte	W24
	.byte	W01
	.byte		        Ds1 , v112
	.byte	W03
	.byte	W05
	.byte		        Ds1 , v032
	.byte	W03
	.byte	W01
	.byte		        Ds1 , v056
	.byte	W03
	.byte	W05
	.byte		        Ds1 , v032
	.byte	W03
	.byte	W01
@ 018   ----------------------------------------
	.byte	W24
	.byte		        Ds1 , v112
	.byte	W03
	.byte	W05
	.byte		        Ds1 , v032
	.byte	W03
	.byte	W01
	.byte		        Ds1 , v056
	.byte	W03
	.byte	W05
	.byte		        Ds1 , v032
	.byte	W03
	.byte	W24
	.byte	W01
	.byte		        Ds1 , v112
	.byte	W03
	.byte	W05
	.byte		        Ds1 , v032
	.byte	W03
	.byte	W01
	.byte		        Ds1 , v056
	.byte	W03
	.byte	W05
	.byte		        Ds1 , v032
	.byte	W03
	.byte	W01
@ 019   ----------------------------------------
	.byte	W12
	.byte		        Ds1 , v112
	.byte	W03
	.byte	W21
	.byte		N03   
	.byte	W03
	.byte	W40
	.byte	W01
	.byte		        Ds1 , v032
	.byte	W03
	.byte	W01
	.byte		        Ds1 , v112
	.byte	W03
	.byte	W05
	.byte		        Ds1 , v032
	.byte	W03
	.byte	W01
@ 020   ----------------------------------------
	.byte	W12
	.byte		        Ds1 , v112
	.byte	W03
	.byte	W17
	.byte		        Ds1 , v032
	.byte	W03
	.byte	W01
	.byte		        Ds1 , v112
	.byte	W03
	.byte	W05
	.byte		        Ds1 , v032
	.byte	W03
	.byte	W13
	.byte		        Ds1 , v112
	.byte	W03
	.byte	W17
	.byte		        Ds1 , v032
	.byte	W03
	.byte	W01
	.byte		        Ds1 , v112
	.byte	W03
	.byte	W05
	.byte		        Ds1 , v032
	.byte	W03
	.byte	W01
@ 021   ----------------------------------------
	.byte	W12
	.byte		        Ds1 , v112
	.byte	W03
	.byte	W17
	.byte		        Ds1 , v032
	.byte	W03
	.byte	W01
	.byte		        Ds1 , v112
	.byte	W03
	.byte	W05
	.byte		        Ds1 , v032
	.byte	W03
	.byte	W13
	.byte		        Ds1 , v112
	.byte	W03
	.byte	W17
	.byte		        Ds1 , v032
	.byte	W03
	.byte	W01
	.byte		        Ds1 , v112
	.byte	W03
	.byte	W05
	.byte		        Ds1 , v032
	.byte	W03
	.byte	W01
@ 022   ----------------------------------------
	.byte	W12
	.byte		        Ds1 , v112
	.byte	W03
	.byte	W17
	.byte		        Ds1 , v032
	.byte	W03
	.byte	W01
	.byte		        Ds1 , v112
	.byte	W03
	.byte	W05
	.byte		        Ds1 , v032
	.byte	W03
	.byte	W13
	.byte		        Ds1 , v112
	.byte	W03
	.byte	W09
	.byte		N03   
	.byte	W03
	.byte	W21
@ 023   ----------------------------------------
	.byte	PATT
	 .word	treasuretown_10_009
	.byte	W05
	.byte		N03   , Gs1 , v032
	.byte	W03
	.byte	W01
	.byte		        Gs1 , v100
	.byte	W03
	.byte	W05
	.byte		        Gs1 , v052
	.byte	W03
	.byte	W01
	.byte		        Ds1 , v112
	.byte		N03   , Gs1 , v080
	.byte		N08   , Ds3 
	.byte	W03
	.byte	W05
	.byte		N03   , Gs1 , v032
	.byte		N03   , Cs3 
	.byte	W03
	.byte	W01
	.byte		        Gs1 , v100
	.byte		N03   , Dn3 
	.byte	W03
	.byte	W05
	.byte		        Gs1 , v052
	.byte	W03
	.byte	W01
	.byte		        Gs1 , v080
	.byte		N08   , En3 , v092
	.byte	W03
	.byte	W05
	.byte		N03   , Gs1 , v032
	.byte	W03
	.byte	W01
	.byte		        Gs1 , v100
	.byte		N07   , Ds3 , v076
	.byte	W03
	.byte	W04
	.byte	W01
	.byte		N03   , Gs1 , v052
	.byte		N03   , Dn3 , v100
	.byte	W03
	.byte	W01
	.byte		        Ds1 , v112
	.byte		N03   , Gs1 , v080
	.byte		N07   , Ds3 , v076
	.byte	W03
	.byte	W04
	.byte	W01
	.byte		N03   , Gs1 , v032
	.byte	W03
	.byte	W01
	.byte		        Gs1 , v100
	.byte		N03   , Dn3 
	.byte	W03
	.byte	W05
	.byte		        Gs1 , v052
	.byte	W03
	.byte	W01
@ 024   ----------------------------------------
	.byte	PATT
	 .word	treasuretown_10_009
	.byte	W05
	.byte		N03   , Gs1 , v032
	.byte	W03
	.byte	W01
	.byte		        Gs1 , v100
	.byte	W03
	.byte	W05
	.byte		        Gs1 , v052
	.byte	W03
	.byte	W01
	.byte		        Ds1 , v112
	.byte		N03   , Gs1 , v080
	.byte		N08   , Ds3 
	.byte	W03
	.byte	W05
	.byte		N03   , Gs1 , v032
	.byte		N03   , Cs3 
	.byte	W03
	.byte	W01
	.byte		        Gs1 , v100
	.byte		N03   , Dn3 
	.byte	W03
	.byte	W05
	.byte		        Gs1 , v052
	.byte	W03
	.byte	W01
	.byte		        Gs1 , v080
	.byte		N08   , En3 , v092
	.byte	W03
	.byte	W05
	.byte		N03   , Gs1 , v032
	.byte	W03
	.byte	W01
	.byte		        Gs1 , v100
	.byte		N07   , Ds3 , v076
	.byte	W03
	.byte	W04
	.byte	W01
	.byte		N03   , Gs1 , v052
	.byte		N03   , Dn3 , v100
	.byte	W03
	.byte	W01
	.byte		        Ds1 , v112
	.byte		N03   , Gs1 , v080
	.byte		N07   , Ds3 , v076
	.byte	W03
	.byte	W04
	.byte	W01
	.byte		N03   , Gs1 , v032
	.byte	W03
	.byte	W01
	.byte		        Gs1 , v100
	.byte		N03   , Dn3 
	.byte	W03
	.byte	W05
	.byte		        Gs1 , v052
	.byte	W03
	.byte	W01
@ 025   ----------------------------------------
	.byte	PATT
	 .word	treasuretown_10_009
	.byte	W05
	.byte		N03   , Gs1 , v032
	.byte	W03
	.byte	W01
	.byte		        Gs1 , v100
	.byte	W03
	.byte	W05
	.byte		        Gs1 , v052
	.byte	W03
	.byte	W01
	.byte		        Ds1 , v112
	.byte		N03   , Gs1 , v080
	.byte		N08   , Ds3 
	.byte	W03
	.byte	W05
	.byte		N03   , Gs1 , v032
	.byte		N03   , Cs3 
	.byte	W03
	.byte	W01
	.byte		        Gs1 , v100
	.byte		N03   , Dn3 
	.byte	W03
	.byte	W05
	.byte		        Gs1 , v052
	.byte	W03
	.byte	W01
	.byte		        Gs1 , v080
	.byte		N08   , En3 , v092
	.byte	W03
	.byte	W05
	.byte		N03   , Gs1 , v032
	.byte	W03
	.byte	W01
	.byte		        Gs1 , v100
	.byte		N07   , Ds3 , v076
	.byte	W03
	.byte	W04
	.byte	W01
	.byte		N03   , Gs1 , v052
	.byte		N03   , Dn3 , v100
	.byte	W03
	.byte	W01
	.byte		        Ds1 , v112
	.byte		N03   , Gs1 , v080
	.byte		N07   , Ds3 , v076
	.byte	W03
	.byte	W04
	.byte	W01
	.byte		N03   , Gs1 , v032
	.byte	W03
	.byte	W01
	.byte		        Gs1 , v100
	.byte		N03   , Dn3 
	.byte	W03
	.byte	W05
	.byte		        Gs1 , v052
	.byte	W03
	.byte	W01
@ 026   ----------------------------------------
	.byte	PATT
	 .word	treasuretown_10_009
	.byte	W05
	.byte		N03   , Gs1 , v032
	.byte	W03
	.byte	W01
	.byte		        Gs1 , v100
	.byte	W03
	.byte	W05
	.byte		        Gs1 , v052
	.byte	W03
	.byte	W01
	.byte		        Ds1 , v112
	.byte		N03   , Gs1 , v080
	.byte		N08   , Ds3 
	.byte	W03
	.byte	W05
	.byte		N03   , Gs1 , v032
	.byte		N03   , Cs3 
	.byte	W03
	.byte	W01
	.byte		        Gs1 , v100
	.byte		N03   , Dn3 
	.byte	W03
	.byte	W05
	.byte		        Gs1 , v052
	.byte	W03
	.byte	W01
	.byte		        Gs1 , v080
	.byte		N08   , En3 , v092
	.byte	W03
	.byte	W05
	.byte		N03   , Gs1 , v032
	.byte	W03
	.byte	W01
	.byte		        Gs1 , v100
	.byte		N07   , Ds3 , v076
	.byte	W03
	.byte	W04
	.byte	W01
	.byte		N03   , Gs1 , v052
	.byte		N03   , Dn3 , v100
	.byte	W03
	.byte	W01
	.byte		        Ds1 , v112
	.byte		N03   , Gs1 , v080
	.byte		N07   , Ds3 , v076
	.byte	W03
	.byte	W04
	.byte	W01
	.byte		N03   , Gs1 , v032
	.byte	W03
	.byte	W01
	.byte		        Gs1 , v100
	.byte		N03   , Dn3 
	.byte	W03
	.byte	W05
	.byte		        Gs1 , v052
	.byte	W03
	.byte	W01
@ 027   ----------------------------------------
	.byte	PATT
	 .word	treasuretown_10_009
	.byte	W05
	.byte		N03   , Gs1 , v032
	.byte	W03
	.byte	W01
	.byte		        Gs1 , v100
	.byte	W03
	.byte	W05
	.byte		        Gs1 , v052
	.byte	W03
	.byte	W01
	.byte		        Ds1 , v112
	.byte		N03   , Gs1 , v080
	.byte		N08   , Ds3 
	.byte	W03
	.byte	W05
	.byte		N03   , Gs1 , v032
	.byte		N03   , Cs3 
	.byte	W03
	.byte	W01
	.byte		        Gs1 , v100
	.byte		N03   , Dn3 
	.byte	W03
	.byte	W05
	.byte		        Gs1 , v052
	.byte	W03
	.byte	W01
	.byte		        Gs1 , v080
	.byte		N08   , En3 , v092
	.byte	W03
	.byte	W05
	.byte		N03   , Gs1 , v032
	.byte	W03
	.byte	W01
	.byte		        Gs1 , v100
	.byte		N07   , Ds3 , v076
	.byte	W03
	.byte	W04
	.byte	W01
	.byte		N03   , Gs1 , v052
	.byte		N03   , Dn3 , v100
	.byte	W03
	.byte	W01
	.byte		        Ds1 , v112
	.byte		N03   , Gs1 , v080
	.byte		N07   , Ds3 , v076
	.byte	W03
	.byte	W04
	.byte	W01
	.byte		N03   , Gs1 , v032
	.byte	W03
	.byte	W01
	.byte		        Gs1 , v100
	.byte		N03   , Dn3 
	.byte	W03
	.byte	W05
	.byte		        Gs1 , v052
	.byte	W03
	.byte	W01
@ 028   ----------------------------------------
	.byte	PATT
	 .word	treasuretown_10_009
	.byte	W05
	.byte		N03   , Gs1 , v032
	.byte	W03
	.byte	W01
	.byte		        Gs1 , v100
	.byte	W03
	.byte	W05
	.byte		        Gs1 , v052
	.byte	W03
	.byte	W01
	.byte		        Ds1 , v112
	.byte		N03   , Gs1 , v080
	.byte		N08   , Ds3 
	.byte	W03
	.byte	W05
	.byte		N03   , Gs1 , v032
	.byte		N03   , Cs3 
	.byte	W03
	.byte	W01
	.byte		        Gs1 , v100
	.byte		N03   , Dn3 
	.byte	W03
	.byte	W05
	.byte		        Gs1 , v052
	.byte	W03
	.byte	W01
	.byte		        Gs1 , v080
	.byte		N08   , En3 , v092
	.byte	W03
	.byte	W05
	.byte		N03   , Gs1 , v032
	.byte	W03
	.byte	W01
	.byte		        Gs1 , v100
	.byte		N07   , Ds3 , v076
	.byte	W03
	.byte	W04
	.byte	W01
	.byte		N03   , Gs1 , v052
	.byte		N03   , Dn3 , v100
	.byte	W03
	.byte	W01
	.byte		        Ds1 , v112
	.byte		N03   , Gs1 , v080
	.byte		N07   , Ds3 , v076
	.byte	W03
	.byte	W04
	.byte	W01
	.byte		N03   , Gs1 , v032
	.byte	W03
	.byte	W01
	.byte		        Gs1 , v100
	.byte		N03   , Dn3 
	.byte	W03
	.byte	W05
	.byte		        Gs1 , v052
	.byte	W03
	.byte	W01
@ 029   ----------------------------------------
	.byte	PATT
	 .word	treasuretown_10_009
	.byte	W05
	.byte		N03   , Gs1 , v032
	.byte	W03
	.byte	W01
	.byte		        Gs1 , v100
	.byte	W03
	.byte	W05
	.byte		        Gs1 , v052
	.byte	W03
	.byte	W01
	.byte		        Ds1 , v112
	.byte		N03   , Gs1 , v080
	.byte		N08   , Ds3 
	.byte	W03
	.byte	W05
	.byte		N03   , Gs1 , v032
	.byte		N03   , Cs3 
	.byte	W03
	.byte	W01
	.byte		        Gs1 , v100
	.byte		N03   , Dn3 
	.byte	W03
	.byte	W05
	.byte		        Gs1 , v052
	.byte	W03
	.byte	W01
	.byte		        Gs1 , v080
	.byte		N08   , En3 , v092
	.byte	W03
	.byte	W05
	.byte		N03   , Gs1 , v032
	.byte	W03
	.byte	W01
	.byte		        Gs1 , v100
	.byte		N07   , Ds3 , v076
	.byte	W03
	.byte	W04
	.byte	W01
	.byte		N03   , Gs1 , v052
	.byte		N03   , Dn3 , v100
	.byte	W03
	.byte	W01
	.byte		        Ds1 , v112
	.byte		N03   , Gs1 , v080
	.byte		N07   , Ds3 , v076
	.byte	W03
	.byte	W04
	.byte	W01
	.byte		N03   , Gs1 , v032
	.byte	W03
	.byte	W01
	.byte		        Gs1 , v100
	.byte		N03   , Dn3 
	.byte	W03
	.byte	W05
	.byte		        Gs1 , v052
	.byte	W03
	.byte	W01
@ 030   ----------------------------------------
	.byte	PATT
	 .word	treasuretown_10_009
	.byte	W05
	.byte		N03   , Gs1 , v032
	.byte	W03
	.byte	W01
	.byte		        Gs1 , v100
	.byte	W03
	.byte	W05
	.byte		        Gs1 , v052
	.byte		N04   , Cs3 
	.byte	W03
	.byte	W01
	.byte		N03   , Ds1 , v112
	.byte		N03   , Gs1 , v080
	.byte		N08   , En3 
	.byte	W03
	.byte	W05
	.byte		N03   , Gs1 , v032
	.byte		N03   , Cs3 
	.byte	W03
	.byte	W01
	.byte		        Gs1 , v100
	.byte		N03   , Dn3 
	.byte	W03
	.byte	W05
	.byte		        Gs1 , v052
	.byte	W03
	.byte	W01
	.byte		        Gs1 , v080
	.byte		N08   , En3 , v092
	.byte	W03
	.byte	W05
	.byte	W04
	.byte		N03   , Ds1 , v112
	.byte		N03   , Dn3 , v100
	.byte	W03
	.byte	W09
	.byte		        Ds1 , v112
	.byte		N03   , Dn3 , v100
	.byte	W03
	.byte	W21
@ 031   ----------------------------------------
	.byte	W24
	.byte		        Ds1 , v112
	.byte	W03
	.byte	W05
	.byte		        Ds1 , v032
	.byte	W03
	.byte	W01
	.byte		        Ds1 , v056
	.byte	W03
	.byte	W05
	.byte		        Ds1 , v032
	.byte	W03
	.byte	W24
	.byte	W01
	.byte		        Ds1 , v112
	.byte	W03
	.byte	W05
	.byte		        Ds1 , v032
	.byte	W03
	.byte	W01
	.byte		        Ds1 , v056
	.byte	W03
	.byte	W05
	.byte		        Ds1 , v032
	.byte	W03
	.byte	W01
@ 032   ----------------------------------------
	.byte	W24
	.byte		        Ds1 , v112
	.byte	W03
	.byte	W05
	.byte		        Ds1 , v032
	.byte	W03
	.byte	W01
	.byte		        Ds1 , v056
	.byte	W03
	.byte	W05
	.byte		        Ds1 , v032
	.byte	W03
	.byte	W24
	.byte	W01
	.byte		        Ds1 , v112
	.byte	W03
	.byte	W05
	.byte		        Ds1 , v032
	.byte	W03
	.byte	W01
	.byte		        Ds1 , v056
	.byte	W03
	.byte	W05
	.byte		        Ds1 , v032
	.byte	W03
	.byte	W01
@ 033   ----------------------------------------
	.byte	W12
	.byte		        Ds1 , v112
	.byte	W03
	.byte	W21
	.byte		N03   
	.byte	W03
	.byte	W40
	.byte	W01
	.byte		        Ds1 , v032
	.byte	W03
	.byte	W01
	.byte		        Ds1 , v112
	.byte	W03
	.byte	W05
	.byte		        Ds1 , v032
	.byte	W03
	.byte	W01
@ 034   ----------------------------------------
	.byte	W12
	.byte		        Ds1 , v112
	.byte	W03
	.byte	W17
	.byte		        Ds1 , v032
	.byte	W03
	.byte	W01
	.byte		        Ds1 , v112
	.byte	W03
	.byte	W05
	.byte		        Ds1 , v032
	.byte	W03
	.byte	W13
	.byte		        Ds1 , v112
	.byte	W03
	.byte	W17
	.byte		        Ds1 , v032
	.byte	W03
	.byte	W01
	.byte		        Ds1 , v112
	.byte	W03
	.byte	W05
	.byte		        Ds1 , v032
	.byte	W03
	.byte	W01
@ 035   ----------------------------------------
	.byte	W12
	.byte		        Ds1 , v112
	.byte	W03
	.byte	W17
	.byte		        Ds1 , v032
	.byte	W03
	.byte	W01
	.byte		        Ds1 , v112
	.byte	W03
	.byte	W05
	.byte		        Ds1 , v032
	.byte	W03
	.byte	W13
	.byte		        Ds1 , v112
	.byte	W03
	.byte	W17
	.byte		        Ds1 , v032
	.byte	W03
	.byte	W01
	.byte		        Ds1 , v112
	.byte	W03
	.byte	W05
	.byte		        Ds1 , v032
	.byte	W03
	.byte	W01
@ 036   ----------------------------------------
	.byte	W12
	.byte		        Ds1 , v112
	.byte	W03
	.byte	W17
	.byte		        Ds1 , v032
	.byte	W03
	.byte	W01
	.byte		        Ds1 , v112
	.byte	W03
	.byte	W05
	.byte		        Ds1 , v032
	.byte	W03
	.byte	W13
	.byte		        Ds1 , v112
	.byte	W03
	.byte	W09
	.byte		N03   
	.byte	W03
	.byte	W21
@ 037   ----------------------------------------
	.byte	PATT
	 .word	treasuretown_10_009
	.byte	W05
	.byte		N03   , Gs1 , v032
	.byte	W03
	.byte	W01
	.byte		        Gs1 , v100
	.byte	W03
	.byte	W05
	.byte		        Gs1 , v052
	.byte	W03
	.byte	W01
	.byte		        Ds1 , v112
	.byte		N03   , Gs1 , v080
	.byte		N08   , Ds3 
	.byte	W03
	.byte	W05
	.byte		N03   , Gs1 , v032
	.byte		N03   , Cs3 
	.byte	W03
	.byte	W01
	.byte		        Gs1 , v100
	.byte		N03   , Dn3 
	.byte	W03
	.byte	W05
	.byte		        Gs1 , v052
	.byte	W03
	.byte	W01
	.byte		        Gs1 , v080
	.byte		N08   , En3 , v092
	.byte	W03
	.byte	W05
	.byte		N03   , Gs1 , v032
	.byte	W03
	.byte	W01
	.byte		        Gs1 , v100
	.byte		N07   , Ds3 , v076
	.byte	W03
	.byte	W04
	.byte	W01
	.byte		N03   , Gs1 , v052
	.byte		N03   , Dn3 , v100
	.byte	W03
	.byte	W01
	.byte		        Ds1 , v112
	.byte		N03   , Gs1 , v080
	.byte		N07   , Ds3 , v076
	.byte	W03
	.byte	W04
	.byte	W01
	.byte		N03   , Gs1 , v032
	.byte	W03
	.byte	W01
	.byte		        Gs1 , v100
	.byte		N03   , Dn3 
	.byte	W03
	.byte	W05
	.byte		        Gs1 , v052
	.byte	W03
	.byte	W01
@ 038   ----------------------------------------
	.byte	PATT
	 .word	treasuretown_10_009
	.byte	W05
	.byte		N03   , Gs1 , v032
	.byte	W03
	.byte	W01
	.byte		        Gs1 , v100
	.byte	W03
	.byte	W05
	.byte		        Gs1 , v052
	.byte	W03
	.byte	W01
	.byte		        Ds1 , v112
	.byte		N03   , Gs1 , v080
	.byte		N08   , Ds3 
	.byte	W03
	.byte	W05
	.byte		N03   , Gs1 , v032
	.byte		N03   , Cs3 
	.byte	W03
	.byte	W01
	.byte		        Gs1 , v100
	.byte		N03   , Dn3 
	.byte	W03
	.byte	W05
	.byte		        Gs1 , v052
	.byte	W03
	.byte	W01
	.byte		        Gs1 , v080
	.byte		N08   , En3 , v092
	.byte	W03
	.byte	W05
	.byte		N03   , Gs1 , v032
	.byte	W03
	.byte	W01
	.byte		        Gs1 , v100
	.byte		N07   , Ds3 , v076
	.byte	W03
	.byte	W04
	.byte	W01
	.byte		N03   , Gs1 , v052
	.byte		N03   , Dn3 , v100
	.byte	W03
	.byte	W01
	.byte		        Ds1 , v112
	.byte		N03   , Gs1 , v080
	.byte		N07   , Ds3 , v076
	.byte	W03
	.byte	W04
	.byte	W01
	.byte		N03   , Gs1 , v032
	.byte	W03
	.byte	W01
	.byte		        Gs1 , v100
	.byte		N03   , Dn3 
	.byte	W03
	.byte	W05
	.byte		        Gs1 , v052
	.byte	W03
	.byte	W01
@ 039   ----------------------------------------
	.byte	PATT
	 .word	treasuretown_10_009
	.byte	W05
	.byte		N03   , Gs1 , v032
	.byte	W03
	.byte	W01
	.byte		        Gs1 , v100
	.byte	W03
	.byte	W05
	.byte		        Gs1 , v052
	.byte	W03
	.byte	W01
	.byte		        Ds1 , v112
	.byte		N03   , Gs1 , v080
	.byte		N08   , Ds3 
	.byte	W03
	.byte	W05
	.byte		N03   , Gs1 , v032
	.byte		N03   , Cs3 
	.byte	W03
	.byte	W01
	.byte		        Gs1 , v100
	.byte		N03   , Dn3 
	.byte	W03
	.byte	W05
	.byte		        Gs1 , v052
	.byte	W03
	.byte	W01
	.byte		        Gs1 , v080
	.byte		N08   , En3 , v092
	.byte	W03
	.byte	W05
	.byte		N03   , Gs1 , v032
	.byte	W03
	.byte	W01
	.byte		        Gs1 , v100
	.byte		N07   , Ds3 , v076
	.byte	W03
	.byte	W04
	.byte	W01
	.byte		N03   , Gs1 , v052
	.byte		N03   , Dn3 , v100
	.byte	W03
	.byte	W01
	.byte		        Ds1 , v112
	.byte		N03   , Gs1 , v080
	.byte		N07   , Ds3 , v076
	.byte	W03
	.byte	W04
	.byte	W01
	.byte		N03   , Gs1 , v032
	.byte	W03
	.byte	W01
	.byte		        Gs1 , v100
	.byte		N03   , Dn3 
	.byte	W03
	.byte	W05
	.byte		        Gs1 , v052
	.byte	W03
	.byte	W01
@ 040   ----------------------------------------
	.byte	PATT
	 .word	treasuretown_10_009
	.byte	W05
	.byte		N03   , Gs1 , v032
	.byte	W03
	.byte	W01
	.byte		        Gs1 , v100
	.byte	W03
	.byte	W05
	.byte		        Gs1 , v052
	.byte	W03
	.byte	W01
	.byte		        Ds1 , v112
	.byte		N03   , Gs1 , v080
	.byte		N08   , Ds3 
	.byte	W03
	.byte	W05
	.byte		N03   , Gs1 , v032
	.byte		N03   , Cs3 
	.byte	W03
	.byte	W01
	.byte		        Gs1 , v100
	.byte		N03   , Dn3 
	.byte	W03
	.byte	W05
	.byte		        Gs1 , v052
	.byte	W03
	.byte	W01
	.byte		        Gs1 , v080
	.byte		N08   , En3 , v092
	.byte	W03
	.byte	W05
	.byte		N03   , Gs1 , v032
	.byte	W03
	.byte	W01
	.byte		        Gs1 , v100
	.byte		N07   , Ds3 , v076
	.byte	W03
	.byte	W04
	.byte	W01
	.byte		N03   , Gs1 , v052
	.byte		N03   , Dn3 , v100
	.byte	W03
	.byte	W01
	.byte		        Ds1 , v112
	.byte		N03   , Gs1 , v080
	.byte		N07   , Ds3 , v076
	.byte	W03
	.byte	W04
	.byte	W01
	.byte		N03   , Gs1 , v032
	.byte	W03
	.byte	W01
	.byte		        Gs1 , v100
	.byte		N03   , Dn3 
	.byte	W03
	.byte	W05
	.byte		        Gs1 , v052
	.byte	W03
	.byte	W01
@ 041   ----------------------------------------
	.byte	PATT
	 .word	treasuretown_10_009
	.byte	W05
	.byte		N03   , Gs1 , v032
	.byte	W03
	.byte	W01
	.byte		        Gs1 , v100
	.byte	W03
	.byte	W05
	.byte		        Gs1 , v052
	.byte	W03
	.byte	W01
	.byte		        Ds1 , v112
	.byte		N03   , Gs1 , v080
	.byte		N08   , Ds3 
	.byte	W03
	.byte	W05
	.byte		N03   , Gs1 , v032
	.byte		N03   , Cs3 
	.byte	W03
	.byte	W01
	.byte		        Gs1 , v100
	.byte		N03   , Dn3 
	.byte	W03
	.byte	W05
	.byte		        Gs1 , v052
	.byte	W03
	.byte	W01
	.byte		        Gs1 , v080
	.byte		N08   , En3 , v092
	.byte	W03
	.byte	W05
	.byte		N03   , Gs1 , v032
	.byte	W03
	.byte	W01
	.byte		        Gs1 , v100
	.byte		N07   , Ds3 , v076
	.byte	W03
	.byte	W04
	.byte	W01
	.byte		N03   , Gs1 , v052
	.byte		N03   , Dn3 , v100
	.byte	W03
	.byte	W01
	.byte		        Ds1 , v112
	.byte		N03   , Gs1 , v080
	.byte		N07   , Ds3 , v076
	.byte	W03
	.byte	W04
	.byte	W01
	.byte		N03   , Gs1 , v032
	.byte	W03
	.byte	W01
	.byte		        Gs1 , v100
	.byte		N03   , Dn3 
	.byte	W03
	.byte	W05
	.byte		        Gs1 , v052
	.byte	W03
	.byte	W01
@ 042   ----------------------------------------
	.byte	PATT
	 .word	treasuretown_10_009
	.byte	W05
	.byte		N03   , Gs1 , v032
	.byte	W03
	.byte	W01
	.byte		        Gs1 , v100
	.byte	W03
	.byte	W05
	.byte		        Gs1 , v052
	.byte	W03
	.byte	W01
	.byte		        Ds1 , v112
	.byte		N03   , Gs1 , v080
	.byte		N08   , Ds3 
	.byte	W03
	.byte	W05
	.byte		N03   , Gs1 , v032
	.byte		N03   , Cs3 
	.byte	W03
	.byte	W01
	.byte		        Gs1 , v100
	.byte		N03   , Dn3 
	.byte	W03
	.byte	W05
	.byte		        Gs1 , v052
	.byte	W03
	.byte	W01
	.byte		        Gs1 , v080
	.byte		N08   , En3 , v092
	.byte	W03
	.byte	W05
	.byte		N03   , Gs1 , v032
	.byte	W03
	.byte	W01
	.byte		        Gs1 , v100
	.byte		N07   , Ds3 , v076
	.byte	W03
	.byte	W04
	.byte	W01
	.byte		N03   , Gs1 , v052
	.byte		N03   , Dn3 , v100
	.byte	W03
	.byte	W01
	.byte		        Ds1 , v112
	.byte		N03   , Gs1 , v080
	.byte		N07   , Ds3 , v076
	.byte	W03
	.byte	W04
	.byte	W01
	.byte		N03   , Gs1 , v032
	.byte	W03
	.byte	W01
	.byte		        Gs1 , v100
	.byte		N03   , Dn3 
	.byte	W03
	.byte	W05
	.byte		        Gs1 , v052
	.byte	W03
	.byte	W01
@ 043   ----------------------------------------
	.byte	FINE

@**************** Track 11 (Midi-Chn.11) ****************@

treasuretown_11:
	.byte	KEYSH , treasuretown_key+0
@ 000   ----------------------------------------
	.byte	W24
@ 001   ----------------------------------------
	.byte		VOICE , 25
	.byte		VOL   , 127*treasuretown_mvl/mxv
	.byte		PAN   , c_v-30
	.byte	W96
@ 002   ----------------------------------------
	.byte	W96
@ 003   ----------------------------------------
	.byte	W96
@ 004   ----------------------------------------
	.byte	W92
	.byte	W02
	.byte		N92   , An2 , v052, gtp3
	.byte	W02
@ 005   ----------------------------------------
treasuretown_11_005:
	.byte		N92   , An3 , v076, gtp1
	.byte	W92
	.byte	W01
	.byte	PEND
	.byte	W01
	.byte		N72   , An2 , v052, gtp2
	.byte	W02
@ 006   ----------------------------------------
	.byte		        An3 , v076
	.byte	W72
	.byte		N02   , An2 , v072
	.byte		N02   , An3 , v052
	.byte	W02
	.byte	W10
	.byte		        An2 , v072
	.byte		N02   , An3 , v052
	.byte	W02
	.byte	W08
	.byte		N92   , An2 , v052, gtp3
	.byte	W02
@ 007   ----------------------------------------
	.byte	PATT
	 .word	treasuretown_11_005
	.byte	W01
	.byte		N48   , An2 , v052, gtp3
	.byte	W02
@ 008   ----------------------------------------
	.byte		        An3 , v076, gtp1
	.byte	W48
	.byte	W01
	.byte	W44
	.byte	W03
@ 009   ----------------------------------------
treasuretown_11_009:
	.byte		N07   , Fs2 , v040
	.byte		N07   , Dn3 , v060
	.byte	W07
	.byte	PEND
	.byte	W17
	.byte		N02   , Fs2 , v040
	.byte		N02   , Dn3 , v060
	.byte	W02
	.byte	W10
	.byte		        Fs2 , v040
	.byte		N02   , Dn3 , v060
	.byte	W02
	.byte	W10
	.byte		N07   , Gn2 , v040
	.byte		N07   , Dn3 , v060
	.byte	W07
	.byte	W17
	.byte		N02   , Gn2 , v040
	.byte		N02   , Dn3 , v060
	.byte	W02
	.byte	W10
	.byte		        Gn2 , v040
	.byte		N02   , Dn3 , v060
	.byte	W02
	.byte	W10
@ 010   ----------------------------------------
	.byte	PATT
	 .word	treasuretown_11_009
	.byte	W17
	.byte		N02   , Fs2 , v040
	.byte		N02   , Dn3 , v060
	.byte	W02
	.byte	W10
	.byte		        Fs2 , v040
	.byte		N02   , Dn3 , v060
	.byte	W02
	.byte	W10
	.byte		        En2 , v040
	.byte		N02   , Cs3 , v060
	.byte	W02
	.byte	W22
	.byte		N11   , En2 , v040
	.byte		N11   , Cs3 , v060
	.byte	W11
	.byte	W13
@ 011   ----------------------------------------
	.byte	PATT
	 .word	treasuretown_11_009
	.byte	W17
	.byte		N02   , Fs2 , v040
	.byte		N02   , Dn3 , v060
	.byte	W02
	.byte	W10
	.byte		        Fs2 , v040
	.byte		N02   , Dn3 , v060
	.byte	W02
	.byte	W10
	.byte		N07   , En2 , v040
	.byte		N07   , Cs3 , v060
	.byte	W07
	.byte	W17
	.byte		N11   , En2 , v040
	.byte		N11   , Cs3 , v060
	.byte	W11
	.byte	W13
@ 012   ----------------------------------------
treasuretown_11_012:
	.byte		N07   , Dn2 , v040
	.byte		N07   , Bn2 , v060
	.byte	W07
	.byte	PEND
	.byte	W17
	.byte		        En2 , v040
	.byte		N07   , Cs3 , v060
	.byte	W07
	.byte	W17
	.byte		N02   , Dn2 , v040
	.byte		N02   , An2 , v060
	.byte	W02
	.byte	W10
	.byte		        Cs2 , v040
	.byte		N02   , An2 , v060
	.byte	W02
	.byte	W10
	.byte		N11   , Dn2 , v040
	.byte		N11   , An2 , v060
	.byte	W11
	.byte	W13
@ 013   ----------------------------------------
	.byte	PATT
	 .word	treasuretown_11_009
	.byte	W17
	.byte		N02   , Fs2 , v040
	.byte		N02   , Dn3 , v060
	.byte	W02
	.byte	W10
	.byte		        Fs2 , v040
	.byte		N02   , Dn3 , v060
	.byte	W02
	.byte	W10
	.byte		N07   , Gn2 , v040
	.byte		N07   , Dn3 , v060
	.byte	W07
	.byte	W17
	.byte		N02   , Gn2 , v040
	.byte		N02   , Dn3 , v060
	.byte	W02
	.byte	W10
	.byte		        Gn2 , v040
	.byte		N02   , Dn3 , v060
	.byte	W02
	.byte	W10
@ 014   ----------------------------------------
	.byte	PATT
	 .word	treasuretown_11_009
	.byte	W17
	.byte		N02   , Fs2 , v040
	.byte		N02   , Dn3 , v060
	.byte	W02
	.byte	W10
	.byte		        Fs2 , v040
	.byte		N02   , Dn3 , v060
	.byte	W02
	.byte	W10
	.byte		        En2 , v040
	.byte		N02   , Cs3 , v060
	.byte	W02
	.byte	W22
	.byte		N11   , En2 , v040
	.byte		N11   , Cs3 , v060
	.byte	W11
	.byte	W13
@ 015   ----------------------------------------
	.byte	PATT
	 .word	treasuretown_11_009
	.byte	W17
	.byte		N02   , Fs2 , v040
	.byte		N02   , Dn3 , v060
	.byte	W02
	.byte	W10
	.byte		        Fs2 , v040
	.byte		N02   , Dn3 , v060
	.byte	W02
	.byte	W10
	.byte		N07   , En2 , v040
	.byte		N07   , Cs3 , v060
	.byte	W07
	.byte	W17
	.byte		N11   , En2 , v040
	.byte		N11   , Cs3 , v060
	.byte	W11
	.byte	W13
@ 016   ----------------------------------------
	.byte	PATT
	 .word	treasuretown_11_012
	.byte	W17
	.byte		N07   , En2 , v040
	.byte		N07   , Cs3 , v060
	.byte	W07
	.byte	W17
	.byte		N02   , Dn2 , v040
	.byte		N02   , An2 , v060
	.byte	W02
	.byte	W10
	.byte		        Cs2 , v040
	.byte		N02   , An2 , v060
	.byte	W02
	.byte	W10
	.byte		N11   , Dn2 , v040
	.byte		N11   , An2 , v060
	.byte	W11
	.byte	W13
@ 017   ----------------------------------------
	.byte	W96
@ 018   ----------------------------------------
	.byte	W96
@ 019   ----------------------------------------
	.byte	W96
@ 020   ----------------------------------------
	.byte	W96
@ 021   ----------------------------------------
	.byte	W96
@ 022   ----------------------------------------
	.byte	W96
@ 023   ----------------------------------------
	.byte	PATT
	 .word	treasuretown_11_009
	.byte	W17
	.byte		N02   , Fs2 , v040
	.byte		N02   , Dn3 , v060
	.byte	W02
	.byte	W10
	.byte		        Fs2 , v040
	.byte		N02   , Dn3 , v060
	.byte	W02
	.byte	W10
	.byte		N07   , Gn2 , v040
	.byte		N07   , Dn3 , v060
	.byte	W07
	.byte	W17
	.byte		N02   , Gn2 , v040
	.byte		N02   , Dn3 , v060
	.byte	W02
	.byte	W10
	.byte		        Gn2 , v040
	.byte		N02   , Dn3 , v060
	.byte	W02
	.byte	W10
@ 024   ----------------------------------------
	.byte	PATT
	 .word	treasuretown_11_009
	.byte	W17
	.byte		N02   , Fs2 , v040
	.byte		N02   , Dn3 , v060
	.byte	W02
	.byte	W10
	.byte		        Fs2 , v040
	.byte		N02   , Dn3 , v060
	.byte	W02
	.byte	W10
	.byte		        En2 , v040
	.byte		N02   , Cs3 , v060
	.byte	W02
	.byte	W22
	.byte		N11   , En2 , v040
	.byte		N11   , Cs3 , v060
	.byte	W11
	.byte	W13
@ 025   ----------------------------------------
	.byte	PATT
	 .word	treasuretown_11_009
	.byte	W17
	.byte		N02   , Fs2 , v040
	.byte		N02   , Dn3 , v060
	.byte	W02
	.byte	W10
	.byte		        Fs2 , v040
	.byte		N02   , Dn3 , v060
	.byte	W02
	.byte	W10
	.byte		N07   , En2 , v040
	.byte		N07   , Cs3 , v060
	.byte	W07
	.byte	W17
	.byte		N11   , En2 , v040
	.byte		N11   , Cs3 , v060
	.byte	W11
	.byte	W13
@ 026   ----------------------------------------
	.byte	PATT
	 .word	treasuretown_11_012
	.byte	W17
	.byte		N07   , En2 , v040
	.byte		N07   , Cs3 , v060
	.byte	W07
	.byte	W17
	.byte		N02   , Dn2 , v040
	.byte		N02   , An2 , v060
	.byte	W02
	.byte	W10
	.byte		        Cs2 , v040
	.byte		N02   , An2 , v060
	.byte	W02
	.byte	W10
	.byte		N11   , Dn2 , v040
	.byte		N11   , An2 , v060
	.byte	W11
	.byte	W13
@ 027   ----------------------------------------
	.byte	PATT
	 .word	treasuretown_11_009
	.byte	W17
	.byte		N02   , Fs2 , v040
	.byte		N02   , Dn3 , v060
	.byte	W02
	.byte	W10
	.byte		        Fs2 , v040
	.byte		N02   , Dn3 , v060
	.byte	W02
	.byte	W10
	.byte		N07   , Gn2 , v040
	.byte		N07   , Dn3 , v060
	.byte	W07
	.byte	W17
	.byte		N02   , Gn2 , v040
	.byte		N02   , Dn3 , v060
	.byte	W02
	.byte	W10
	.byte		        Gn2 , v040
	.byte		N02   , Dn3 , v060
	.byte	W02
	.byte	W10
@ 028   ----------------------------------------
	.byte	PATT
	 .word	treasuretown_11_009
	.byte	W17
	.byte		N02   , Fs2 , v040
	.byte		N02   , Dn3 , v060
	.byte	W02
	.byte	W10
	.byte		        Fs2 , v040
	.byte		N02   , Dn3 , v060
	.byte	W02
	.byte	W10
	.byte		        En2 , v040
	.byte		N02   , Cs3 , v060
	.byte	W02
	.byte	W22
	.byte		N11   , En2 , v040
	.byte		N11   , Cs3 , v060
	.byte	W11
	.byte	W13
@ 029   ----------------------------------------
	.byte	PATT
	 .word	treasuretown_11_009
	.byte	W17
	.byte		N02   , Fs2 , v040
	.byte		N02   , Dn3 , v060
	.byte	W02
	.byte	W10
	.byte		        Fs2 , v040
	.byte		N02   , Dn3 , v060
	.byte	W02
	.byte	W10
	.byte		N07   , En2 , v040
	.byte		N07   , Cs3 , v060
	.byte	W07
	.byte	W17
	.byte		N11   , En2 , v040
	.byte		N11   , Cs3 , v060
	.byte	W11
	.byte	W13
@ 030   ----------------------------------------
	.byte	PATT
	 .word	treasuretown_11_012
	.byte	W17
	.byte		N07   , En2 , v040
	.byte		N07   , Cs3 , v060
	.byte	W07
	.byte	W17
	.byte		N02   , Dn2 , v040
	.byte		N02   , An2 , v060
	.byte	W02
	.byte	W10
	.byte		        Cs2 , v040
	.byte		N02   , An2 , v060
	.byte	W02
	.byte	W10
	.byte		N11   , Dn2 , v040
	.byte		N11   , An2 , v060
	.byte	W11
	.byte	W13
@ 031   ----------------------------------------
	.byte	W96
@ 032   ----------------------------------------
	.byte	W96
@ 033   ----------------------------------------
	.byte	W96
@ 034   ----------------------------------------
	.byte	W96
@ 035   ----------------------------------------
	.byte	W96
@ 036   ----------------------------------------
	.byte	W96
@ 037   ----------------------------------------
	.byte	PATT
	 .word	treasuretown_11_009
	.byte	W17
	.byte		N02   , Fs2 , v040
	.byte		N02   , Dn3 , v060
	.byte	W02
	.byte	W10
	.byte		        Fs2 , v040
	.byte		N02   , Dn3 , v060
	.byte	W02
	.byte	W10
	.byte		N07   , Gn2 , v040
	.byte		N07   , Dn3 , v060
	.byte	W07
	.byte	W17
	.byte		N02   , Gn2 , v040
	.byte		N02   , Dn3 , v060
	.byte	W02
	.byte	W10
	.byte		        Gn2 , v040
	.byte		N02   , Dn3 , v060
	.byte	W02
	.byte	W10
@ 038   ----------------------------------------
	.byte	PATT
	 .word	treasuretown_11_009
	.byte	W17
	.byte		N02   , Fs2 , v040
	.byte		N02   , Dn3 , v060
	.byte	W02
	.byte	W10
	.byte		        Fs2 , v040
	.byte		N02   , Dn3 , v060
	.byte	W02
	.byte	W10
	.byte		        En2 , v040
	.byte		N02   , Cs3 , v060
	.byte	W02
	.byte	W22
	.byte		N11   , En2 , v040
	.byte		N11   , Cs3 , v060
	.byte	W11
	.byte	W13
@ 039   ----------------------------------------
	.byte	PATT
	 .word	treasuretown_11_009
	.byte	W17
	.byte		N02   , Fs2 , v040
	.byte		N02   , Dn3 , v060
	.byte	W02
	.byte	W10
	.byte		        Fs2 , v040
	.byte		N02   , Dn3 , v060
	.byte	W02
	.byte	W10
	.byte		N07   , En2 , v040
	.byte		N07   , Cs3 , v060
	.byte	W07
	.byte	W17
	.byte		N11   , En2 , v040
	.byte		N11   , Cs3 , v060
	.byte	W11
	.byte	W13
@ 040   ----------------------------------------
	.byte	PATT
	 .word	treasuretown_11_012
	.byte	W17
	.byte		N07   , En2 , v040
	.byte		N07   , Cs3 , v060
	.byte	W07
	.byte	W17
	.byte		N02   , Dn2 , v040
	.byte		N02   , An2 , v060
	.byte	W02
	.byte	W10
	.byte		        Cs2 , v040
	.byte		N02   , An2 , v060
	.byte	W02
	.byte	W10
	.byte		N11   , Dn2 , v040
	.byte		N11   , An2 , v060
	.byte	W11
	.byte	W13
@ 041   ----------------------------------------
	.byte	PATT
	 .word	treasuretown_11_009
	.byte	W17
	.byte		N02   , Fs2 , v040
	.byte		N02   , Dn3 , v060
	.byte	W02
	.byte	W10
	.byte		        Fs2 , v040
	.byte		N02   , Dn3 , v060
	.byte	W02
	.byte	W10
	.byte		N07   , Gn2 , v040
	.byte		N07   , Dn3 , v060
	.byte	W07
	.byte	W17
	.byte		N02   , Gn2 , v040
	.byte		N02   , Dn3 , v060
	.byte	W02
	.byte	W10
	.byte		        Gn2 , v040
	.byte		N02   , Dn3 , v060
	.byte	W02
	.byte	W10
@ 042   ----------------------------------------
	.byte	PATT
	 .word	treasuretown_11_009
	.byte	W17
	.byte		N02   , Fs2 , v040
	.byte		N02   , Dn3 , v060
	.byte	W02
	.byte	W10
	.byte		        Fs2 , v040
	.byte		N02   , Dn3 , v060
	.byte	W02
	.byte	W10
	.byte		        En2 , v040
	.byte		N02   , Cs3 , v060
	.byte	W02
	.byte	W22
	.byte		N11   , En2 , v040
	.byte		N11   , Cs3 , v060
	.byte	W11
	.byte	W13
@ 043   ----------------------------------------
	.byte	FINE

@**************** Track 12 (Midi-Chn.12) ****************@

treasuretown_12:
	.byte	KEYSH , treasuretown_key+0
@ 000   ----------------------------------------
	.byte	W24
@ 001   ----------------------------------------
	.byte		VOICE , 25
	.byte		VOL   , 127*treasuretown_mvl/mxv
	.byte		PAN   , c_v+30
	.byte	W96
@ 002   ----------------------------------------
	.byte	W96
@ 003   ----------------------------------------
	.byte	W96
@ 004   ----------------------------------------
	.byte	W92
	.byte	W03
	.byte		N92   , Dn3 , v068, gtp2
	.byte	W01
@ 005   ----------------------------------------
	.byte	W01
	.byte		        Dn4 , v088
	.byte	W92
	.byte	W02
	.byte		N72   , Dn3 , v068, gtp1
	.byte	W01
@ 006   ----------------------------------------
	.byte	W01
	.byte		N68   , Dn4 , v088, gtp2
	.byte	W68
	.byte	W02
	.byte	W01
	.byte		N02   , Dn3 , v072
	.byte		N02   , Dn4 , v052
	.byte	W02
	.byte	W10
	.byte		        Dn3 , v072
	.byte		N02   , Dn4 , v052
	.byte	W02
	.byte	W09
	.byte		N92   , Dn3 , v068, gtp2
	.byte	W01
@ 007   ----------------------------------------
	.byte	W01
	.byte		        Dn4 , v088
	.byte	W92
	.byte	W02
	.byte		N48   , Dn3 , v068, gtp2
	.byte	W01
@ 008   ----------------------------------------
	.byte	W01
	.byte		        Dn4 , v088
	.byte	W48
	.byte	W44
	.byte	W03
@ 009   ----------------------------------------
treasuretown_12_009:
	.byte		N07   , An2 , v060
	.byte		N07   , Fs3 , v072
	.byte	W07
	.byte	PEND
	.byte	W17
	.byte		N02   , An2 , v060
	.byte		N02   , Fs3 , v072
	.byte	W02
	.byte	W10
	.byte		        An2 , v060
	.byte		N02   , Fs3 , v072
	.byte	W02
	.byte	W10
	.byte		N07   , Bn2 , v060
	.byte		N07   , Gn3 , v072
	.byte	W07
	.byte	W17
	.byte		N02   , Bn2 , v060
	.byte		N02   , Gn3 , v072
	.byte	W02
	.byte	W10
	.byte		        Bn2 , v060
	.byte		N02   , Gn3 , v072
	.byte	W02
	.byte	W10
@ 010   ----------------------------------------
	.byte	PATT
	 .word	treasuretown_12_009
	.byte	W17
	.byte		N02   , An2 , v060
	.byte		N02   , Fs3 , v072
	.byte	W02
	.byte	W10
	.byte		        An2 , v060
	.byte		N02   , Fs3 , v072
	.byte	W02
	.byte	W10
	.byte		        An2 , v060
	.byte		N02   , En3 , v072
	.byte	W02
	.byte	W22
	.byte		N11   , An2 , v060
	.byte		N11   , En3 , v072
	.byte	W11
	.byte	W13
@ 011   ----------------------------------------
treasuretown_12_011:
	.byte		N07   , Bn2 , v060
	.byte		N07   , Fs3 , v072
	.byte	W07
	.byte	PEND
	.byte	W17
	.byte		N02   , Bn2 , v060
	.byte		N02   , Fs3 , v072
	.byte	W02
	.byte	W10
	.byte		        Bn2 , v060
	.byte		N02   , Fs3 , v072
	.byte	W02
	.byte	W10
	.byte		N07   , An2 , v060
	.byte		N07   , En3 , v072
	.byte	W07
	.byte	W17
	.byte		N11   , An2 , v060
	.byte		N11   , En3 , v072
	.byte	W11
	.byte	W13
@ 012   ----------------------------------------
treasuretown_12_012:
	.byte		N07   , Gn2 , v060
	.byte		N07   , Dn3 , v072
	.byte	W07
	.byte	PEND
	.byte	W17
	.byte		        An2 , v060
	.byte		N07   , En3 , v072
	.byte	W07
	.byte	W17
	.byte		N02   , Fs2 , v060
	.byte		N02   , Dn3 , v072
	.byte	W02
	.byte	W10
	.byte		        En2 , v060
	.byte		N02   , Cs3 , v072
	.byte	W02
	.byte	W10
	.byte		N11   , Fs2 , v060
	.byte		N11   , Dn3 , v072
	.byte	W11
	.byte	W13
@ 013   ----------------------------------------
	.byte	PATT
	 .word	treasuretown_12_009
	.byte	W17
	.byte		N02   , An2 , v060
	.byte		N02   , Fs3 , v072
	.byte	W02
	.byte	W10
	.byte		        An2 , v060
	.byte		N02   , Fs3 , v072
	.byte	W02
	.byte	W10
	.byte		N07   , Bn2 , v060
	.byte		N07   , Gn3 , v072
	.byte	W07
	.byte	W17
	.byte		N02   , Bn2 , v060
	.byte		N02   , Gn3 , v072
	.byte	W02
	.byte	W10
	.byte		        Bn2 , v060
	.byte		N02   , Gn3 , v072
	.byte	W02
	.byte	W10
@ 014   ----------------------------------------
	.byte	PATT
	 .word	treasuretown_12_009
	.byte	W17
	.byte		N02   , An2 , v060
	.byte		N02   , Fs3 , v072
	.byte	W02
	.byte	W10
	.byte		        An2 , v060
	.byte		N02   , Fs3 , v072
	.byte	W02
	.byte	W10
	.byte		        An2 , v060
	.byte		N02   , En3 , v072
	.byte	W02
	.byte	W22
	.byte		N11   , An2 , v060
	.byte		N11   , En3 , v072
	.byte	W11
	.byte	W13
@ 015   ----------------------------------------
	.byte	PATT
	 .word	treasuretown_12_011
	.byte	W17
	.byte		N02   , Bn2 , v060
	.byte		N02   , Fs3 , v072
	.byte	W02
	.byte	W10
	.byte		        Bn2 , v060
	.byte		N02   , Fs3 , v072
	.byte	W02
	.byte	W10
	.byte		N07   , An2 , v060
	.byte		N07   , En3 , v072
	.byte	W07
	.byte	W17
	.byte		N11   , An2 , v060
	.byte		N11   , En3 , v072
	.byte	W11
	.byte	W13
@ 016   ----------------------------------------
	.byte	PATT
	 .word	treasuretown_12_012
	.byte	W17
	.byte		N07   , An2 , v060
	.byte		N07   , En3 , v072
	.byte	W07
	.byte	W17
	.byte		N02   , Fs2 , v060
	.byte		N02   , Dn3 , v072
	.byte	W02
	.byte	W10
	.byte		        En2 , v060
	.byte		N02   , Cs3 , v072
	.byte	W02
	.byte	W10
	.byte		N11   , Fs2 , v060
	.byte		N11   , Dn3 , v072
	.byte	W11
	.byte	W13
@ 017   ----------------------------------------
	.byte	W96
@ 018   ----------------------------------------
	.byte	W96
@ 019   ----------------------------------------
	.byte	W96
@ 020   ----------------------------------------
	.byte	W96
@ 021   ----------------------------------------
	.byte	W96
@ 022   ----------------------------------------
	.byte	W96
@ 023   ----------------------------------------
	.byte	PATT
	 .word	treasuretown_12_009
	.byte	W17
	.byte		N02   , An2 , v060
	.byte		N02   , Fs3 , v072
	.byte	W02
	.byte	W10
	.byte		        An2 , v060
	.byte		N02   , Fs3 , v072
	.byte	W02
	.byte	W10
	.byte		N07   , Bn2 , v060
	.byte		N07   , Gn3 , v072
	.byte	W07
	.byte	W17
	.byte		N02   , Bn2 , v060
	.byte		N02   , Gn3 , v072
	.byte	W02
	.byte	W10
	.byte		        Bn2 , v060
	.byte		N02   , Gn3 , v072
	.byte	W02
	.byte	W10
@ 024   ----------------------------------------
	.byte	PATT
	 .word	treasuretown_12_009
	.byte	W17
	.byte		N02   , An2 , v060
	.byte		N02   , Fs3 , v072
	.byte	W02
	.byte	W10
	.byte		        An2 , v060
	.byte		N02   , Fs3 , v072
	.byte	W02
	.byte	W10
	.byte		        An2 , v060
	.byte		N02   , En3 , v072
	.byte	W02
	.byte	W22
	.byte		N11   , An2 , v060
	.byte		N11   , En3 , v072
	.byte	W11
	.byte	W13
@ 025   ----------------------------------------
	.byte	PATT
	 .word	treasuretown_12_011
	.byte	W17
	.byte		N02   , Bn2 , v060
	.byte		N02   , Fs3 , v072
	.byte	W02
	.byte	W10
	.byte		        Bn2 , v060
	.byte		N02   , Fs3 , v072
	.byte	W02
	.byte	W10
	.byte		N07   , An2 , v060
	.byte		N07   , En3 , v072
	.byte	W07
	.byte	W17
	.byte		N11   , An2 , v060
	.byte		N11   , En3 , v072
	.byte	W11
	.byte	W13
@ 026   ----------------------------------------
	.byte	PATT
	 .word	treasuretown_12_012
	.byte	W17
	.byte		N07   , An2 , v060
	.byte		N07   , En3 , v072
	.byte	W07
	.byte	W17
	.byte		N02   , Fs2 , v060
	.byte		N02   , Dn3 , v072
	.byte	W02
	.byte	W10
	.byte		        En2 , v060
	.byte		N02   , Cs3 , v072
	.byte	W02
	.byte	W10
	.byte		N11   , Fs2 , v060
	.byte		N11   , Dn3 , v072
	.byte	W11
	.byte	W13
@ 027   ----------------------------------------
	.byte	PATT
	 .word	treasuretown_12_009
	.byte	W17
	.byte		N02   , An2 , v060
	.byte		N02   , Fs3 , v072
	.byte	W02
	.byte	W10
	.byte		        An2 , v060
	.byte		N02   , Fs3 , v072
	.byte	W02
	.byte	W10
	.byte		N07   , Bn2 , v060
	.byte		N07   , Gn3 , v072
	.byte	W07
	.byte	W17
	.byte		N02   , Bn2 , v060
	.byte		N02   , Gn3 , v072
	.byte	W02
	.byte	W10
	.byte		        Bn2 , v060
	.byte		N02   , Gn3 , v072
	.byte	W02
	.byte	W10
@ 028   ----------------------------------------
	.byte	PATT
	 .word	treasuretown_12_009
	.byte	W17
	.byte		N02   , An2 , v060
	.byte		N02   , Fs3 , v072
	.byte	W02
	.byte	W10
	.byte		        An2 , v060
	.byte		N02   , Fs3 , v072
	.byte	W02
	.byte	W10
	.byte		        An2 , v060
	.byte		N02   , En3 , v072
	.byte	W02
	.byte	W22
	.byte		N11   , An2 , v060
	.byte		N11   , En3 , v072
	.byte	W11
	.byte	W13
@ 029   ----------------------------------------
	.byte	PATT
	 .word	treasuretown_12_011
	.byte	W17
	.byte		N02   , Bn2 , v060
	.byte		N02   , Fs3 , v072
	.byte	W02
	.byte	W10
	.byte		        Bn2 , v060
	.byte		N02   , Fs3 , v072
	.byte	W02
	.byte	W10
	.byte		N07   , An2 , v060
	.byte		N07   , En3 , v072
	.byte	W07
	.byte	W17
	.byte		N11   , An2 , v060
	.byte		N11   , En3 , v072
	.byte	W11
	.byte	W13
@ 030   ----------------------------------------
	.byte	PATT
	 .word	treasuretown_12_012
	.byte	W17
	.byte		N07   , An2 , v060
	.byte		N07   , En3 , v072
	.byte	W07
	.byte	W17
	.byte		N02   , Fs2 , v060
	.byte		N02   , Dn3 , v072
	.byte	W02
	.byte	W10
	.byte		        En2 , v060
	.byte		N02   , Cs3 , v072
	.byte	W02
	.byte	W10
	.byte		N11   , Fs2 , v060
	.byte		N11   , Dn3 , v072
	.byte	W11
	.byte	W13
@ 031   ----------------------------------------
	.byte	W96
@ 032   ----------------------------------------
	.byte	W96
@ 033   ----------------------------------------
	.byte	W96
@ 034   ----------------------------------------
	.byte	W96
@ 035   ----------------------------------------
	.byte	W96
@ 036   ----------------------------------------
	.byte	W96
@ 037   ----------------------------------------
	.byte	PATT
	 .word	treasuretown_12_009
	.byte	W17
	.byte		N02   , An2 , v060
	.byte		N02   , Fs3 , v072
	.byte	W02
	.byte	W10
	.byte		        An2 , v060
	.byte		N02   , Fs3 , v072
	.byte	W02
	.byte	W10
	.byte		N07   , Bn2 , v060
	.byte		N07   , Gn3 , v072
	.byte	W07
	.byte	W17
	.byte		N02   , Bn2 , v060
	.byte		N02   , Gn3 , v072
	.byte	W02
	.byte	W10
	.byte		        Bn2 , v060
	.byte		N02   , Gn3 , v072
	.byte	W02
	.byte	W10
@ 038   ----------------------------------------
	.byte	PATT
	 .word	treasuretown_12_009
	.byte	W17
	.byte		N02   , An2 , v060
	.byte		N02   , Fs3 , v072
	.byte	W02
	.byte	W10
	.byte		        An2 , v060
	.byte		N02   , Fs3 , v072
	.byte	W02
	.byte	W10
	.byte		        An2 , v060
	.byte		N02   , En3 , v072
	.byte	W02
	.byte	W22
	.byte		N11   , An2 , v060
	.byte		N11   , En3 , v072
	.byte	W11
	.byte	W13
@ 039   ----------------------------------------
	.byte	PATT
	 .word	treasuretown_12_011
	.byte	W17
	.byte		N02   , Bn2 , v060
	.byte		N02   , Fs3 , v072
	.byte	W02
	.byte	W10
	.byte		        Bn2 , v060
	.byte		N02   , Fs3 , v072
	.byte	W02
	.byte	W10
	.byte		N07   , An2 , v060
	.byte		N07   , En3 , v072
	.byte	W07
	.byte	W17
	.byte		N11   , An2 , v060
	.byte		N11   , En3 , v072
	.byte	W11
	.byte	W13
@ 040   ----------------------------------------
	.byte	PATT
	 .word	treasuretown_12_012
	.byte	W17
	.byte		N07   , An2 , v060
	.byte		N07   , En3 , v072
	.byte	W07
	.byte	W17
	.byte		N02   , Fs2 , v060
	.byte		N02   , Dn3 , v072
	.byte	W02
	.byte	W10
	.byte		        En2 , v060
	.byte		N02   , Cs3 , v072
	.byte	W02
	.byte	W10
	.byte		N11   , Fs2 , v060
	.byte		N11   , Dn3 , v072
	.byte	W11
	.byte	W13
@ 041   ----------------------------------------
	.byte	PATT
	 .word	treasuretown_12_009
	.byte	W17
	.byte		N02   , An2 , v060
	.byte		N02   , Fs3 , v072
	.byte	W02
	.byte	W10
	.byte		        An2 , v060
	.byte		N02   , Fs3 , v072
	.byte	W02
	.byte	W10
	.byte		N07   , Bn2 , v060
	.byte		N07   , Gn3 , v072
	.byte	W07
	.byte	W17
	.byte		N02   , Bn2 , v060
	.byte		N02   , Gn3 , v072
	.byte	W02
	.byte	W10
	.byte		        Bn2 , v060
	.byte		N02   , Gn3 , v072
	.byte	W02
	.byte	W10
@ 042   ----------------------------------------
	.byte	PATT
	 .word	treasuretown_12_009
	.byte	W17
	.byte		N02   , An2 , v060
	.byte		N02   , Fs3 , v072
	.byte	W02
	.byte	W10
	.byte		        An2 , v060
	.byte		N02   , Fs3 , v072
	.byte	W02
	.byte	W10
	.byte		        An2 , v060
	.byte		N02   , En3 , v072
	.byte	W02
	.byte	W22
	.byte		N11   , An2 , v060
	.byte		N11   , En3 , v072
	.byte	W11
	.byte	W13
@ 043   ----------------------------------------
	.byte	FINE

@**************** Track 13 (Midi-Chn.13) ****************@

treasuretown_13:
	.byte	KEYSH , treasuretown_key+0
@ 000   ----------------------------------------
	.byte	W24
@ 001   ----------------------------------------
	.byte		VOICE , 110
	.byte		VOL   , 30*treasuretown_mvl/mxv @80
	.byte		PAN   , c_v+30
	.byte	W96
@ 002   ----------------------------------------
	.byte	W96
@ 003   ----------------------------------------
	.byte	W96
@ 004   ----------------------------------------
	.byte	W96
@ 005   ----------------------------------------
	.byte	W96
@ 006   ----------------------------------------
	.byte	W96
@ 007   ----------------------------------------
	.byte	W96
@ 008   ----------------------------------------
	.byte	W96
@ 009   ----------------------------------------
	.byte	W12
	.byte		N05   , Fs3 , v088
	.byte	W05
	.byte	W19
	.byte		N05   
	.byte	W05
	.byte	W19
	.byte		        Gn3 
	.byte	W05
	.byte	W19
	.byte		N05   
	.byte	W05
	.byte	W07
@ 010   ----------------------------------------
	.byte	W12
	.byte		        Fs3 
	.byte	W05
	.byte	W19
	.byte		N05   
	.byte	W05
	.byte	W07
	.byte		N04   , En3 
	.byte	W04
	.byte	W20
	.byte		N15   , En3 , v068
	.byte	W15
	.byte	W09
@ 011   ----------------------------------------
	.byte	W12
	.byte		N05   , Fs3 , v088
	.byte	W05
	.byte	W19
	.byte		N05   
	.byte	W05
	.byte	W19
	.byte		        En3 
	.byte	W05
	.byte	W19
	.byte		N05   
	.byte	W05
	.byte	W07
@ 012   ----------------------------------------
	.byte	W12
	.byte		        Dn3 
	.byte	W05
	.byte	W19
	.byte		        Cs3 
	.byte	W05
	.byte	W07
	.byte		N04   , Dn3 
	.byte	W04
	.byte	W20
	.byte		N15   , Dn3 , v068
	.byte	W15
	.byte	W09
@ 013   ----------------------------------------
	.byte	W12
	.byte		N05   , Fs3 , v088
	.byte	W05
	.byte	W19
	.byte		N05   
	.byte	W05
	.byte	W19
	.byte		        Gn3 
	.byte	W05
	.byte	W19
	.byte		N05   
	.byte	W05
	.byte	W07
@ 014   ----------------------------------------
	.byte	W12
	.byte		        Fs3 
	.byte	W05
	.byte	W19
	.byte		N05   
	.byte	W05
	.byte	W07
	.byte		N04   , En3 
	.byte	W04
	.byte	W20
	.byte		N15   , En3 , v068
	.byte	W15
	.byte	W09
@ 015   ----------------------------------------
	.byte	W12
	.byte		N05   , Fs3 , v088
	.byte	W05
	.byte	W19
	.byte		N05   
	.byte	W05
	.byte	W19
	.byte		        En3 
	.byte	W05
	.byte	W19
	.byte		N05   
	.byte	W05
	.byte	W07
@ 016   ----------------------------------------
	.byte	W12
	.byte		        Dn3 
	.byte	W05
	.byte	W19
	.byte		        Cs3 
	.byte	W05
	.byte	W07
	.byte		N04   , Dn3 
	.byte	W04
	.byte	W20
	.byte		N15   , Dn3 , v068
	.byte	W15
	.byte	W09
@ 017   ----------------------------------------
	.byte	W96
@ 018   ----------------------------------------
	.byte	W96
@ 019   ----------------------------------------
	.byte	W96
@ 020   ----------------------------------------
	.byte	W96
@ 021   ----------------------------------------
	.byte	W96
@ 022   ----------------------------------------
	.byte	W96
@ 023   ----------------------------------------
	.byte	W12
	.byte		N05   , Fs3 , v088
	.byte	W05
	.byte	W19
	.byte		N05   
	.byte	W05
	.byte	W19
	.byte		        Gn3 
	.byte	W05
	.byte	W19
	.byte		N05   
	.byte	W05
	.byte	W07
@ 024   ----------------------------------------
	.byte	W12
	.byte		        Fs3 
	.byte	W05
	.byte	W19
	.byte		N05   
	.byte	W05
	.byte	W07
	.byte		N04   , En3 
	.byte	W04
	.byte	W20
	.byte		N15   , En3 , v068
	.byte	W15
	.byte	W09
@ 025   ----------------------------------------
	.byte	W12
	.byte		N05   , Fs3 , v088
	.byte	W05
	.byte	W19
	.byte		N05   
	.byte	W05
	.byte	W19
	.byte		        En3 
	.byte	W05
	.byte	W19
	.byte		N05   
	.byte	W05
	.byte	W07
@ 026   ----------------------------------------
	.byte	W12
	.byte		        Dn3 
	.byte	W05
	.byte	W19
	.byte		        Cs3 
	.byte	W05
	.byte	W07
	.byte		N04   , Dn3 
	.byte	W04
	.byte	W20
	.byte		N15   , Dn3 , v068
	.byte	W15
	.byte	W09
@ 027   ----------------------------------------
	.byte	W12
	.byte		N05   , Fs3 , v088
	.byte	W05
	.byte	W19
	.byte		N05   
	.byte	W05
	.byte	W19
	.byte		        Gn3 
	.byte	W05
	.byte	W19
	.byte		N05   
	.byte	W05
	.byte	W07
@ 028   ----------------------------------------
	.byte	W12
	.byte		        Fs3 
	.byte	W05
	.byte	W19
	.byte		N05   
	.byte	W05
	.byte	W07
	.byte		N04   , En3 
	.byte	W04
	.byte	W20
	.byte		N15   , En3 , v068
	.byte	W15
	.byte	W09
@ 029   ----------------------------------------
	.byte	W12
	.byte		N05   , Fs3 , v088
	.byte	W05
	.byte	W19
	.byte		N05   
	.byte	W05
	.byte	W19
	.byte		        En3 
	.byte	W05
	.byte	W19
	.byte		N05   
	.byte	W05
	.byte	W07
@ 030   ----------------------------------------
	.byte	W12
	.byte		        Dn3 
	.byte	W05
	.byte	W19
	.byte		        Cs3 
	.byte	W05
	.byte	W07
	.byte		N04   , Dn3 
	.byte	W04
	.byte	W20
	.byte		N15   , Dn3 , v068
	.byte	W15
	.byte	W09
@ 031   ----------------------------------------
	.byte	W96
@ 032   ----------------------------------------
	.byte	W96
@ 033   ----------------------------------------
	.byte	W96
@ 034   ----------------------------------------
	.byte	W96
@ 035   ----------------------------------------
	.byte	W96
@ 036   ----------------------------------------
	.byte	W96
@ 037   ----------------------------------------
	.byte	W12
	.byte		N05   , Fs3 , v088
	.byte	W05
	.byte	W19
	.byte		N05   
	.byte	W05
	.byte	W19
	.byte		        Gn3 
	.byte	W05
	.byte	W19
	.byte		N05   
	.byte	W05
	.byte	W07
@ 038   ----------------------------------------
	.byte	W12
	.byte		        Fs3 
	.byte	W05
	.byte	W19
	.byte		N05   
	.byte	W05
	.byte	W07
	.byte		N04   , En3 
	.byte	W04
	.byte	W20
	.byte		N15   , En3 , v068
	.byte	W15
	.byte	W09
@ 039   ----------------------------------------
	.byte	W12
	.byte		N05   , Fs3 , v088
	.byte	W05
	.byte	W19
	.byte		N05   
	.byte	W05
	.byte	W19
	.byte		        En3 
	.byte	W05
	.byte	W19
	.byte		N05   
	.byte	W05
	.byte	W07
@ 040   ----------------------------------------
	.byte	W12
	.byte		        Dn3 
	.byte	W05
	.byte	W19
	.byte		        Cs3 
	.byte	W05
	.byte	W07
	.byte		N04   , Dn3 
	.byte	W04
	.byte	W20
	.byte		N15   , Dn3 , v068
	.byte	W15
	.byte	W09
@ 041   ----------------------------------------
	.byte	W12
	.byte		N05   , Fs3 , v088
	.byte	W05
	.byte	W19
	.byte		N05   
	.byte	W05
	.byte	W19
	.byte		        Gn3 
	.byte	W05
	.byte	W19
	.byte		N05   
	.byte	W05
	.byte	W07
@ 042   ----------------------------------------
	.byte	W12
	.byte		        Fs3 
	.byte	W05
	.byte	W19
	.byte		N05   
	.byte	W05
	.byte	W07
	.byte		N04   , En3 
	.byte	W04
	.byte	W20
	.byte		N15   , En3 , v068
	.byte	W15
	.byte	W09
@ 043   ----------------------------------------
	.byte	FINE

@**************** Track 14 (Midi-Chn.14) ****************@

treasuretown_14:
	.byte	KEYSH , treasuretown_key+0
@ 000   ----------------------------------------
	.byte	W24
@ 001   ----------------------------------------
	.byte		VOICE , 110
	.byte		VOL   , 30*treasuretown_mvl/mxv @80
	.byte		PAN   , c_v-30
	.byte	W96
@ 002   ----------------------------------------
	.byte	W96
@ 003   ----------------------------------------
	.byte	W96
@ 004   ----------------------------------------
	.byte	W96
@ 005   ----------------------------------------
	.byte	W96
@ 006   ----------------------------------------
	.byte	W96
@ 007   ----------------------------------------
	.byte	W96
@ 008   ----------------------------------------
	.byte	W96
@ 009   ----------------------------------------
	.byte	W12
	.byte		N05   , An2 , v088
	.byte	W05
	.byte	W19
	.byte		N05   
	.byte	W05
	.byte	W19
	.byte		        Bn2 
	.byte	W05
	.byte	W19
	.byte		N05   
	.byte	W05
	.byte	W07
@ 010   ----------------------------------------
	.byte	W12
	.byte		        An2 
	.byte	W05
	.byte	W19
	.byte		N05   
	.byte	W05
	.byte	W07
	.byte		N04   , Cs3 
	.byte	W04
	.byte	W20
	.byte		N15   , Cs3 , v068
	.byte	W15
	.byte	W09
@ 011   ----------------------------------------
	.byte	W12
	.byte		N05   , Dn3 , v088
	.byte	W05
	.byte	W19
	.byte		N05   
	.byte	W05
	.byte	W19
	.byte		        Cs3 
	.byte	W05
	.byte	W19
	.byte		N05   
	.byte	W05
	.byte	W07
@ 012   ----------------------------------------
	.byte	W12
	.byte		        Bn2 
	.byte	W05
	.byte	W19
	.byte		        An2 
	.byte	W05
	.byte	W07
	.byte		N04   
	.byte	W04
	.byte	W20
	.byte		N15   , An2 , v068
	.byte	W15
	.byte	W09
@ 013   ----------------------------------------
	.byte	W12
	.byte		N05   , An2 , v088
	.byte	W05
	.byte	W19
	.byte		N05   
	.byte	W05
	.byte	W19
	.byte		        Bn2 
	.byte	W05
	.byte	W19
	.byte		N05   
	.byte	W05
	.byte	W07
@ 014   ----------------------------------------
	.byte	W12
	.byte		        An2 
	.byte	W05
	.byte	W19
	.byte		N05   
	.byte	W05
	.byte	W07
	.byte		N04   , Cs3 
	.byte	W04
	.byte	W20
	.byte		N15   , Cs3 , v068
	.byte	W15
	.byte	W09
@ 015   ----------------------------------------
	.byte	W12
	.byte		N05   , Dn3 , v088
	.byte	W05
	.byte	W19
	.byte		N05   
	.byte	W05
	.byte	W19
	.byte		        Cs3 
	.byte	W05
	.byte	W19
	.byte		N05   
	.byte	W05
	.byte	W07
@ 016   ----------------------------------------
	.byte	W12
	.byte		        Bn2 
	.byte	W05
	.byte	W19
	.byte		        An2 
	.byte	W05
	.byte	W07
	.byte		N04   
	.byte	W04
	.byte	W20
	.byte		N15   , An2 , v068
	.byte	W15
	.byte	W09
@ 017   ----------------------------------------
	.byte	W96
@ 018   ----------------------------------------
	.byte	W96
@ 019   ----------------------------------------
	.byte	W96
@ 020   ----------------------------------------
	.byte	W96
@ 021   ----------------------------------------
	.byte	W96
@ 022   ----------------------------------------
	.byte	W96
@ 023   ----------------------------------------
	.byte	W12
	.byte		N05   , An2 , v088
	.byte	W05
	.byte	W19
	.byte		N05   
	.byte	W05
	.byte	W19
	.byte		        Bn2 
	.byte	W05
	.byte	W19
	.byte		N05   
	.byte	W05
	.byte	W07
@ 024   ----------------------------------------
	.byte	W12
	.byte		        An2 
	.byte	W05
	.byte	W19
	.byte		N05   
	.byte	W05
	.byte	W07
	.byte		N04   , Cs3 
	.byte	W04
	.byte	W20
	.byte		N15   , Cs3 , v068
	.byte	W15
	.byte	W09
@ 025   ----------------------------------------
	.byte	W12
	.byte		N05   , Dn3 , v088
	.byte	W05
	.byte	W19
	.byte		N05   
	.byte	W05
	.byte	W19
	.byte		        Cs3 
	.byte	W05
	.byte	W19
	.byte		N05   
	.byte	W05
	.byte	W07
@ 026   ----------------------------------------
	.byte	W12
	.byte		        Bn2 
	.byte	W05
	.byte	W19
	.byte		        An2 
	.byte	W05
	.byte	W07
	.byte		N04   
	.byte	W04
	.byte	W20
	.byte		N15   , An2 , v068
	.byte	W15
	.byte	W09
@ 027   ----------------------------------------
	.byte	W12
	.byte		N05   , An2 , v088
	.byte	W05
	.byte	W19
	.byte		N05   
	.byte	W05
	.byte	W19
	.byte		        Bn2 
	.byte	W05
	.byte	W19
	.byte		N05   
	.byte	W05
	.byte	W07
@ 028   ----------------------------------------
	.byte	W12
	.byte		        An2 
	.byte	W05
	.byte	W19
	.byte		N05   
	.byte	W05
	.byte	W07
	.byte		N04   , Cs3 
	.byte	W04
	.byte	W20
	.byte		N15   , Cs3 , v068
	.byte	W15
	.byte	W09
@ 029   ----------------------------------------
	.byte	W12
	.byte		N05   , Dn3 , v088
	.byte	W05
	.byte	W19
	.byte		N05   
	.byte	W05
	.byte	W19
	.byte		        Cs3 
	.byte	W05
	.byte	W19
	.byte		N05   
	.byte	W05
	.byte	W07
@ 030   ----------------------------------------
	.byte	W12
	.byte		        Bn2 
	.byte	W05
	.byte	W19
	.byte		        An2 
	.byte	W05
	.byte	W07
	.byte		N04   
	.byte	W04
	.byte	W20
	.byte		N15   , An2 , v068
	.byte	W15
	.byte	W09
@ 031   ----------------------------------------
	.byte	W96
@ 032   ----------------------------------------
	.byte	W96
@ 033   ----------------------------------------
	.byte	W96
@ 034   ----------------------------------------
	.byte	W96
@ 035   ----------------------------------------
	.byte	W96
@ 036   ----------------------------------------
	.byte	W96
@ 037   ----------------------------------------
	.byte	W12
	.byte		N05   , An2 , v088
	.byte	W05
	.byte	W19
	.byte		N05   
	.byte	W05
	.byte	W19
	.byte		        Bn2 
	.byte	W05
	.byte	W19
	.byte		N05   
	.byte	W05
	.byte	W07
@ 038   ----------------------------------------
	.byte	W12
	.byte		        An2 
	.byte	W05
	.byte	W19
	.byte		N05   
	.byte	W05
	.byte	W07
	.byte		N04   , Cs3 
	.byte	W04
	.byte	W20
	.byte		N15   , Cs3 , v068
	.byte	W15
	.byte	W09
@ 039   ----------------------------------------
	.byte	W12
	.byte		N05   , Dn3 , v088
	.byte	W05
	.byte	W19
	.byte		N05   
	.byte	W05
	.byte	W19
	.byte		        Cs3 
	.byte	W05
	.byte	W19
	.byte		N05   
	.byte	W05
	.byte	W07
@ 040   ----------------------------------------
	.byte	W12
	.byte		        Bn2 
	.byte	W05
	.byte	W19
	.byte		        An2 
	.byte	W05
	.byte	W07
	.byte		N04   
	.byte	W04
	.byte	W20
	.byte		N15   , An2 , v068
	.byte	W15
	.byte	W09
@ 041   ----------------------------------------
	.byte	W12
	.byte		N05   , An2 , v088
	.byte	W05
	.byte	W19
	.byte		N05   
	.byte	W05
	.byte	W19
	.byte		        Bn2 
	.byte	W05
	.byte	W19
	.byte		N05   
	.byte	W05
	.byte	W07
@ 042   ----------------------------------------
	.byte	W12
	.byte		        An2 
	.byte	W05
	.byte	W19
	.byte		N05   
	.byte	W05
	.byte	W07
	.byte		N04   , Cs3 
	.byte	W04
	.byte	W20
	.byte		N15   , Cs3 , v068
	.byte	W15
	.byte	W09
@ 043   ----------------------------------------
	.byte	FINE

@**************** Track 15 (Midi-Chn.15) ****************@

treasuretown_15:
	.byte	KEYSH , treasuretown_key-12 @+0
@ 000   ----------------------------------------
	.byte	W24
@ 001   ----------------------------------------
	.byte		VOICE , 65
	.byte		VOL   , 80*treasuretown_mvl/mxv @120
	.byte		PAN   , c_v+0
	.byte	W96
@ 002   ----------------------------------------
	.byte	W96
@ 003   ----------------------------------------
	.byte	W96
@ 004   ----------------------------------------
	.byte	W96
@ 005   ----------------------------------------
	.byte	W96
@ 006   ----------------------------------------
	.byte	W96
@ 007   ----------------------------------------
	.byte	W96
@ 008   ----------------------------------------
	.byte	W96
@ 009   ----------------------------------------
	.byte		N06   , Dn2 , v112
	.byte	W06
	.byte	W18
	.byte		        An2 
	.byte	W06
	.byte	W18
	.byte		        Gn2 
	.byte	W06
	.byte	W18
	.byte		        Dn3 
	.byte	W06
	.byte	W18
@ 010   ----------------------------------------
	.byte		        Dn2 
	.byte	W06
	.byte	W18
	.byte		        Dn3 
	.byte	W06
	.byte	W18
	.byte		        An2 
	.byte	W06
	.byte	W18
	.byte		N23   
	.byte	W23
	.byte	W01
@ 011   ----------------------------------------
	.byte		N06   , Bn2 
	.byte	W06
	.byte	W18
	.byte		        Fs2 
	.byte	W06
	.byte	W18
	.byte		        An2 
	.byte	W06
	.byte	W18
	.byte		        En2 
	.byte	W06
	.byte	W18
@ 012   ----------------------------------------
	.byte		        Gn2 
	.byte	W06
	.byte	W18
	.byte		        An2 
	.byte	W06
	.byte	W18
	.byte		        Dn2 
	.byte	W06
	.byte	W18
	.byte		N23   , An1 
	.byte	W23
	.byte	W01
@ 013   ----------------------------------------
	.byte		N06   , Dn2 
	.byte	W06
	.byte	W18
	.byte		        An2 
	.byte	W06
	.byte	W18
	.byte		        Gn2 
	.byte	W06
	.byte	W18
	.byte		        Dn3 
	.byte	W06
	.byte	W18
@ 014   ----------------------------------------
	.byte		        Dn2 
	.byte	W06
	.byte	W18
	.byte		        Dn3 
	.byte	W06
	.byte	W18
	.byte		        An2 
	.byte	W06
	.byte	W18
	.byte		N23   
	.byte	W23
	.byte	W01
@ 015   ----------------------------------------
	.byte		N06   , Bn2 
	.byte	W06
	.byte	W18
	.byte		        Fs2 
	.byte	W06
	.byte	W18
	.byte		        An2 
	.byte	W06
	.byte	W18
	.byte		        En2 
	.byte	W06
	.byte	W18
@ 016   ----------------------------------------
	.byte		        Gn2 
	.byte	W06
	.byte	W18
	.byte		        An2 
	.byte	W06
	.byte	W18
	.byte		        Dn2 
	.byte	W06
	.byte	W18
	.byte		N23   
	.byte	W23
	.byte	W01
@ 017   ----------------------------------------
	.byte	W96
@ 018   ----------------------------------------
treasuretown_15_018:
	.byte	W80
	.byte		VOICE , 0
	.byte	W01
	.byte		VOL   , 80*treasuretown_mvl/mxv
	.byte		PAN   , c_v+0
	.byte	W15
	.byte	PEND
@ 019   ----------------------------------------
treasuretown_15_019:
	.byte		N10   , Bn3 , v112
	.byte		N10   , Dn4 
	.byte		N10   , Gn4 
	.byte	W10
	.byte	PEND
	.byte	W14
	.byte		        Cs4 
	.byte		N10   , En4 
	.byte		N10   , An4 
	.byte	W10
	.byte	W14
	.byte		        Dn4 
	.byte		N10   , Fs4 
	.byte		N10   , Bn4 
	.byte	W10
	.byte	W14
	.byte		        Dn4 
	.byte		N10   , Fs4 
	.byte		N10   , An4 
	.byte	W10
	.byte	W13
	.byte		N16   , Bn3 , v084
	.byte	W01
@ 020   ----------------------------------------
treasuretown_15_020:
	.byte		N15   , Dn4 , v092
	.byte	W01
	.byte		N14   , Gn4 , v104
	.byte	W14
	.byte	PEND
	.byte	W06
	.byte		N02   , Bn3 , v100
	.byte		N02   , Dn4 
	.byte	W02
	.byte	W01
	.byte		N02   
	.byte		N02   , Gn4 
	.byte	W02
	.byte	W10
	.byte		        Bn3 
	.byte		N02   , Dn4 
	.byte	W02
	.byte	W10
	.byte		N13   , Bn3 , v084
	.byte		N12   , Dn4 , v092
	.byte		N11   , Gn4 , v104
	.byte	W11
	.byte	W01
	.byte	W01
	.byte	W11
	.byte		N13   , Bn3 , v084
	.byte		N12   , Dn4 , v092
	.byte		N11   , Gs4 , v104
	.byte	W11
	.byte	W01
	.byte	W01
	.byte	W10
	.byte		N42   , An3 , v084, gtp1
	.byte	W01
@ 021   ----------------------------------------
treasuretown_15_021:
	.byte		N42   , En4 , v092
	.byte	W01
	.byte		N40   , An4 , v104, gtp1
	.byte	W40
	.byte	W01
	.byte	PEND
	.byte	W05
	.byte		N24   , An3 , v084, gtp1
	.byte		N24   , En4 , v092
	.byte	W01
	.byte		N23   , An4 , v104
	.byte	W23
	.byte	W01
	.byte		N01   , An3 , v100
	.byte		N02   , En4 
	.byte		N02   , An4 
	.byte	W02
	.byte	W10
	.byte		        An3 
	.byte		N02   , En4 
	.byte		N02   , An4 
	.byte	W02
	.byte	W09
	.byte		N42   , An3 , v084, gtp1
	.byte	W01
@ 022   ----------------------------------------
	.byte	PATT
	 .word	treasuretown_15_021
	.byte	W32
	.byte		VOICE , 65
	.byte	W01
	.byte		VOL   , 80*treasuretown_mvl/mxv @120
	.byte		PAN   , c_v+0
	.byte	W21
@ 023   ----------------------------------------
	.byte		N06   , Dn2 , v112
	.byte	W06
	.byte	W18
	.byte		        An2 
	.byte	W06
	.byte	W18
	.byte		        Gn2 
	.byte	W06
	.byte	W18
	.byte		        Dn3 
	.byte	W06
	.byte	W18
@ 024   ----------------------------------------
	.byte		        Dn2 
	.byte	W06
	.byte	W18
	.byte		        Dn3 
	.byte	W06
	.byte	W18
	.byte		        An2 
	.byte	W06
	.byte	W18
	.byte		N23   
	.byte	W23
	.byte	W01
@ 025   ----------------------------------------
	.byte		N06   , Bn2 
	.byte	W06
	.byte	W18
	.byte		        Fs2 
	.byte	W06
	.byte	W18
	.byte		        An2 
	.byte	W06
	.byte	W18
	.byte		        En2 
	.byte	W06
	.byte	W18
@ 026   ----------------------------------------
	.byte		        Gn2 
	.byte	W06
	.byte	W18
	.byte		        An2 
	.byte	W06
	.byte	W18
	.byte		        Dn2 
	.byte	W06
	.byte	W18
	.byte		N23   , An1 
	.byte	W23
	.byte	W01
@ 027   ----------------------------------------
	.byte		N06   , Dn2 
	.byte	W06
	.byte	W18
	.byte		        An2 
	.byte	W06
	.byte	W18
	.byte		        Gn2 
	.byte	W06
	.byte	W18
	.byte		        Dn3 
	.byte	W06
	.byte	W18
@ 028   ----------------------------------------
	.byte		        Dn2 
	.byte	W06
	.byte	W18
	.byte		        Dn3 
	.byte	W06
	.byte	W18
	.byte		        An2 
	.byte	W06
	.byte	W18
	.byte		N23   
	.byte	W23
	.byte	W01
@ 029   ----------------------------------------
	.byte		N06   , Bn2 
	.byte	W06
	.byte	W18
	.byte		        Fs2 
	.byte	W06
	.byte	W18
	.byte		        An2 
	.byte	W06
	.byte	W18
	.byte		        En2 
	.byte	W06
	.byte	W18
@ 030   ----------------------------------------
	.byte		        Gn2 
	.byte	W06
	.byte	W18
	.byte		        An2 
	.byte	W06
	.byte	W18
	.byte		        Dn2 
	.byte	W06
	.byte	W18
	.byte		N23   
	.byte	W23
	.byte	W01
@ 031   ----------------------------------------
	.byte	W96
@ 032   ----------------------------------------
	.byte	PATT
	 .word	treasuretown_15_018
@ 033   ----------------------------------------
	.byte	PATT
	 .word	treasuretown_15_019
	.byte	W14
	.byte		N10   , Cs4 , v112
	.byte		N10   , En4 
	.byte		N10   , An4 
	.byte	W10
	.byte	W14
	.byte		        Dn4 
	.byte		N10   , Fs4 
	.byte		N10   , Bn4 
	.byte	W10
	.byte	W14
	.byte		        Dn4 
	.byte		N10   , Fs4 
	.byte		N10   , An4 
	.byte	W10
	.byte	W13
	.byte		N16   , Bn3 , v084
	.byte	W01
@ 034   ----------------------------------------
	.byte	PATT
	 .word	treasuretown_15_020
	.byte	W06
	.byte		N02   , Bn3 , v100
	.byte		N02   , Dn4 
	.byte	W02
	.byte	W01
	.byte		N02   
	.byte		N02   , Gn4 
	.byte	W02
	.byte	W10
	.byte		        Bn3 
	.byte		N02   , Dn4 
	.byte	W02
	.byte	W10
	.byte		N13   , Bn3 , v084
	.byte		N12   , Dn4 , v092
	.byte		N11   , Gn4 , v104
	.byte	W11
	.byte	W01
	.byte	W01
	.byte	W11
	.byte		N13   , Bn3 , v084
	.byte		N12   , Dn4 , v092
	.byte		N11   , Gs4 , v104
	.byte	W11
	.byte	W01
	.byte	W01
	.byte	W10
	.byte		N42   , An3 , v084, gtp1
	.byte	W01
@ 035   ----------------------------------------
	.byte	PATT
	 .word	treasuretown_15_021
	.byte	W05
	.byte		N24   , An3 , v084, gtp1
	.byte		N24   , En4 , v092
	.byte	W01
	.byte		N23   , An4 , v104
	.byte	W23
	.byte	W01
	.byte		N01   , An3 , v100
	.byte		N02   , En4 
	.byte		N02   , An4 
	.byte	W02
	.byte	W10
	.byte		        An3 
	.byte		N02   , En4 
	.byte		N02   , An4 
	.byte	W02
	.byte	W09
	.byte		N42   , An3 , v084, gtp1
	.byte	W01
@ 036   ----------------------------------------
	.byte	PATT
	 .word	treasuretown_15_021
	.byte	W32
	.byte		VOICE , 65
	.byte	W01
	.byte		VOL   , 100*treasuretown_mvl/mxv @120
	.byte		PAN   , c_v+0
	.byte	W21
@ 037   ----------------------------------------
	.byte		N06   , Dn2 , v112
	.byte	W06
	.byte	W18
	.byte		        An2 
	.byte	W06
	.byte	W18
	.byte		        Gn2 
	.byte	W06
	.byte	W18
	.byte		        Dn3 
	.byte	W06
	.byte	W18
@ 038   ----------------------------------------
	.byte		        Dn2 
	.byte	W06
	.byte	W18
	.byte		        Dn3 
	.byte	W06
	.byte	W18
	.byte		        An2 
	.byte	W06
	.byte	W18
	.byte		N23   
	.byte	W23
	.byte	W01
@ 039   ----------------------------------------
	.byte		N06   , Bn2 
	.byte	W06
	.byte	W18
	.byte		        Fs2 
	.byte	W06
	.byte	W18
	.byte		        An2 
	.byte	W06
	.byte	W18
	.byte		        En2 
	.byte	W06
	.byte	W18
@ 040   ----------------------------------------
	.byte		        Gn2 
	.byte	W06
	.byte	W18
	.byte		        An2 
	.byte	W06
	.byte	W18
	.byte		        Dn2 
	.byte	W06
	.byte	W18
	.byte		N23   , An1 
	.byte	W23
	.byte	W01
@ 041   ----------------------------------------
	.byte		N06   , Dn2 
	.byte	W06
	.byte	W18
	.byte		        An2 
	.byte	W06
	.byte	W18
	.byte		        Gn2 
	.byte	W06
	.byte	W18
	.byte		        Dn3 
	.byte	W06
	.byte	W18
@ 042   ----------------------------------------
	.byte		        Dn2 
	.byte	W06
	.byte	W18
	.byte		        Dn3 
	.byte	W06
	.byte	W18
	.byte		        An2 
	.byte	W06
	.byte	W18
	.byte		N23   
	.byte	W23
	.byte	W01
@ 043   ----------------------------------------
	.byte	FINE

@**************** Track 16 (Midi-Chn.16) ****************@

treasuretown_16:
	.byte	KEYSH , treasuretown_key+0
@ 000   ----------------------------------------
	.byte	W24
@ 001   ----------------------------------------
	.byte		VOICE , 116
	.byte		VOL   , 150*treasuretown_mvl/mxv @127
	.byte		PAN   , c_v+0
	.byte		N07   , Cn3 , v120
	.byte	W07
	.byte	W40
	.byte	W01
	.byte		N07   
	.byte	W07
	.byte	W28
	.byte	W01
	.byte		N06   , Cn3 , v092
	.byte	W06
	.byte	W06
@ 002   ----------------------------------------
	.byte		N07   , Cn3 , v120
	.byte	W07
	.byte	W40
	.byte	W01
	.byte		N07   
	.byte	W07
	.byte	W28
	.byte	W01
	.byte		N06   , Cn3 , v092
	.byte	W06
	.byte	W06
@ 003   ----------------------------------------
	.byte		        Cn3 , v120
	.byte	W06
	.byte	W42
	.byte		N06   
	.byte	W06
	.byte	W30
	.byte		        Cn3 , v092
	.byte	W06
	.byte	W06
@ 004   ----------------------------------------
	.byte		        Cn3 , v120
	.byte	W06
	.byte	W30
	.byte		        Cn3 , v092
	.byte	W06
	.byte	W06
	.byte		        Cn3 , v120
	.byte	W06
	.byte	W30
	.byte		        Cn3 , v092
	.byte	W06
	.byte	W06
@ 005   ----------------------------------------
	.byte		        Cn3 , v120
	.byte	W06
	.byte	W30
	.byte		        Cn3 , v092
	.byte	W06
	.byte	W06
	.byte		        Cn3 , v120
	.byte	W06
	.byte	W30
	.byte		        Cn3 , v092
	.byte	W06
	.byte	W06
@ 006   ----------------------------------------
	.byte		        Cn3 , v120
	.byte	W06
	.byte	W30
	.byte		        Cn3 , v092
	.byte	W06
	.byte	W06
	.byte		        Cn3 , v120
	.byte	W06
	.byte	W30
	.byte		        Cn3 , v092
	.byte	W06
	.byte	W06
@ 007   ----------------------------------------
	.byte		        Cn3 , v120
	.byte	W06
	.byte	W30
	.byte		        Cn3 , v092
	.byte	W06
	.byte	W06
	.byte		        Cn3 , v120
	.byte	W06
	.byte	W30
	.byte		        Cn3 , v092
	.byte	W06
	.byte	W06
@ 008   ----------------------------------------
	.byte		        Cn3 , v120
	.byte	W06
	.byte	W30
	.byte		        Cn3 , v092
	.byte	W06
	.byte	W06
	.byte		        Cn3 , v120
	.byte	W06
	.byte	W42
@ 009   ----------------------------------------
	.byte		N06   
	.byte	W06
	.byte	W30
	.byte		        Cn3 , v092
	.byte	W06
	.byte	W06
	.byte		        Cn3 , v120
	.byte	W06
	.byte	W30
	.byte		        Cn3 , v092
	.byte	W06
	.byte	W06
@ 010   ----------------------------------------
	.byte		        Cn3 , v120
	.byte	W06
	.byte	W30
	.byte		        Cn3 , v092
	.byte	W06
	.byte	W06
	.byte		        Cn3 , v120
	.byte	W06
	.byte	W18
	.byte		        Cn3 , v092
	.byte	W06
	.byte	W06
	.byte		N06   
	.byte	W06
	.byte	W06
@ 011   ----------------------------------------
	.byte		        Cn3 , v120
	.byte	W06
	.byte	W30
	.byte		        Cn3 , v092
	.byte	W06
	.byte	W06
	.byte		        Cn3 , v120
	.byte	W06
	.byte	W18
	.byte		        Cn3 , v092
	.byte	W06
	.byte	W06
	.byte		N06   
	.byte	W06
	.byte	W06
@ 012   ----------------------------------------
	.byte		        Cn3 , v120
	.byte	W06
	.byte	W18
	.byte		        Cn3 , v092
	.byte	W06
	.byte	W18
	.byte		        Cn3 , v120
	.byte	W06
	.byte	W18
	.byte		        Cn3 , v092
	.byte	W06
	.byte	W06
	.byte		N06   
	.byte	W06
	.byte	W06
@ 013   ----------------------------------------
	.byte		        Cn3 , v120
	.byte	W06
	.byte	W30
	.byte		        Cn3 , v092
	.byte	W06
	.byte	W06
	.byte		        Cn3 , v120
	.byte	W06
	.byte	W30
	.byte		        Cn3 , v092
	.byte	W06
	.byte	W06
@ 014   ----------------------------------------
	.byte		        Cn3 , v120
	.byte	W06
	.byte	W30
	.byte		        Cn3 , v092
	.byte	W06
	.byte	W06
	.byte		        Cn3 , v120
	.byte	W06
	.byte	W18
	.byte		        Cn3 , v092
	.byte	W06
	.byte	W06
	.byte		N06   
	.byte	W06
	.byte	W06
@ 015   ----------------------------------------
	.byte		        Cn3 , v120
	.byte	W06
	.byte	W30
	.byte		        Cn3 , v092
	.byte	W06
	.byte	W06
	.byte		        Cn3 , v120
	.byte	W06
	.byte	W18
	.byte		        Cn3 , v092
	.byte	W06
	.byte	W06
	.byte		N06   
	.byte	W06
	.byte	W06
@ 016   ----------------------------------------
	.byte		        Cn3 , v120
	.byte	W06
	.byte	W18
	.byte		N06   
	.byte	W06
	.byte	W18
	.byte		N06   
	.byte	W06
	.byte	W18
	.byte		N06   
	.byte	W06
	.byte	W06
	.byte		        Cn3 , v092
	.byte	W06
	.byte	W06
@ 017   ----------------------------------------
	.byte		        Cn3 , v120
	.byte	W06
	.byte	W42
	.byte		N06   
	.byte	W06
	.byte	W30
	.byte		        Cn3 , v060
	.byte	W06
	.byte	W06
@ 018   ----------------------------------------
	.byte		        Cn3 , v120
	.byte	W06
	.byte	W42
	.byte		N06   
	.byte	W06
	.byte	W30
	.byte		        Cn3 , v060
	.byte	W06
	.byte	W06
@ 019   ----------------------------------------
	.byte		        Cn3 , v120
	.byte	W06
	.byte	W18
	.byte		N06   
	.byte	W06
	.byte	W18
	.byte		N06   
	.byte	W06
	.byte	W18
	.byte		N06   
	.byte	W06
	.byte	W06
	.byte		N06   
	.byte	W06
	.byte	W03
	.byte		        Cn3 , v040
	.byte	W03
@ 020   ----------------------------------------
	.byte		N03   , Cn3 , v120
	.byte	W03
	.byte	W03
	.byte	W18
	.byte		N06   
	.byte	W06
	.byte	W06
	.byte		        Cn3 , v076
	.byte	W06
	.byte	W03
	.byte		        Cn3 , v040
	.byte	W03
	.byte		N03   , Cn3 , v120
	.byte	W03
	.byte	W03
	.byte	W18
	.byte		N06   
	.byte	W06
	.byte	W06
	.byte		        Cn3 , v076
	.byte	W06
	.byte	W06
@ 021   ----------------------------------------
	.byte		        Cn3 , v120
	.byte	W06
	.byte	W18
	.byte		N06   
	.byte	W06
	.byte	W06
	.byte		        Cn3 , v076
	.byte	W06
	.byte	W03
	.byte		        Cn3 , v040
	.byte	W03
	.byte		N03   , Cn3 , v120
	.byte	W03
	.byte	W03
	.byte	W18
	.byte		N06   
	.byte	W06
	.byte	W06
	.byte		        Cn3 , v076
	.byte	W06
	.byte	W06
@ 022   ----------------------------------------
	.byte		        Cn3 , v120
	.byte	W06
	.byte	W18
	.byte		N06   
	.byte	W06
	.byte	W06
	.byte		        Cn3 , v076
	.byte	W06
	.byte	W03
	.byte		        Cn3 , v040
	.byte	W03
	.byte		N03   , Cn3 , v120
	.byte	W03
	.byte	W03
	.byte	W42
@ 023   ----------------------------------------
	.byte		N06   
	.byte	W06
	.byte	W30
	.byte		        Cn3 , v092
	.byte	W06
	.byte	W06
	.byte		        Cn3 , v120
	.byte	W06
	.byte	W30
	.byte		        Cn3 , v092
	.byte	W06
	.byte	W06
@ 024   ----------------------------------------
	.byte		        Cn3 , v120
	.byte	W06
	.byte	W30
	.byte		        Cn3 , v092
	.byte	W06
	.byte	W06
	.byte		        Cn3 , v120
	.byte	W06
	.byte	W18
	.byte		        Cn3 , v092
	.byte	W06
	.byte	W06
	.byte		N06   
	.byte	W06
	.byte	W06
@ 025   ----------------------------------------
	.byte		        Cn3 , v120
	.byte	W06
	.byte	W30
	.byte		        Cn3 , v092
	.byte	W06
	.byte	W06
	.byte		        Cn3 , v120
	.byte	W06
	.byte	W18
	.byte		        Cn3 , v092
	.byte	W06
	.byte	W06
	.byte		N06   
	.byte	W06
	.byte	W06
@ 026   ----------------------------------------
	.byte		        Cn3 , v120
	.byte	W06
	.byte	W18
	.byte		        Cn3 , v092
	.byte	W06
	.byte	W18
	.byte		        Cn3 , v120
	.byte	W06
	.byte	W18
	.byte		        Cn3 , v092
	.byte	W06
	.byte	W06
	.byte		N06   
	.byte	W06
	.byte	W06
@ 027   ----------------------------------------
	.byte		        Cn3 , v120
	.byte	W06
	.byte	W30
	.byte		        Cn3 , v092
	.byte	W06
	.byte	W06
	.byte		        Cn3 , v120
	.byte	W06
	.byte	W30
	.byte		        Cn3 , v092
	.byte	W06
	.byte	W06
@ 028   ----------------------------------------
	.byte		        Cn3 , v120
	.byte	W06
	.byte	W30
	.byte		        Cn3 , v092
	.byte	W06
	.byte	W06
	.byte		        Cn3 , v120
	.byte	W06
	.byte	W18
	.byte		        Cn3 , v092
	.byte	W06
	.byte	W06
	.byte		N06   
	.byte	W06
	.byte	W06
@ 029   ----------------------------------------
	.byte		        Cn3 , v120
	.byte	W06
	.byte	W30
	.byte		        Cn3 , v092
	.byte	W06
	.byte	W06
	.byte		        Cn3 , v120
	.byte	W06
	.byte	W18
	.byte		        Cn3 , v092
	.byte	W06
	.byte	W06
	.byte		N06   
	.byte	W06
	.byte	W06
@ 030   ----------------------------------------
	.byte		        Cn3 , v120
	.byte	W06
	.byte	W18
	.byte		N06   
	.byte	W06
	.byte	W18
	.byte		N06   
	.byte	W06
	.byte	W18
	.byte		N06   
	.byte	W06
	.byte	W06
	.byte		        Cn3 , v092
	.byte	W06
	.byte	W06
@ 031   ----------------------------------------
	.byte		        Cn3 , v120
	.byte	W06
	.byte	W42
	.byte		N06   
	.byte	W06
	.byte	W30
	.byte		        Cn3 , v060
	.byte	W06
	.byte	W06
@ 032   ----------------------------------------
	.byte		        Cn3 , v120
	.byte	W06
	.byte	W42
	.byte		N06   
	.byte	W06
	.byte	W30
	.byte		        Cn3 , v060
	.byte	W06
	.byte	W06
@ 033   ----------------------------------------
	.byte		        Cn3 , v120
	.byte	W06
	.byte	W18
	.byte		N06   
	.byte	W06
	.byte	W18
	.byte		N06   
	.byte	W06
	.byte	W18
	.byte		N06   
	.byte	W06
	.byte	W06
	.byte		N06   
	.byte	W06
	.byte	W03
	.byte		        Cn3 , v040
	.byte	W03
@ 034   ----------------------------------------
	.byte		N03   , Cn3 , v120
	.byte	W03
	.byte	W03
	.byte	W18
	.byte		N06   
	.byte	W06
	.byte	W06
	.byte		        Cn3 , v076
	.byte	W06
	.byte	W03
	.byte		        Cn3 , v040
	.byte	W03
	.byte		N03   , Cn3 , v120
	.byte	W03
	.byte	W03
	.byte	W18
	.byte		N06   
	.byte	W06
	.byte	W06
	.byte		        Cn3 , v076
	.byte	W06
	.byte	W06
@ 035   ----------------------------------------
	.byte		        Cn3 , v120
	.byte	W06
	.byte	W18
	.byte		N06   
	.byte	W06
	.byte	W06
	.byte		        Cn3 , v076
	.byte	W06
	.byte	W03
	.byte		        Cn3 , v040
	.byte	W03
	.byte		N03   , Cn3 , v120
	.byte	W03
	.byte	W03
	.byte	W18
	.byte		N06   
	.byte	W06
	.byte	W06
	.byte		        Cn3 , v076
	.byte	W06
	.byte	W06
@ 036   ----------------------------------------
	.byte		        Cn3 , v120
	.byte	W06
	.byte	W18
	.byte		N06   
	.byte	W06
	.byte	W06
	.byte		        Cn3 , v076
	.byte	W06
	.byte	W03
	.byte		        Cn3 , v040
	.byte	W03
	.byte		N03   , Cn3 , v120
	.byte	W03
	.byte	W03
	.byte	W42
@ 037   ----------------------------------------
	.byte		N06   
	.byte	W06
	.byte	W30
	.byte		        Cn3 , v092
	.byte	W06
	.byte	W06
	.byte		        Cn3 , v120
	.byte	W06
	.byte	W30
	.byte		        Cn3 , v092
	.byte	W06
	.byte	W06
@ 038   ----------------------------------------
	.byte		        Cn3 , v120
	.byte	W06
	.byte	W30
	.byte		        Cn3 , v092
	.byte	W06
	.byte	W06
	.byte		        Cn3 , v120
	.byte	W06
	.byte	W18
	.byte		        Cn3 , v092
	.byte	W06
	.byte	W06
	.byte		N06   
	.byte	W06
	.byte	W06
@ 039   ----------------------------------------
	.byte		        Cn3 , v120
	.byte	W06
	.byte	W30
	.byte		        Cn3 , v092
	.byte	W06
	.byte	W06
	.byte		        Cn3 , v120
	.byte	W06
	.byte	W18
	.byte		        Cn3 , v092
	.byte	W06
	.byte	W06
	.byte		N06   
	.byte	W06
	.byte	W06
@ 040   ----------------------------------------
	.byte		        Cn3 , v120
	.byte	W06
	.byte	W18
	.byte		        Cn3 , v092
	.byte	W06
	.byte	W18
	.byte		        Cn3 , v120
	.byte	W06
	.byte	W18
	.byte		        Cn3 , v092
	.byte	W06
	.byte	W06
	.byte		N06   
	.byte	W06
	.byte	W06
@ 041   ----------------------------------------
	.byte		        Cn3 , v120
	.byte	W06
	.byte	W30
	.byte		        Cn3 , v092
	.byte	W06
	.byte	W06
	.byte		        Cn3 , v120
	.byte	W06
	.byte	W30
	.byte		        Cn3 , v092
	.byte	W06
	.byte	W06
@ 042   ----------------------------------------
	.byte		        Cn3 , v120
	.byte	W06
	.byte	W30
	.byte		        Cn3 , v092
	.byte	W06
	.byte	W06
	.byte		        Cn3 , v120
	.byte	W06
	.byte	W18
	.byte		        Cn3 , v092
	.byte	W06
	.byte	W06
	.byte		N06   
	.byte	W06
	.byte	W06
@ 043   ----------------------------------------
	.byte	FINE

@******************************************************@
	.align	2

treasuretown:
	.byte	16	@ NumTrks
	.byte	0	@ NumBlks
	.byte	treasuretown_pri	@ Priority
	.byte	treasuretown_rev	@ Reverb.

	.word	treasuretown_grp

	.word	treasuretown_1
	.word	treasuretown_2
	.word	treasuretown_3
	.word	treasuretown_4
	.word	treasuretown_5
	.word	treasuretown_6
	.word	treasuretown_7
	.word	treasuretown_8
	.word	treasuretown_9
	.word	treasuretown_10
	.word	treasuretown_11
	.word	treasuretown_12
	.word	treasuretown_13
	.word	treasuretown_14
	.word	treasuretown_15
	.word	treasuretown_16

	.end
