-- Who has been playing, written by tools\UpdateActivity.ps1. Do not edit by hand.
--
-- Built from the activity log the ladder pass keeps, which records a row each
-- time a character's win or loss count moves between two polls. It costs no
-- requests: every figure here was already paid for by that pass.
--
-- Keyed by the display name exactly as the leaderboard carries it, joined to
-- the log on the generator's side. Do NOT lowercase a name to look it up:
-- Lua's :lower() folds only A-Z and would miss every accented character.
--
-- [hours][bracket]["Name|realm"] = { won, lost, rating moved, minutes ago }
--
-- "Minutes ago" counts back from `built` below, not from now, and it is when
-- the character was last SEEN to have played rather than when they played.
-- The ladder is polled on a timer, so a game is noticed at the next poll --
-- accurate to fifteen minutes on Mists and to the hour on Anniversary.
ArenaPlusData = ArenaPlusData or {}
local ns = ArenaPlusData

ns.ACTIVITY_BY_REGION = ns.ACTIVITY_BY_REGION or {}

ns.ACTIVITY_BY_REGION["tbc-eu"] = {
	built = 1798023557,
	builtText = "2026-12-23 05:59 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Clivv|spineshatter"] = { 19, 28, -75, 580 },
			["Daisyqt|spineshatter"] = { 12, 18, -90, 581 },
			["Firles|spineshatter"] = { 13, 10, -18, 654 },
			["Lôlgroundit|spineshatter"] = { 13, 10, 46, 655 },
			["Guzimir|spineshatter"] = { 14, 5, 14, 584 },
			["Mblol|spineshatter"] = { 14, 5, 69, 579 },
			["Träkniv|spineshatter"] = { 7, 4, 8, 705 },
			["Daddybeast|spineshatter"] = { 9, 1, 87, 675 },
			["Diddyfangirl|spineshatter"] = { 4, 6, -43, 705 },
			["Drschussmann|spineshatter"] = { 4, 6, -30, 705 },
			["Moscuerta|spineshatter"] = { 9, 1, 69, 675 },
			["Sákuråßurst|spineshatter"] = { 7, 3, 10, 655 },
			["Shadowteenx|spineshatter"] = { 3, 7, -51, 705 },
			["Elumge|spineshatter"] = { 3, 5, -52, 661 },
			["Intent|spineshatter"] = { 3, 5, -41, 661 },
			["Queterror|spineshatter"] = { 3, 4, 18, 705 },
			["Sprö|spineshatter"] = { 3, 0, 37, 705 },
			["ßéstcømp|spineshatter"] = { 3, 0, 34, 705 },
		},
		[2] = {
			["Öt|spineshatter"] = { 3, 1, 1, 705 },
			["ßéstcømp|spineshatter"] = { 3, 1, -12, 705 },
		},
		[3] = {
			["ßéstcømp|spineshatter"] = { 7, 3, -49, 703 },
			["Dbeast|spineshatter"] = { 2, 2, -27, 701 },
			["Brubru|spineshatter"] = { 1, 1, -14, 572 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Mblol|spineshatter"] = { 30, 25, 1, 579 },
			["Clivv|spineshatter"] = { 19, 28, -75, 580 },
			["Daisyqt|spineshatter"] = { 19, 28, -75, 581 },
			["Kugellblitz|spineshatter"] = { 16, 22, -110, 756 },
			["Bananagram|spineshatter"] = { 18, 17, -17, 831 },
			["Egirlshealer|spineshatter"] = { 16, 18, -33, 865 },
			["Gangstuh|spineshatter"] = { 16, 18, -33, 867 },
			["Psychapeute|spineshatter"] = { 20, 11, -39, 757 },
			["Zeby|spineshatter"] = { 16, 13, -206, 775 },
			["Jaguár|spineshatter"] = { 14, 14, -45, 885 },
			["Ttsxx|spineshatter"] = { 18, 9, 62, 763 },
			["Ddrop|spineshatter"] = { 15, 10, 2, 807 },
			["Keepdistance|spineshatter"] = { 13, 12, -31, 911 },
			["Quzy|spineshatter"] = { 11, 14, -177, 843 },
			["Radamsa|spineshatter"] = { 13, 12, -30, 911 },
			["Brubru|spineshatter"] = { 15, 9, 132, 726 },
			["Qusy|spineshatter"] = { 11, 13, -142, 763 },
			["Firles|spineshatter"] = { 13, 10, -18, 654 },
			["Gaspot|spineshatter"] = { 10, 13, -1, 959 },
			["Lôlgroundit|spineshatter"] = { 13, 10, 46, 655 },
			["Queterror|spineshatter"] = { 10, 13, 83, 705 },
			["Nimmsi|thunderstrike"] = { 14, 8, 85, 1002 },
			["Nosoxx|thunderstrike"] = { 13, 9, 16, 799 },
			["Phukkhislife|thunderstrike"] = { 14, 8, 97, 1002 },
			["Sonickan|thunderstrike"] = { 13, 9, 66, 767 },
			["Syztem|spineshatter"] = { 8, 12, -71, 830 },
			["Ellilol|thunderstrike"] = { 13, 6, 128, 901 },
			["Guzimir|spineshatter"] = { 14, 5, 14, 584 },
			["Mdmaxlockx|spineshatter"] = { 9, 10, 7, 934 },
			["Shadøwsfall|thunderstrike"] = { 13, 6, 128, 925 },
			["Meramoon|spineshatter"] = { 11, 6, 20, 961 },
			["Tomatohead|spineshatter"] = { 11, 6, 24, 983 },
			["Annoncelight|spineshatter"] = { 10, 6, 22, 739 },
			["Aphaneprimë|spineshatter"] = { 11, 5, 36, 908 },
			["Druidcoachxx|spineshatter"] = { 11, 5, 8, 738 },
			["Nutcracky|spineshatter"] = { 7, 9, 8, 870 },
			["Zizzap|spineshatter"] = { 10, 6, 103, 739 },
			["Crymez|thunderstrike"] = { 6, 8, -30, 858 },
			["Darcula|thunderstrike"] = { 6, 8, -30, 854 },
			["Daddybeast|spineshatter"] = { 9, 4, 57, 675 },
			["Moscuerta|spineshatter"] = { 9, 4, 32, 675 },
			["Hanmeimei|spineshatter"] = { 6, 6, 11, 999 },
			["Cyklarn|spineshatter"] = { 7, 4, 14, 1162 },
			["Delivers|spineshatter"] = { 7, 4, 47, 922 },
			["Doko|spineshatter"] = { 4, 7, -60, 940 },
			["Druidcoachx|spineshatter"] = { 7, 4, 47, 942 },
			["Shalazar|spineshatter"] = { 5, 6, -19, 1038 },
			["Thanora|spineshatter"] = { 7, 4, -8, 1162 },
			["Träkniv|spineshatter"] = { 7, 4, 8, 705 },
			["Walida|spineshatter"] = { 4, 7, -60, 939 },
			["Diddyfangirl|spineshatter"] = { 4, 6, -43, 705 },
			["Drschussmann|spineshatter"] = { 4, 6, -30, 705 },
			["Feliciaqt|spineshatter"] = { 3, 7, -18, 817 },
			["Lotorx|spineshatter"] = { 8, 2, 26, 988 },
			["Luxani|spineshatter"] = { 3, 7, -26, 1013 },
			["Nootnoot|spineshatter"] = { 7, 3, 52, 885 },
			["Sákuråßurst|spineshatter"] = { 7, 3, 10, 655 },
			["Shadowteenx|spineshatter"] = { 3, 7, -51, 705 },
			["Weavex|spineshatter"] = { 3, 7, -23, 885 },
			["Iogaila|spineshatter"] = { 4, 5, -24, 838 },
			["Izabelyrg|spineshatter"] = { 4, 5, -15, 752 },
			["Blasttortle|spineshatter"] = { 4, 4, 10, 877 },
			["Elumge|spineshatter"] = { 3, 5, -52, 661 },
			["Feynmann|spineshatter"] = { 4, 4, 5, 877 },
			["Geilegrânny|spineshatter"] = { 4, 4, -14, 885 },
			["Intent|spineshatter"] = { 3, 5, -41, 661 },
			["Isityou|spineshatter"] = { 3, 5, -7, 870 },
			["Tearjerkerx|spineshatter"] = { 3, 5, -37, 1032 },
			["Xiaohong|spineshatter"] = { 3, 5, -33, 956 },
			["Forksache|spineshatter"] = { 6, 1, 66, 811 },
			["Nennx|spineshatter"] = { 6, 1, 65, 811 },
			["Hurtie|spineshatter"] = { 3, 3, 15, 876 },
			["Zanven|spineshatter"] = { 3, 3, 15, 846 },
			["Darkmid|spineshatter"] = { 2, 3, -23, 941 },
			["Empted|thunderstrike"] = { 0, 5, -36, 1214 },
			["Fedow|spineshatter"] = { 2, 3, -13, 885 },
			["Haxal|thunderstrike"] = { 0, 5, -44, 1221 },
			["Leekar|spineshatter"] = { 1, 4, -49, 885 },
			["Skylìmìtxd|spineshatter"] = { 2, 3, -29, 933 },
			["Venthyr|spineshatter"] = { 3, 2, -19, 1136 },
			["Afrøløck|spineshatter"] = { 2, 2, -6, 1037 },
			["Anla|spineshatter"] = { 4, 0, 34, 885 },
			["Aziegødx|spineshatter"] = { 4, 0, 23, 885 },
			["Exehnp|spineshatter"] = { 4, 0, 21, 1217 },
			["Minpoggers|spineshatter"] = { 1, 3, -39, 1136 },
			["Rootcyclone|spineshatter"] = { 2, 2, -17, 1019 },
			["Scratm|spineshatter"] = { 2, 2, -22, 885 },
			["Stoneformdif|spineshatter"] = { 1, 3, -30, 1065 },
			["Saumagén|spineshatter"] = { 3, 0, 40, 1209 },
			["Sprö|spineshatter"] = { 3, 0, 37, 705 },
			["ßéstcømp|spineshatter"] = { 3, 0, 34, 705 },
		},
		[2] = {
			["Öt|spineshatter"] = { 3, 1, 1, 705 },
			["ßéstcømp|spineshatter"] = { 3, 1, -12, 705 },
			["Kekesick|spineshatter"] = { 1, 0, 2, 867 },
			["Vemma|spineshatter"] = { 1, 0, 6, 831 },
		},
		[3] = {
			["Deadhost|spineshatter"] = { 19, 1, 119, 727 },
			["Carapíls|spineshatter"] = { 9, 1, -18, 726 },
			["Glk|spineshatter"] = { 10, 0, 57, 885 },
			["Ispøved|spineshatter"] = { 9, 1, 8, 722 },
			["ßéstcømp|spineshatter"] = { 7, 3, -49, 703 },
			["Tsukiyou|thunderstrike"] = { 4, 6, -118, 885 },
			["Brubru|spineshatter"] = { 2, 2, -26, 572 },
			["Dbeast|spineshatter"] = { 2, 2, -27, 701 },
		},
	},
}

