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
	built = 1798045155,
	builtText = "2026-12-23 11:59 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Bratly|spineshatter"] = { 0, 1, -22, 164 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Bratly|spineshatter"] = { 0, 1, -22, 164 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Bratly|spineshatter"] = { 0, 1, -22, 164 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Clivv|spineshatter"] = { 19, 28, -75, 940 },
			["Daisyqt|spineshatter"] = { 19, 28, -75, 941 },
			["Mblol|spineshatter"] = { 23, 16, -4, 939 },
			["Bananagram|spineshatter"] = { 18, 17, -17, 1191 },
			["Kugellblitz|spineshatter"] = { 15, 20, -105, 1116 },
			["Egirlshealer|spineshatter"] = { 16, 18, -33, 1225 },
			["Gangstuh|spineshatter"] = { 16, 18, -33, 1227 },
			["Jaguár|spineshatter"] = { 14, 14, -45, 1245 },
			["Psychapeute|spineshatter"] = { 18, 10, -18, 1117 },
			["Ttsxx|spineshatter"] = { 18, 9, 62, 1123 },
			["Zeby|spineshatter"] = { 14, 12, -189, 1135 },
			["Ddrop|spineshatter"] = { 15, 10, 2, 1167 },
			["Keepdistance|spineshatter"] = { 13, 12, -31, 1271 },
			["Quzy|spineshatter"] = { 11, 14, -177, 1203 },
			["Radamsa|spineshatter"] = { 13, 12, -30, 1271 },
			["Brubru|spineshatter"] = { 15, 9, 132, 1086 },
			["Qusy|spineshatter"] = { 11, 13, -142, 1123 },
			["Firles|spineshatter"] = { 13, 10, -18, 1014 },
			["Gaspot|spineshatter"] = { 10, 13, -1, 1319 },
			["Lôlgroundit|spineshatter"] = { 13, 10, 46, 1015 },
			["Queterror|spineshatter"] = { 10, 13, 83, 1065 },
			["Nosoxx|thunderstrike"] = { 13, 9, 16, 1159 },
			["Sonickan|thunderstrike"] = { 13, 9, 66, 1127 },
			["Ellilol|thunderstrike"] = { 13, 6, 128, 1261 },
			["Guzimir|spineshatter"] = { 14, 5, 14, 944 },
			["Mdmaxlockx|spineshatter"] = { 9, 10, 7, 1294 },
			["Shadøwsfall|thunderstrike"] = { 13, 6, 128, 1285 },
			["Meramoon|spineshatter"] = { 11, 6, 20, 1321 },
			["Tomatohead|spineshatter"] = { 11, 6, 24, 1343 },
			["Annoncelight|spineshatter"] = { 10, 6, 22, 1099 },
			["Aphaneprimë|spineshatter"] = { 11, 5, 36, 1268 },
			["Druidcoachxx|spineshatter"] = { 11, 5, 8, 1098 },
			["Zizzap|spineshatter"] = { 10, 6, 103, 1099 },
			["Nimmsi|thunderstrike"] = { 10, 5, 48, 1362 },
			["Phukkhislife|thunderstrike"] = { 10, 5, 56, 1362 },
			["Crymez|thunderstrike"] = { 6, 8, -30, 1218 },
			["Darcula|thunderstrike"] = { 6, 8, -30, 1214 },
			["Daddybeast|spineshatter"] = { 9, 4, 57, 1035 },
			["Moscuerta|spineshatter"] = { 9, 4, 32, 1035 },
			["Hanmeimei|spineshatter"] = { 6, 6, 11, 1359 },
			["Delivers|spineshatter"] = { 7, 4, 47, 1282 },
			["Doko|spineshatter"] = { 4, 7, -60, 1300 },
			["Druidcoachx|spineshatter"] = { 7, 4, 47, 1302 },
			["Shalazar|spineshatter"] = { 5, 6, -19, 1398 },
			["Träkniv|spineshatter"] = { 7, 4, 8, 1065 },
			["Walida|spineshatter"] = { 4, 7, -60, 1299 },
			["Diddyfangirl|spineshatter"] = { 4, 6, -43, 1065 },
			["Drschussmann|spineshatter"] = { 4, 6, -30, 1065 },
			["Feliciaqt|spineshatter"] = { 3, 7, -18, 1177 },
			["Luxani|spineshatter"] = { 3, 7, -26, 1373 },
			["Nootnoot|spineshatter"] = { 7, 3, 52, 1245 },
			["Sákuråßurst|spineshatter"] = { 7, 3, 10, 1015 },
			["Shadowteenx|spineshatter"] = { 3, 7, -51, 1065 },
			["Weavex|spineshatter"] = { 3, 7, -23, 1245 },
			["Iogaila|spineshatter"] = { 4, 5, -24, 1198 },
			["Izabelyrg|spineshatter"] = { 4, 5, -15, 1112 },
			["Blasttortle|spineshatter"] = { 4, 4, 10, 1237 },
			["Elumge|spineshatter"] = { 3, 5, -52, 1020 },
			["Feynmann|spineshatter"] = { 4, 4, 5, 1236 },
			["Geilegrânny|spineshatter"] = { 4, 4, -14, 1245 },
			["Intent|spineshatter"] = { 3, 5, -41, 1021 },
			["Isityou|spineshatter"] = { 3, 5, -7, 1230 },
			["Nutcracky|spineshatter"] = { 3, 5, -32, 1230 },
			["Tearjerkerx|spineshatter"] = { 3, 5, -37, 1392 },
			["Xiaohong|spineshatter"] = { 3, 5, -33, 1316 },
			["Forksache|spineshatter"] = { 6, 1, 66, 1171 },
			["Nennx|spineshatter"] = { 6, 1, 65, 1171 },
			["Syztem|spineshatter"] = { 4, 3, -11, 1190 },
			["Hurtie|spineshatter"] = { 3, 3, 15, 1236 },
			["Lotorx|spineshatter"] = { 4, 2, -2, 1348 },
			["Zanven|spineshatter"] = { 3, 3, 15, 1206 },
			["Darkmid|spineshatter"] = { 2, 3, -23, 1301 },
			["Fedow|spineshatter"] = { 2, 3, -13, 1245 },
			["Leekar|spineshatter"] = { 1, 4, -49, 1245 },
			["Skylìmìtxd|spineshatter"] = { 2, 3, -29, 1293 },
			["Afrøløck|spineshatter"] = { 2, 2, -6, 1397 },
			["Anla|spineshatter"] = { 4, 0, 34, 1245 },
			["Aziegødx|spineshatter"] = { 4, 0, 23, 1245 },
			["Rootcyclone|spineshatter"] = { 2, 2, -17, 1379 },
			["Scratm|spineshatter"] = { 2, 2, -22, 1245 },
			["Stoneformdif|spineshatter"] = { 1, 3, -30, 1425 },
			["Sprö|spineshatter"] = { 3, 0, 37, 1065 },
			["ßéstcømp|spineshatter"] = { 3, 0, 34, 1065 },
			["Bratly|spineshatter"] = { 0, 1, -22, 164 },
		},
		[2] = {
			["Öt|spineshatter"] = { 3, 1, 1, 1065 },
			["ßéstcømp|spineshatter"] = { 3, 1, -12, 1065 },
			["Kekesick|spineshatter"] = { 1, 0, 2, 1227 },
			["Vemma|spineshatter"] = { 1, 0, 6, 1191 },
		},
		[3] = {
			["Deadhost|spineshatter"] = { 19, 1, 119, 1086 },
			["Carapíls|spineshatter"] = { 9, 1, -18, 1086 },
			["Glk|spineshatter"] = { 10, 0, 57, 1245 },
			["Ispøved|spineshatter"] = { 9, 1, 8, 1081 },
			["ßéstcømp|spineshatter"] = { 7, 3, -49, 1063 },
			["Tsukiyou|thunderstrike"] = { 4, 6, -118, 1245 },
			["Brubru|spineshatter"] = { 2, 2, -26, 932 },
			["Dbeast|spineshatter"] = { 2, 2, -27, 1061 },
		},
	},
}

