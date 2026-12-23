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
	built = 1798034364,
	builtText = "2026-12-23 08:59 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
	},
	[12] = {  -- the last 12 hour(s)
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Mblol|spineshatter"] = { 30, 25, 1, 759 },
			["Clivv|spineshatter"] = { 19, 28, -75, 760 },
			["Daisyqt|spineshatter"] = { 19, 28, -75, 761 },
			["Kugellblitz|spineshatter"] = { 16, 22, -110, 936 },
			["Bananagram|spineshatter"] = { 18, 17, -17, 1011 },
			["Egirlshealer|spineshatter"] = { 16, 18, -33, 1045 },
			["Gangstuh|spineshatter"] = { 16, 18, -33, 1047 },
			["Psychapeute|spineshatter"] = { 20, 11, -39, 937 },
			["Zeby|spineshatter"] = { 16, 13, -206, 955 },
			["Jaguár|spineshatter"] = { 14, 14, -45, 1065 },
			["Ttsxx|spineshatter"] = { 18, 9, 62, 943 },
			["Ddrop|spineshatter"] = { 15, 10, 2, 987 },
			["Keepdistance|spineshatter"] = { 13, 12, -31, 1091 },
			["Quzy|spineshatter"] = { 11, 14, -177, 1023 },
			["Radamsa|spineshatter"] = { 13, 12, -30, 1091 },
			["Brubru|spineshatter"] = { 15, 9, 132, 906 },
			["Qusy|spineshatter"] = { 11, 13, -142, 944 },
			["Firles|spineshatter"] = { 13, 10, -18, 834 },
			["Gaspot|spineshatter"] = { 10, 13, -1, 1140 },
			["Lôlgroundit|spineshatter"] = { 13, 10, 46, 835 },
			["Queterror|spineshatter"] = { 10, 13, 83, 885 },
			["Nimmsi|thunderstrike"] = { 14, 8, 85, 1182 },
			["Nosoxx|thunderstrike"] = { 13, 9, 16, 979 },
			["Phukkhislife|thunderstrike"] = { 14, 8, 97, 1182 },
			["Sonickan|thunderstrike"] = { 13, 9, 66, 947 },
			["Syztem|spineshatter"] = { 8, 12, -71, 1010 },
			["Ellilol|thunderstrike"] = { 13, 6, 128, 1081 },
			["Guzimir|spineshatter"] = { 14, 5, 14, 764 },
			["Mdmaxlockx|spineshatter"] = { 9, 10, 7, 1114 },
			["Shadøwsfall|thunderstrike"] = { 13, 6, 128, 1105 },
			["Meramoon|spineshatter"] = { 11, 6, 20, 1141 },
			["Tomatohead|spineshatter"] = { 11, 6, 24, 1163 },
			["Annoncelight|spineshatter"] = { 10, 6, 22, 919 },
			["Aphaneprimë|spineshatter"] = { 11, 5, 36, 1088 },
			["Druidcoachxx|spineshatter"] = { 11, 5, 8, 918 },
			["Nutcracky|spineshatter"] = { 7, 9, 8, 1050 },
			["Zizzap|spineshatter"] = { 10, 6, 103, 919 },
			["Crymez|thunderstrike"] = { 6, 8, -30, 1038 },
			["Darcula|thunderstrike"] = { 6, 8, -30, 1034 },
			["Daddybeast|spineshatter"] = { 9, 4, 57, 855 },
			["Moscuerta|spineshatter"] = { 9, 4, 32, 856 },
			["Hanmeimei|spineshatter"] = { 6, 6, 11, 1179 },
			["Cyklarn|spineshatter"] = { 7, 4, 14, 1342 },
			["Delivers|spineshatter"] = { 7, 4, 47, 1103 },
			["Doko|spineshatter"] = { 4, 7, -60, 1121 },
			["Druidcoachx|spineshatter"] = { 7, 4, 47, 1122 },
			["Shalazar|spineshatter"] = { 5, 6, -19, 1218 },
			["Thanora|spineshatter"] = { 7, 4, -8, 1342 },
			["Träkniv|spineshatter"] = { 7, 4, 8, 885 },
			["Walida|spineshatter"] = { 4, 7, -60, 1119 },
			["Diddyfangirl|spineshatter"] = { 4, 6, -43, 885 },
			["Drschussmann|spineshatter"] = { 4, 6, -30, 885 },
			["Feliciaqt|spineshatter"] = { 3, 7, -18, 998 },
			["Lotorx|spineshatter"] = { 8, 2, 26, 1168 },
			["Luxani|spineshatter"] = { 3, 7, -26, 1193 },
			["Nootnoot|spineshatter"] = { 7, 3, 52, 1065 },
			["Sákuråßurst|spineshatter"] = { 7, 3, 10, 835 },
			["Shadowteenx|spineshatter"] = { 3, 7, -51, 885 },
			["Weavex|spineshatter"] = { 3, 7, -23, 1065 },
			["Iogaila|spineshatter"] = { 4, 5, -24, 1018 },
			["Izabelyrg|spineshatter"] = { 4, 5, -15, 933 },
			["Blasttortle|spineshatter"] = { 4, 4, 10, 1057 },
			["Elumge|spineshatter"] = { 3, 5, -52, 841 },
			["Feynmann|spineshatter"] = { 4, 4, 5, 1057 },
			["Geilegrânny|spineshatter"] = { 4, 4, -14, 1065 },
			["Intent|spineshatter"] = { 3, 5, -41, 841 },
			["Isityou|spineshatter"] = { 3, 5, -7, 1050 },
			["Tearjerkerx|spineshatter"] = { 3, 5, -37, 1212 },
			["Xiaohong|spineshatter"] = { 3, 5, -33, 1137 },
			["Forksache|spineshatter"] = { 6, 1, 66, 991 },
			["Nennx|spineshatter"] = { 6, 1, 65, 991 },
			["Hurtie|spineshatter"] = { 3, 3, 15, 1056 },
			["Zanven|spineshatter"] = { 3, 3, 15, 1026 },
			["Darkmid|spineshatter"] = { 2, 3, -23, 1121 },
			["Empted|thunderstrike"] = { 0, 5, -36, 1394 },
			["Fedow|spineshatter"] = { 2, 3, -13, 1065 },
			["Haxal|thunderstrike"] = { 0, 5, -44, 1401 },
			["Leekar|spineshatter"] = { 1, 4, -49, 1065 },
			["Skylìmìtxd|spineshatter"] = { 2, 3, -29, 1113 },
			["Venthyr|spineshatter"] = { 3, 2, -19, 1316 },
			["Afrøløck|spineshatter"] = { 2, 2, -6, 1217 },
			["Anla|spineshatter"] = { 4, 0, 34, 1065 },
			["Aziegødx|spineshatter"] = { 4, 0, 23, 1065 },
			["Exehnp|spineshatter"] = { 4, 0, 21, 1397 },
			["Minpoggers|spineshatter"] = { 1, 3, -39, 1316 },
			["Rootcyclone|spineshatter"] = { 2, 2, -17, 1200 },
			["Scratm|spineshatter"] = { 2, 2, -22, 1065 },
			["Stoneformdif|spineshatter"] = { 1, 3, -30, 1245 },
			["Saumagén|spineshatter"] = { 3, 0, 40, 1389 },
			["Sprö|spineshatter"] = { 3, 0, 37, 885 },
			["ßéstcømp|spineshatter"] = { 3, 0, 34, 885 },
		},
		[2] = {
			["Öt|spineshatter"] = { 3, 1, 1, 885 },
			["ßéstcømp|spineshatter"] = { 3, 1, -12, 885 },
			["Kekesick|spineshatter"] = { 1, 0, 2, 1047 },
			["Vemma|spineshatter"] = { 1, 0, 6, 1011 },
		},
		[3] = {
			["Deadhost|spineshatter"] = { 19, 1, 119, 907 },
			["Carapíls|spineshatter"] = { 9, 1, -18, 906 },
			["Glk|spineshatter"] = { 10, 0, 57, 1065 },
			["Ispøved|spineshatter"] = { 9, 1, 8, 902 },
			["ßéstcømp|spineshatter"] = { 7, 3, -49, 883 },
			["Tsukiyou|thunderstrike"] = { 4, 6, -118, 1065 },
			["Brubru|spineshatter"] = { 2, 2, -26, 752 },
			["Dbeast|spineshatter"] = { 2, 2, -27, 881 },
		},
	},
}

