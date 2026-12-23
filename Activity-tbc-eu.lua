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
	built = 1798048759,
	builtText = "2026-12-23 12:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Azeii|spineshatter"] = { 4, 1, -3, 44 },
			["Myrtilles|spineshatter"] = { 4, 0, 7, 44 },
			["Dapqueue|spineshatter"] = { 1, 0, 9, 44 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Azeii|spineshatter"] = { 4, 1, -3, 44 },
			["Dapqueue|spineshatter"] = { 4, 0, 15, 44 },
			["Myrtilles|spineshatter"] = { 4, 0, 7, 44 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Azeii|spineshatter"] = { 4, 1, -3, 44 },
			["Dapqueue|spineshatter"] = { 4, 0, 15, 44 },
			["Myrtilles|spineshatter"] = { 4, 0, 7, 44 },
			["Bratly|spineshatter"] = { 0, 1, -22, 224 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Azeii|spineshatter"] = { 4, 1, -3, 44 },
			["Dapqueue|spineshatter"] = { 4, 0, 15, 44 },
			["Myrtilles|spineshatter"] = { 4, 0, 7, 44 },
			["Bratly|spineshatter"] = { 0, 1, -22, 224 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Clivv|spineshatter"] = { 19, 28, -75, 1000 },
			["Daisyqt|spineshatter"] = { 19, 28, -75, 1001 },
			["Mblol|spineshatter"] = { 23, 16, -4, 999 },
			["Bananagram|spineshatter"] = { 18, 17, -17, 1251 },
			["Egirlshealer|spineshatter"] = { 16, 18, -33, 1285 },
			["Gangstuh|spineshatter"] = { 16, 18, -33, 1287 },
			["Kugellblitz|spineshatter"] = { 13, 17, -90, 1176 },
			["Jaguár|spineshatter"] = { 14, 14, -45, 1305 },
			["Psychapeute|spineshatter"] = { 18, 10, -18, 1177 },
			["Ttsxx|spineshatter"] = { 18, 9, 62, 1183 },
			["Zeby|spineshatter"] = { 14, 12, -189, 1195 },
			["Ddrop|spineshatter"] = { 15, 10, 2, 1227 },
			["Keepdistance|spineshatter"] = { 13, 12, -31, 1331 },
			["Quzy|spineshatter"] = { 11, 14, -177, 1263 },
			["Radamsa|spineshatter"] = { 13, 12, -30, 1331 },
			["Brubru|spineshatter"] = { 15, 9, 132, 1146 },
			["Qusy|spineshatter"] = { 11, 13, -142, 1183 },
			["Firles|spineshatter"] = { 13, 10, -18, 1074 },
			["Lôlgroundit|spineshatter"] = { 13, 10, 46, 1075 },
			["Queterror|spineshatter"] = { 10, 13, 83, 1125 },
			["Nosoxx|thunderstrike"] = { 13, 9, 16, 1219 },
			["Sonickan|thunderstrike"] = { 13, 9, 66, 1187 },
			["Gaspot|spineshatter"] = { 9, 12, -1, 1380 },
			["Ellilol|thunderstrike"] = { 13, 6, 128, 1321 },
			["Guzimir|spineshatter"] = { 14, 5, 14, 1004 },
			["Mdmaxlockx|spineshatter"] = { 9, 10, 7, 1354 },
			["Shadøwsfall|thunderstrike"] = { 13, 6, 128, 1345 },
			["Annoncelight|spineshatter"] = { 10, 6, 22, 1159 },
			["Aphaneprimë|spineshatter"] = { 11, 5, 36, 1328 },
			["Druidcoachxx|spineshatter"] = { 11, 5, 8, 1158 },
			["Zizzap|spineshatter"] = { 10, 6, 103, 1159 },
			["Crymez|thunderstrike"] = { 6, 8, -30, 1278 },
			["Darcula|thunderstrike"] = { 6, 8, -30, 1274 },
			["Hanmeimei|spineshatter"] = { 6, 6, 11, 1419 },
			["Meramoon|spineshatter"] = { 7, 5, 6, 1381 },
			["Nimmsi|thunderstrike"] = { 8, 4, 35, 1422 },
			["Phukkhislife|thunderstrike"] = { 8, 4, 41, 1422 },
			["Tomatohead|spineshatter"] = { 7, 5, 9, 1403 },
			["Delivers|spineshatter"] = { 7, 4, 47, 1342 },
			["Doko|spineshatter"] = { 4, 7, -60, 1361 },
			["Druidcoachx|spineshatter"] = { 7, 4, 47, 1362 },
			["Träkniv|spineshatter"] = { 7, 4, 8, 1125 },
			["Walida|spineshatter"] = { 4, 7, -60, 1359 },
			["Daddybeast|spineshatter"] = { 9, 1, 87, 1095 },
			["Diddyfangirl|spineshatter"] = { 4, 6, -43, 1125 },
			["Drschussmann|spineshatter"] = { 4, 6, -30, 1125 },
			["Feliciaqt|spineshatter"] = { 3, 7, -18, 1238 },
			["Moscuerta|spineshatter"] = { 9, 1, 69, 1095 },
			["Nootnoot|spineshatter"] = { 7, 3, 52, 1305 },
			["Sákuråßurst|spineshatter"] = { 7, 3, 10, 1075 },
			["Shadowteenx|spineshatter"] = { 3, 7, -51, 1125 },
			["Iogaila|spineshatter"] = { 4, 5, -24, 1258 },
			["Izabelyrg|spineshatter"] = { 4, 5, -15, 1172 },
			["Blasttortle|spineshatter"] = { 4, 4, 10, 1297 },
			["Elumge|spineshatter"] = { 3, 5, -52, 1081 },
			["Feynmann|spineshatter"] = { 4, 4, 5, 1297 },
			["Geilegrânny|spineshatter"] = { 4, 4, -14, 1305 },
			["Intent|spineshatter"] = { 3, 5, -41, 1081 },
			["Isityou|spineshatter"] = { 3, 5, -7, 1290 },
			["Nutcracky|spineshatter"] = { 3, 5, -32, 1290 },
			["Xiaohong|spineshatter"] = { 3, 5, -33, 1377 },
			["Forksache|spineshatter"] = { 6, 1, 66, 1231 },
			["Luxani|spineshatter"] = { 2, 5, -20, 1433 },
			["Nennx|spineshatter"] = { 6, 1, 65, 1231 },
			["Syztem|spineshatter"] = { 4, 3, -11, 1250 },
			["Weavex|spineshatter"] = { 2, 5, -18, 1305 },
			["Hurtie|spineshatter"] = { 3, 3, 15, 1296 },
			["Lotorx|spineshatter"] = { 4, 2, -2, 1408 },
			["Zanven|spineshatter"] = { 3, 3, 15, 1266 },
			["Azeii|spineshatter"] = { 4, 1, -3, 44 },
			["Darkmid|spineshatter"] = { 2, 3, -23, 1361 },
			["Fedow|spineshatter"] = { 2, 3, -13, 1305 },
			["Leekar|spineshatter"] = { 1, 4, -49, 1305 },
			["Skylìmìtxd|spineshatter"] = { 2, 3, -29, 1353 },
			["Anla|spineshatter"] = { 4, 0, 34, 1305 },
			["Aziegødx|spineshatter"] = { 4, 0, 23, 1305 },
			["Dapqueue|spineshatter"] = { 4, 0, 15, 44 },
			["Myrtilles|spineshatter"] = { 4, 0, 7, 44 },
			["Scratm|spineshatter"] = { 2, 2, -22, 1305 },
			["Sprö|spineshatter"] = { 3, 0, 37, 1125 },
			["ßéstcømp|spineshatter"] = { 3, 0, 34, 1125 },
			["Bratly|spineshatter"] = { 0, 1, -22, 224 },
			["Rootcyclone|spineshatter"] = { 1, 0, 6, 1439 },
		},
		[2] = {
			["Öt|spineshatter"] = { 3, 1, 1, 1125 },
			["ßéstcømp|spineshatter"] = { 3, 1, -12, 1125 },
			["Kekesick|spineshatter"] = { 1, 0, 2, 1287 },
			["Vemma|spineshatter"] = { 1, 0, 6, 1251 },
		},
		[3] = {
			["Deadhost|spineshatter"] = { 19, 1, 119, 1147 },
			["Carapíls|spineshatter"] = { 9, 1, -18, 1146 },
			["Glk|spineshatter"] = { 10, 0, 57, 1305 },
			["Ispøved|spineshatter"] = { 9, 1, 8, 1142 },
			["ßéstcømp|spineshatter"] = { 7, 3, -49, 1123 },
			["Tsukiyou|thunderstrike"] = { 4, 6, -118, 1305 },
			["Brubru|spineshatter"] = { 2, 2, -26, 992 },
			["Dbeast|spineshatter"] = { 2, 2, -27, 1121 },
		},
	},
}

