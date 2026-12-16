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
	built = 1797447558,
	builtText = "2026-12-16 01:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Kugellblitz|spineshatter"] = { 1, 1, -5, 132 },
			["Nutcracky|spineshatter"] = { 1, 1, -1, 159 },
			["Brubru|spineshatter"] = { 0, 1, -12, 170 },
			["Izabelyrg|spineshatter"] = { 1, 0, 9, 105 },
			["Xiaohong|spineshatter"] = { 1, 0, 10, 145 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Kugellblitz|spineshatter"] = { 1, 1, -5, 132 },
			["Nutcracky|spineshatter"] = { 1, 1, -1, 159 },
			["Brubru|spineshatter"] = { 0, 1, -12, 170 },
			["Izabelyrg|spineshatter"] = { 1, 0, 9, 105 },
			["Lôlgroundit|spineshatter"] = { 0, 1, -17, 192 },
			["Xiaohong|spineshatter"] = { 1, 0, 10, 145 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Brubru|spineshatter"] = { 6, 5, -38, 170 },
			["Kugellblitz|spineshatter"] = { 1, 1, -5, 132 },
			["Nutcracky|spineshatter"] = { 1, 1, -1, 159 },
			["Izabelyrg|spineshatter"] = { 1, 0, 9, 105 },
			["Lôlgroundit|spineshatter"] = { 0, 1, -17, 192 },
			["Xiaohong|spineshatter"] = { 1, 0, 10, 145 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Clivv|spineshatter"] = { 23, 26, 1, 1124 },
			["Daisyqt|spineshatter"] = { 23, 26, 1, 1122 },
			["Vemma|spineshatter"] = { 19, 22, -32, 1164 },
			["Izabelyrg|spineshatter"] = { 24, 16, 69, 105 },
			["Träkniv|spineshatter"] = { 17, 18, -11, 1168 },
			["Brubru|spineshatter"] = { 17, 8, -20, 170 },
			["Iogaila|spineshatter"] = { 15, 8, 96, 1154 },
			["Quernx|spineshatter"] = { 12, 9, -20, 1281 },
			["Stupidänimal|spineshatter"] = { 12, 9, -12, 1280 },
			["Sprö|spineshatter"] = { 14, 6, 101, 1120 },
			["ßéstcømp|spineshatter"] = { 14, 6, 78, 1120 },
			["Kiirbylølz|thunderstrike"] = { 10, 7, 117, 1367 },
			["Nutcracky|spineshatter"] = { 4, 13, -115, 159 },
			["Skillexe|thunderstrike"] = { 10, 7, 35, 1365 },
			["Xiaohong|spineshatter"] = { 9, 8, 5, 145 },
			["Sonickan|thunderstrike"] = { 9, 7, -5, 1262 },
			["Bernadotte|thunderstrike"] = { 6, 8, 1, 1250 },
			["Egirlshealer|spineshatter"] = { 6, 8, -11, 1301 },
			["Gangstuh|spineshatter"] = { 6, 8, -11, 1302 },
			["Lôlgroundit|spineshatter"] = { 7, 7, -4, 192 },
			["Monstertilin|thunderstrike"] = { 6, 8, 0, 1185 },
			["Forksache|spineshatter"] = { 7, 6, 11, 1252 },
			["Meramoon|spineshatter"] = { 11, 2, 39, 1408 },
			["Nennx|spineshatter"] = { 7, 6, 5, 1252 },
			["Tomatohead|spineshatter"] = { 11, 2, 35, 1407 },
			["Tearjerkerx|spineshatter"] = { 7, 5, 7, 1365 },
			["Aphaneprimë|spineshatter"] = { 9, 2, 4, 1281 },
			["Carrÿ|spineshatter"] = { 2, 9, -88, 1362 },
			["Ggnextdisc|spineshatter"] = { 9, 2, 66, 1337 },
			["Kugellblitz|spineshatter"] = { 6, 5, -27, 132 },
			["Lotorx|spineshatter"] = { 9, 2, 43, 1185 },
			["Milevabog|spineshatter"] = { 9, 2, 90, 1339 },
			["Nosoxx|thunderstrike"] = { 6, 5, -8, 1297 },
			["Amahasala|spineshatter"] = { 4, 6, -41, 1185 },
			["Ctrlaltdad|thunderstrike"] = { 5, 5, 5, 1337 },
			["Libertyy|thunderstrike"] = { 5, 5, -93, 1185 },
			["Mdmaxlockx|spineshatter"] = { 8, 2, 8, 1005 },
			["Myrtilles|spineshatter"] = { 7, 3, 46, 1321 },
			["Rotarepmi|thunderstrike"] = { 4, 6, -9, 1322 },
			["Vetó|thunderstrike"] = { 4, 6, -2, 1319 },
			["Walida|spineshatter"] = { 5, 4, 6, 1400 },
			["Luxani|spineshatter"] = { 6, 2, 43, 1365 },
			["Weavex|spineshatter"] = { 6, 2, 47, 1365 },
			["Daddybeast|spineshatter"] = { 6, 1, 26, 1185 },
			["Delivers|spineshatter"] = { 4, 3, 5, 1365 },
			["Moscuerta|spineshatter"] = { 6, 1, 10, 1185 },
			["Ellilol|thunderstrike"] = { 1, 5, -45, 1365 },
			["Shadøwsfall|thunderstrike"] = { 1, 5, -45, 1421 },
			["Nitroshield|spineshatter"] = { 3, 2, 21, 1322 },
			["Sákuråßurst|spineshatter"] = { 4, 0, 0, 1104 },
			["Enhbeastx|spineshatter"] = { 1, 2, -26, 1273 },
		},
		[2] = {
			["Matum|spineshatter"] = { 4, 0, 36, 1191 },
			["Soulfacter|spineshatter"] = { 4, 0, 36, 1192 },
			["Brubru|spineshatter"] = { 3, 0, 12, 1365 },
			["Lôlgroundit|spineshatter"] = { 3, 0, 19, 1365 },
			["Palabola|spineshatter"] = { 3, 0, 12, 1365 },
			["Vemma|spineshatter"] = { 1, 2, -26, 1365 },
			["Rethex|thunderstrike"] = { 0, 2, -39, 1365 },
			["Diodexy|spineshatter"] = { 1, 0, 6, 1365 },
			["Ironhound|spineshatter"] = { 1, 0, 6, 1365 },
		},
		[3] = {
			["Brubru|spineshatter"] = { 25, 1, 115, 1184 },
			["Lôlgroundit|spineshatter"] = { 25, 1, 87, 1185 },
			["Palabola|spineshatter"] = { 25, 1, 83, 1185 },
			["Glk|spineshatter"] = { 9, 1, 27, 1410 },
			["Libertyy|thunderstrike"] = { 2, 2, -45, 1185 },
			["Vemma|spineshatter"] = { 1, 1, -17, 1185 },
		},
	},
}

