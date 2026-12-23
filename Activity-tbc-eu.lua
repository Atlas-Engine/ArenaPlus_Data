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
	built = 1798055959,
	builtText = "2026-12-23 02:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Mblol|spineshatter"] = { 3, 0, 11, 54 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Azeii|spineshatter"] = { 4, 1, -3, 164 },
			["Myrtilles|spineshatter"] = { 4, 0, 7, 164 },
			["Mblol|spineshatter"] = { 3, 0, 11, 54 },
			["Dapqueue|spineshatter"] = { 1, 0, 9, 164 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Azeii|spineshatter"] = { 4, 1, -3, 164 },
			["Dapqueue|spineshatter"] = { 4, 0, 15, 164 },
			["Myrtilles|spineshatter"] = { 4, 0, 7, 164 },
			["Mblol|spineshatter"] = { 3, 0, 11, 54 },
			["Bratly|spineshatter"] = { 0, 1, -22, 344 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Azeii|spineshatter"] = { 4, 1, -3, 164 },
			["Dapqueue|spineshatter"] = { 4, 0, 15, 164 },
			["Myrtilles|spineshatter"] = { 4, 0, 7, 164 },
			["Mblol|spineshatter"] = { 3, 0, 11, 54 },
			["Bratly|spineshatter"] = { 0, 1, -22, 344 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Clivv|spineshatter"] = { 19, 28, -75, 1120 },
			["Daisyqt|spineshatter"] = { 19, 28, -75, 1121 },
			["Egirlshealer|spineshatter"] = { 16, 18, -33, 1405 },
			["Jaguár|spineshatter"] = { 14, 14, -45, 1425 },
			["Psychapeute|spineshatter"] = { 18, 10, -18, 1297 },
			["Ttsxx|spineshatter"] = { 18, 9, 62, 1303 },
			["Quzy|spineshatter"] = { 11, 14, -177, 1383 },
			["Brubru|spineshatter"] = { 15, 9, 132, 1266 },
			["Ddrop|spineshatter"] = { 14, 10, -1, 1347 },
			["Qusy|spineshatter"] = { 11, 13, -142, 1303 },
			["Firles|spineshatter"] = { 13, 10, -18, 1194 },
			["Lôlgroundit|spineshatter"] = { 13, 10, 46, 1195 },
			["Queterror|spineshatter"] = { 10, 13, 83, 1245 },
			["Zeby|spineshatter"] = { 13, 10, -157, 1315 },
			["Mblol|spineshatter"] = { 17, 5, 80, 54 },
			["Nosoxx|thunderstrike"] = { 13, 9, 16, 1339 },
			["Sonickan|thunderstrike"] = { 13, 9, 66, 1307 },
			["Guzimir|spineshatter"] = { 14, 5, 14, 1124 },
			["Annoncelight|spineshatter"] = { 10, 6, 22, 1279 },
			["Druidcoachxx|spineshatter"] = { 11, 5, 8, 1278 },
			["Kugellblitz|spineshatter"] = { 7, 8, -53, 1296 },
			["Crymez|thunderstrike"] = { 6, 8, -30, 1398 },
			["Darcula|thunderstrike"] = { 6, 8, -30, 1394 },
			["Gangstuh|spineshatter"] = { 5, 8, -36, 1407 },
			["Zizzap|spineshatter"] = { 7, 6, 57, 1279 },
			["Träkniv|spineshatter"] = { 7, 4, 8, 1245 },
			["Daddybeast|spineshatter"] = { 9, 1, 87, 1215 },
			["Diddyfangirl|spineshatter"] = { 4, 6, -43, 1245 },
			["Drschussmann|spineshatter"] = { 4, 6, -30, 1245 },
			["Feliciaqt|spineshatter"] = { 3, 7, -18, 1358 },
			["Moscuerta|spineshatter"] = { 9, 1, 69, 1215 },
			["Nootnoot|spineshatter"] = { 7, 3, 52, 1425 },
			["Sákuråßurst|spineshatter"] = { 7, 3, 10, 1195 },
			["Shadowteenx|spineshatter"] = { 3, 7, -51, 1245 },
			["Iogaila|spineshatter"] = { 4, 5, -24, 1378 },
			["Izabelyrg|spineshatter"] = { 4, 5, -15, 1292 },
			["Blasttortle|spineshatter"] = { 4, 4, 10, 1417 },
			["Elumge|spineshatter"] = { 3, 5, -52, 1201 },
			["Feynmann|spineshatter"] = { 4, 4, 5, 1417 },
			["Geilegrânny|spineshatter"] = { 4, 4, -14, 1425 },
			["Intent|spineshatter"] = { 3, 5, -41, 1201 },
			["Isityou|spineshatter"] = { 3, 5, -7, 1410 },
			["Nutcracky|spineshatter"] = { 3, 5, -32, 1410 },
			["Bananagram|spineshatter"] = { 4, 3, 25, 1371 },
			["Forksache|spineshatter"] = { 6, 1, 66, 1351 },
			["Nennx|spineshatter"] = { 6, 1, 65, 1351 },
			["Syztem|spineshatter"] = { 4, 3, -11, 1370 },
			["Weavex|spineshatter"] = { 2, 5, -18, 1425 },
			["Hurtie|spineshatter"] = { 3, 3, 15, 1416 },
			["Zanven|spineshatter"] = { 3, 3, 15, 1386 },
			["Azeii|spineshatter"] = { 4, 1, -3, 164 },
			["Fedow|spineshatter"] = { 2, 3, -13, 1425 },
			["Leekar|spineshatter"] = { 1, 4, -49, 1425 },
			["Anla|spineshatter"] = { 4, 0, 34, 1425 },
			["Aziegødx|spineshatter"] = { 4, 0, 23, 1425 },
			["Dapqueue|spineshatter"] = { 4, 0, 15, 164 },
			["Myrtilles|spineshatter"] = { 4, 0, 7, 164 },
			["Scratm|spineshatter"] = { 2, 2, -22, 1425 },
			["Sprö|spineshatter"] = { 3, 0, 37, 1245 },
			["ßéstcømp|spineshatter"] = { 3, 0, 34, 1245 },
			["Bratly|spineshatter"] = { 0, 1, -22, 344 },
		},
		[2] = {
			["Öt|spineshatter"] = { 3, 1, 1, 1245 },
			["ßéstcømp|spineshatter"] = { 3, 1, -12, 1245 },
			["Kekesick|spineshatter"] = { 1, 0, 2, 1407 },
			["Vemma|spineshatter"] = { 1, 0, 6, 1371 },
		},
		[3] = {
			["Deadhost|spineshatter"] = { 19, 1, 119, 1267 },
			["Carapíls|spineshatter"] = { 9, 1, -18, 1266 },
			["Glk|spineshatter"] = { 10, 0, 57, 1425 },
			["Ispøved|spineshatter"] = { 9, 1, 8, 1262 },
			["ßéstcømp|spineshatter"] = { 7, 3, -49, 1243 },
			["Tsukiyou|thunderstrike"] = { 4, 6, -118, 1425 },
			["Brubru|spineshatter"] = { 2, 2, -26, 1112 },
			["Dbeast|spineshatter"] = { 2, 2, -27, 1241 },
		},
	},
}

