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
	built = 1798041563,
	builtText = "2026-12-23 10:59 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Bratly|spineshatter"] = { 0, 1, -22, 104 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Bratly|spineshatter"] = { 0, 1, -22, 104 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Bratly|spineshatter"] = { 0, 1, -22, 104 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Mblol|spineshatter"] = { 30, 25, 1, 879 },
			["Clivv|spineshatter"] = { 19, 28, -75, 880 },
			["Daisyqt|spineshatter"] = { 19, 28, -75, 881 },
			["Bananagram|spineshatter"] = { 18, 17, -17, 1131 },
			["Kugellblitz|spineshatter"] = { 15, 20, -105, 1056 },
			["Egirlshealer|spineshatter"] = { 16, 18, -33, 1165 },
			["Gangstuh|spineshatter"] = { 16, 18, -33, 1167 },
			["Psychapeute|spineshatter"] = { 20, 11, -39, 1057 },
			["Zeby|spineshatter"] = { 16, 13, -206, 1075 },
			["Jaguár|spineshatter"] = { 14, 14, -45, 1185 },
			["Ttsxx|spineshatter"] = { 18, 9, 62, 1063 },
			["Ddrop|spineshatter"] = { 15, 10, 2, 1107 },
			["Keepdistance|spineshatter"] = { 13, 12, -31, 1211 },
			["Quzy|spineshatter"] = { 11, 14, -177, 1143 },
			["Radamsa|spineshatter"] = { 13, 12, -30, 1211 },
			["Brubru|spineshatter"] = { 15, 9, 132, 1026 },
			["Qusy|spineshatter"] = { 11, 13, -142, 1064 },
			["Firles|spineshatter"] = { 13, 10, -18, 954 },
			["Gaspot|spineshatter"] = { 10, 13, -1, 1260 },
			["Lôlgroundit|spineshatter"] = { 13, 10, 46, 955 },
			["Queterror|spineshatter"] = { 10, 13, 83, 1005 },
			["Nimmsi|thunderstrike"] = { 14, 8, 85, 1302 },
			["Nosoxx|thunderstrike"] = { 13, 9, 16, 1099 },
			["Phukkhislife|thunderstrike"] = { 14, 8, 97, 1302 },
			["Sonickan|thunderstrike"] = { 13, 9, 66, 1067 },
			["Syztem|spineshatter"] = { 8, 12, -71, 1130 },
			["Ellilol|thunderstrike"] = { 13, 6, 128, 1201 },
			["Guzimir|spineshatter"] = { 14, 5, 14, 884 },
			["Mdmaxlockx|spineshatter"] = { 9, 10, 7, 1234 },
			["Shadøwsfall|thunderstrike"] = { 13, 6, 128, 1225 },
			["Meramoon|spineshatter"] = { 11, 6, 20, 1261 },
			["Tomatohead|spineshatter"] = { 11, 6, 24, 1283 },
			["Annoncelight|spineshatter"] = { 10, 6, 22, 1039 },
			["Aphaneprimë|spineshatter"] = { 11, 5, 36, 1208 },
			["Druidcoachxx|spineshatter"] = { 11, 5, 8, 1038 },
			["Nutcracky|spineshatter"] = { 7, 9, 8, 1170 },
			["Zizzap|spineshatter"] = { 10, 6, 103, 1039 },
			["Crymez|thunderstrike"] = { 6, 8, -30, 1158 },
			["Darcula|thunderstrike"] = { 6, 8, -30, 1154 },
			["Daddybeast|spineshatter"] = { 9, 4, 57, 975 },
			["Moscuerta|spineshatter"] = { 9, 4, 32, 976 },
			["Hanmeimei|spineshatter"] = { 6, 6, 11, 1299 },
			["Delivers|spineshatter"] = { 7, 4, 47, 1223 },
			["Doko|spineshatter"] = { 4, 7, -60, 1241 },
			["Druidcoachx|spineshatter"] = { 7, 4, 47, 1242 },
			["Shalazar|spineshatter"] = { 5, 6, -19, 1338 },
			["Träkniv|spineshatter"] = { 7, 4, 8, 1005 },
			["Walida|spineshatter"] = { 4, 7, -60, 1239 },
			["Diddyfangirl|spineshatter"] = { 4, 6, -43, 1005 },
			["Drschussmann|spineshatter"] = { 4, 6, -30, 1005 },
			["Feliciaqt|spineshatter"] = { 3, 7, -18, 1118 },
			["Luxani|spineshatter"] = { 3, 7, -26, 1313 },
			["Nootnoot|spineshatter"] = { 7, 3, 52, 1185 },
			["Sákuråßurst|spineshatter"] = { 7, 3, 10, 955 },
			["Shadowteenx|spineshatter"] = { 3, 7, -51, 1005 },
			["Weavex|spineshatter"] = { 3, 7, -23, 1185 },
			["Iogaila|spineshatter"] = { 4, 5, -24, 1138 },
			["Izabelyrg|spineshatter"] = { 4, 5, -15, 1053 },
			["Blasttortle|spineshatter"] = { 4, 4, 10, 1177 },
			["Elumge|spineshatter"] = { 3, 5, -52, 961 },
			["Feynmann|spineshatter"] = { 4, 4, 5, 1177 },
			["Geilegrânny|spineshatter"] = { 4, 4, -14, 1185 },
			["Intent|spineshatter"] = { 3, 5, -41, 961 },
			["Isityou|spineshatter"] = { 3, 5, -7, 1170 },
			["Tearjerkerx|spineshatter"] = { 3, 5, -37, 1332 },
			["Xiaohong|spineshatter"] = { 3, 5, -33, 1257 },
			["Forksache|spineshatter"] = { 6, 1, 66, 1111 },
			["Nennx|spineshatter"] = { 6, 1, 65, 1111 },
			["Hurtie|spineshatter"] = { 3, 3, 15, 1176 },
			["Lotorx|spineshatter"] = { 4, 2, -2, 1288 },
			["Zanven|spineshatter"] = { 3, 3, 15, 1146 },
			["Darkmid|spineshatter"] = { 2, 3, -23, 1241 },
			["Fedow|spineshatter"] = { 2, 3, -13, 1185 },
			["Leekar|spineshatter"] = { 1, 4, -49, 1185 },
			["Skylìmìtxd|spineshatter"] = { 2, 3, -29, 1233 },
			["Venthyr|spineshatter"] = { 3, 2, -19, 1436 },
			["Afrøløck|spineshatter"] = { 2, 2, -6, 1337 },
			["Anla|spineshatter"] = { 4, 0, 34, 1185 },
			["Aziegødx|spineshatter"] = { 4, 0, 23, 1185 },
			["Minpoggers|spineshatter"] = { 1, 3, -39, 1436 },
			["Rootcyclone|spineshatter"] = { 2, 2, -17, 1319 },
			["Scratm|spineshatter"] = { 2, 2, -22, 1185 },
			["Stoneformdif|spineshatter"] = { 1, 3, -30, 1365 },
			["Sprö|spineshatter"] = { 3, 0, 37, 1005 },
			["ßéstcømp|spineshatter"] = { 3, 0, 34, 1005 },
			["Bratly|spineshatter"] = { 0, 1, -22, 104 },
		},
		[2] = {
			["Öt|spineshatter"] = { 3, 1, 1, 1005 },
			["ßéstcømp|spineshatter"] = { 3, 1, -12, 1005 },
			["Kekesick|spineshatter"] = { 1, 0, 2, 1167 },
			["Vemma|spineshatter"] = { 1, 0, 6, 1131 },
		},
		[3] = {
			["Deadhost|spineshatter"] = { 19, 1, 119, 1027 },
			["Carapíls|spineshatter"] = { 9, 1, -18, 1026 },
			["Glk|spineshatter"] = { 10, 0, 57, 1185 },
			["Ispøved|spineshatter"] = { 9, 1, 8, 1022 },
			["ßéstcømp|spineshatter"] = { 7, 3, -49, 1003 },
			["Tsukiyou|thunderstrike"] = { 4, 6, -118, 1185 },
			["Brubru|spineshatter"] = { 2, 2, -26, 872 },
			["Dbeast|spineshatter"] = { 2, 2, -27, 1001 },
		},
	},
}

