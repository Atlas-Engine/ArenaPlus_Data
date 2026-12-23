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
	built = 1798052358,
	builtText = "2026-12-23 01:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Azeii|spineshatter"] = { 4, 1, -3, 104 },
			["Dapqueue|spineshatter"] = { 4, 0, 15, 104 },
			["Myrtilles|spineshatter"] = { 4, 0, 7, 104 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Azeii|spineshatter"] = { 4, 1, -3, 104 },
			["Dapqueue|spineshatter"] = { 4, 0, 15, 104 },
			["Myrtilles|spineshatter"] = { 4, 0, 7, 104 },
			["Bratly|spineshatter"] = { 0, 1, -22, 284 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Azeii|spineshatter"] = { 4, 1, -3, 104 },
			["Dapqueue|spineshatter"] = { 4, 0, 15, 104 },
			["Myrtilles|spineshatter"] = { 4, 0, 7, 104 },
			["Bratly|spineshatter"] = { 0, 1, -22, 284 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Clivv|spineshatter"] = { 19, 28, -75, 1060 },
			["Daisyqt|spineshatter"] = { 19, 28, -75, 1061 },
			["Mblol|spineshatter"] = { 23, 16, -4, 1059 },
			["Bananagram|spineshatter"] = { 18, 17, -17, 1311 },
			["Egirlshealer|spineshatter"] = { 16, 18, -33, 1345 },
			["Gangstuh|spineshatter"] = { 16, 18, -33, 1347 },
			["Kugellblitz|spineshatter"] = { 13, 17, -90, 1236 },
			["Jaguár|spineshatter"] = { 14, 14, -45, 1365 },
			["Psychapeute|spineshatter"] = { 18, 10, -18, 1237 },
			["Ttsxx|spineshatter"] = { 18, 9, 62, 1243 },
			["Ddrop|spineshatter"] = { 15, 10, 2, 1287 },
			["Keepdistance|spineshatter"] = { 13, 12, -31, 1391 },
			["Quzy|spineshatter"] = { 11, 14, -177, 1323 },
			["Radamsa|spineshatter"] = { 13, 12, -30, 1391 },
			["Brubru|spineshatter"] = { 15, 9, 132, 1206 },
			["Qusy|spineshatter"] = { 11, 13, -142, 1243 },
			["Zeby|spineshatter"] = { 13, 11, -169, 1255 },
			["Firles|spineshatter"] = { 13, 10, -18, 1134 },
			["Lôlgroundit|spineshatter"] = { 13, 10, 46, 1135 },
			["Queterror|spineshatter"] = { 10, 13, 83, 1185 },
			["Nosoxx|thunderstrike"] = { 13, 9, 16, 1279 },
			["Sonickan|thunderstrike"] = { 13, 9, 66, 1247 },
			["Gaspot|spineshatter"] = { 9, 12, -1, 1440 },
			["Guzimir|spineshatter"] = { 14, 5, 14, 1064 },
			["Mdmaxlockx|spineshatter"] = { 9, 10, 7, 1414 },
			["Annoncelight|spineshatter"] = { 10, 6, 22, 1219 },
			["Aphaneprimë|spineshatter"] = { 11, 5, 36, 1388 },
			["Druidcoachxx|spineshatter"] = { 11, 5, 8, 1218 },
			["Crymez|thunderstrike"] = { 6, 8, -30, 1338 },
			["Darcula|thunderstrike"] = { 6, 8, -30, 1334 },
			["Zizzap|spineshatter"] = { 7, 6, 57, 1219 },
			["Delivers|spineshatter"] = { 7, 4, 47, 1402 },
			["Druidcoachx|spineshatter"] = { 7, 4, 47, 1422 },
			["Träkniv|spineshatter"] = { 7, 4, 8, 1185 },
			["Daddybeast|spineshatter"] = { 9, 1, 87, 1155 },
			["Diddyfangirl|spineshatter"] = { 4, 6, -43, 1185 },
			["Drschussmann|spineshatter"] = { 4, 6, -30, 1185 },
			["Feliciaqt|spineshatter"] = { 3, 7, -18, 1297 },
			["Moscuerta|spineshatter"] = { 9, 1, 69, 1155 },
			["Nootnoot|spineshatter"] = { 7, 3, 52, 1365 },
			["Sákuråßurst|spineshatter"] = { 7, 3, 10, 1135 },
			["Shadowteenx|spineshatter"] = { 3, 7, -51, 1185 },
			["Iogaila|spineshatter"] = { 4, 5, -24, 1318 },
			["Izabelyrg|spineshatter"] = { 4, 5, -15, 1232 },
			["Shadøwsfall|thunderstrike"] = { 5, 4, 33, 1405 },
			["Blasttortle|spineshatter"] = { 4, 4, 10, 1357 },
			["Elumge|spineshatter"] = { 3, 5, -52, 1141 },
			["Feynmann|spineshatter"] = { 4, 4, 5, 1357 },
			["Geilegrânny|spineshatter"] = { 4, 4, -14, 1365 },
			["Intent|spineshatter"] = { 3, 5, -41, 1141 },
			["Isityou|spineshatter"] = { 3, 5, -7, 1350 },
			["Nutcracky|spineshatter"] = { 3, 5, -32, 1350 },
			["Xiaohong|spineshatter"] = { 3, 5, -33, 1437 },
			["Forksache|spineshatter"] = { 6, 1, 66, 1291 },
			["Nennx|spineshatter"] = { 6, 1, 65, 1291 },
			["Syztem|spineshatter"] = { 4, 3, -11, 1310 },
			["Weavex|spineshatter"] = { 2, 5, -18, 1365 },
			["Doko|spineshatter"] = { 4, 2, 7, 1420 },
			["Ellilol|thunderstrike"] = { 3, 3, 18, 1381 },
			["Hurtie|spineshatter"] = { 3, 3, 15, 1356 },
			["Walida|spineshatter"] = { 4, 2, 7, 1419 },
			["Zanven|spineshatter"] = { 3, 3, 15, 1326 },
			["Azeii|spineshatter"] = { 4, 1, -3, 104 },
			["Darkmid|spineshatter"] = { 2, 3, -23, 1421 },
			["Fedow|spineshatter"] = { 2, 3, -13, 1365 },
			["Leekar|spineshatter"] = { 1, 4, -49, 1365 },
			["Skylìmìtxd|spineshatter"] = { 2, 3, -29, 1413 },
			["Anla|spineshatter"] = { 4, 0, 34, 1365 },
			["Aziegødx|spineshatter"] = { 4, 0, 23, 1365 },
			["Dapqueue|spineshatter"] = { 4, 0, 15, 104 },
			["Myrtilles|spineshatter"] = { 4, 0, 7, 104 },
			["Scratm|spineshatter"] = { 2, 2, -22, 1365 },
			["Sprö|spineshatter"] = { 3, 0, 37, 1185 },
			["ßéstcømp|spineshatter"] = { 3, 0, 34, 1185 },
			["Bratly|spineshatter"] = { 0, 1, -22, 284 },
		},
		[2] = {
			["Öt|spineshatter"] = { 3, 1, 1, 1185 },
			["ßéstcømp|spineshatter"] = { 3, 1, -12, 1185 },
			["Kekesick|spineshatter"] = { 1, 0, 2, 1347 },
			["Vemma|spineshatter"] = { 1, 0, 6, 1311 },
		},
		[3] = {
			["Deadhost|spineshatter"] = { 19, 1, 119, 1207 },
			["Carapíls|spineshatter"] = { 9, 1, -18, 1206 },
			["Glk|spineshatter"] = { 10, 0, 57, 1365 },
			["Ispøved|spineshatter"] = { 9, 1, 8, 1202 },
			["ßéstcømp|spineshatter"] = { 7, 3, -49, 1183 },
			["Tsukiyou|thunderstrike"] = { 4, 6, -118, 1365 },
			["Brubru|spineshatter"] = { 2, 2, -26, 1052 },
			["Dbeast|spineshatter"] = { 2, 2, -27, 1181 },
		},
	},
}

