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
	built = 1797451155,
	builtText = "2026-12-16 02:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Izabelyrg|spineshatter"] = { 1, 0, 9, 165 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Kugellblitz|spineshatter"] = { 1, 1, -5, 192 },
			["Nutcracky|spineshatter"] = { 1, 1, -1, 218 },
			["Brubru|spineshatter"] = { 0, 1, -12, 230 },
			["Izabelyrg|spineshatter"] = { 1, 0, 9, 165 },
			["Lôlgroundit|spineshatter"] = { 0, 1, -17, 252 },
			["Xiaohong|spineshatter"] = { 1, 0, 10, 205 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Brubru|spineshatter"] = { 6, 5, -38, 230 },
			["Kugellblitz|spineshatter"] = { 1, 1, -5, 192 },
			["Nutcracky|spineshatter"] = { 1, 1, -1, 218 },
			["Izabelyrg|spineshatter"] = { 1, 0, 9, 165 },
			["Lôlgroundit|spineshatter"] = { 0, 1, -17, 252 },
			["Xiaohong|spineshatter"] = { 1, 0, 10, 205 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Clivv|spineshatter"] = { 23, 26, 1, 1184 },
			["Daisyqt|spineshatter"] = { 23, 26, 1, 1182 },
			["Vemma|spineshatter"] = { 19, 22, -32, 1224 },
			["Izabelyrg|spineshatter"] = { 24, 16, 69, 165 },
			["Träkniv|spineshatter"] = { 17, 18, -11, 1228 },
			["Brubru|spineshatter"] = { 17, 8, -20, 230 },
			["Iogaila|spineshatter"] = { 15, 8, 96, 1214 },
			["Quernx|spineshatter"] = { 12, 9, -20, 1341 },
			["Stupidänimal|spineshatter"] = { 12, 9, -12, 1340 },
			["Sprö|spineshatter"] = { 14, 6, 101, 1180 },
			["ßéstcømp|spineshatter"] = { 14, 6, 78, 1180 },
			["Kiirbylølz|thunderstrike"] = { 10, 7, 117, 1427 },
			["Nutcracky|spineshatter"] = { 4, 13, -115, 218 },
			["Skillexe|thunderstrike"] = { 10, 7, 35, 1425 },
			["Sonickan|thunderstrike"] = { 9, 7, -5, 1322 },
			["Bernadotte|thunderstrike"] = { 6, 8, 1, 1310 },
			["Egirlshealer|spineshatter"] = { 6, 8, -11, 1361 },
			["Gangstuh|spineshatter"] = { 6, 8, -11, 1362 },
			["Lôlgroundit|spineshatter"] = { 7, 7, -4, 252 },
			["Monstertilin|thunderstrike"] = { 6, 8, 0, 1245 },
			["Forksache|spineshatter"] = { 7, 6, 11, 1312 },
			["Nennx|spineshatter"] = { 7, 6, 5, 1312 },
			["Tearjerkerx|spineshatter"] = { 7, 5, 7, 1425 },
			["Aphaneprimë|spineshatter"] = { 9, 2, 4, 1341 },
			["Carrÿ|spineshatter"] = { 2, 9, -88, 1422 },
			["Ggnextdisc|spineshatter"] = { 9, 2, 66, 1397 },
			["Lotorx|spineshatter"] = { 9, 2, 43, 1245 },
			["Milevabog|spineshatter"] = { 9, 2, 90, 1398 },
			["Nosoxx|thunderstrike"] = { 6, 5, -8, 1357 },
			["Amahasala|spineshatter"] = { 4, 6, -41, 1245 },
			["Ctrlaltdad|thunderstrike"] = { 5, 5, 5, 1397 },
			["Libertyy|thunderstrike"] = { 5, 5, -93, 1245 },
			["Mdmaxlockx|spineshatter"] = { 8, 2, 8, 1065 },
			["Myrtilles|spineshatter"] = { 7, 3, 46, 1381 },
			["Rotarepmi|thunderstrike"] = { 4, 6, -9, 1382 },
			["Vetó|thunderstrike"] = { 4, 6, -2, 1379 },
			["Luxani|spineshatter"] = { 6, 2, 43, 1425 },
			["Weavex|spineshatter"] = { 6, 2, 47, 1425 },
			["Daddybeast|spineshatter"] = { 6, 1, 26, 1245 },
			["Delivers|spineshatter"] = { 4, 3, 5, 1425 },
			["Moscuerta|spineshatter"] = { 6, 1, 10, 1245 },
			["Kugellblitz|spineshatter"] = { 2, 4, -53, 192 },
			["Nitroshield|spineshatter"] = { 3, 2, 21, 1382 },
			["Sákuråßurst|spineshatter"] = { 4, 0, 0, 1164 },
			["Enhbeastx|spineshatter"] = { 1, 2, -26, 1333 },
			["Ellilol|thunderstrike"] = { 0, 1, -5, 1425 },
			["Xiaohong|spineshatter"] = { 1, 0, 10, 205 },
		},
		[2] = {
			["Matum|spineshatter"] = { 4, 0, 36, 1251 },
			["Soulfacter|spineshatter"] = { 4, 0, 36, 1252 },
			["Brubru|spineshatter"] = { 3, 0, 12, 1425 },
			["Lôlgroundit|spineshatter"] = { 3, 0, 19, 1425 },
			["Palabola|spineshatter"] = { 3, 0, 12, 1425 },
			["Vemma|spineshatter"] = { 1, 2, -26, 1425 },
			["Rethex|thunderstrike"] = { 0, 2, -39, 1425 },
			["Diodexy|spineshatter"] = { 1, 0, 6, 1425 },
			["Ironhound|spineshatter"] = { 1, 0, 6, 1425 },
		},
		[3] = {
			["Brubru|spineshatter"] = { 25, 1, 115, 1244 },
			["Lôlgroundit|spineshatter"] = { 25, 1, 87, 1245 },
			["Palabola|spineshatter"] = { 25, 1, 83, 1245 },
			["Libertyy|thunderstrike"] = { 2, 2, -45, 1245 },
			["Vemma|spineshatter"] = { 1, 1, -17, 1245 },
		},
	},
}

