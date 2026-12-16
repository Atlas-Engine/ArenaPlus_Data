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
	built = 1797443957,
	builtText = "2026-12-16 12:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Izabelyrg|spineshatter"] = { 1, 0, 9, 45 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Kugellblitz|spineshatter"] = { 1, 1, -5, 72 },
			["Nutcracky|spineshatter"] = { 1, 1, -1, 99 },
			["Brubru|spineshatter"] = { 0, 1, -12, 110 },
			["Izabelyrg|spineshatter"] = { 1, 0, 9, 45 },
			["Lôlgroundit|spineshatter"] = { 0, 1, -17, 132 },
			["Xiaohong|spineshatter"] = { 1, 0, 10, 85 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Kugellblitz|spineshatter"] = { 1, 1, -5, 72 },
			["Nutcracky|spineshatter"] = { 1, 1, -1, 99 },
			["Brubru|spineshatter"] = { 0, 1, -12, 110 },
			["Izabelyrg|spineshatter"] = { 1, 0, 9, 45 },
			["Lôlgroundit|spineshatter"] = { 0, 1, -17, 132 },
			["Xiaohong|spineshatter"] = { 1, 0, 10, 85 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Brubru|spineshatter"] = { 6, 5, -38, 110 },
			["Kugellblitz|spineshatter"] = { 1, 1, -5, 72 },
			["Nutcracky|spineshatter"] = { 1, 1, -1, 99 },
			["Izabelyrg|spineshatter"] = { 1, 0, 9, 45 },
			["Lôlgroundit|spineshatter"] = { 0, 1, -17, 132 },
			["Xiaohong|spineshatter"] = { 1, 0, 10, 85 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Clivv|spineshatter"] = { 23, 26, 1, 1064 },
			["Daisyqt|spineshatter"] = { 23, 26, 1, 1062 },
			["Träkniv|spineshatter"] = { 19, 22, -42, 1108 },
			["Vemma|spineshatter"] = { 19, 22, -32, 1104 },
			["Izabelyrg|spineshatter"] = { 24, 16, 69, 45 },
			["Brubru|spineshatter"] = { 17, 8, -20, 110 },
			["Iogaila|spineshatter"] = { 15, 8, 96, 1094 },
			["Quernx|spineshatter"] = { 12, 9, -20, 1221 },
			["Stupidänimal|spineshatter"] = { 12, 9, -12, 1220 },
			["Sprö|spineshatter"] = { 14, 6, 101, 1060 },
			["ßéstcømp|spineshatter"] = { 14, 6, 78, 1060 },
			["Kiirbylølz|thunderstrike"] = { 10, 7, 117, 1307 },
			["Nutcracky|spineshatter"] = { 4, 13, -115, 99 },
			["Skillexe|thunderstrike"] = { 10, 7, 35, 1305 },
			["Xiaohong|spineshatter"] = { 9, 8, 5, 85 },
			["Sonickan|thunderstrike"] = { 9, 7, -5, 1202 },
			["Bernadotte|thunderstrike"] = { 6, 8, 1, 1190 },
			["Egirlshealer|spineshatter"] = { 6, 8, -11, 1241 },
			["Gangstuh|spineshatter"] = { 6, 8, -11, 1242 },
			["Lôlgroundit|spineshatter"] = { 7, 7, -4, 132 },
			["Monstertilin|thunderstrike"] = { 6, 8, 0, 1125 },
			["Forksache|spineshatter"] = { 7, 6, 11, 1192 },
			["Meramoon|spineshatter"] = { 11, 2, 39, 1348 },
			["Nennx|spineshatter"] = { 7, 6, 5, 1192 },
			["Tomatohead|spineshatter"] = { 11, 2, 35, 1347 },
			["Firles|spineshatter"] = { 6, 6, -40, 1389 },
			["Gaspot|spineshatter"] = { 7, 5, 25, 1381 },
			["Tearjerkerx|spineshatter"] = { 7, 5, 7, 1305 },
			["Aphaneprimë|spineshatter"] = { 9, 2, 4, 1221 },
			["Carrÿ|spineshatter"] = { 2, 9, -88, 1302 },
			["Ggnextdisc|spineshatter"] = { 9, 2, 66, 1277 },
			["Kugellblitz|spineshatter"] = { 6, 5, -27, 72 },
			["Lotorx|spineshatter"] = { 9, 2, 43, 1125 },
			["Milevabog|spineshatter"] = { 9, 2, 90, 1279 },
			["Nosoxx|thunderstrike"] = { 6, 5, -8, 1237 },
			["Amahasala|spineshatter"] = { 4, 6, -41, 1125 },
			["Ctrlaltdad|thunderstrike"] = { 5, 5, 5, 1277 },
			["Libertyy|thunderstrike"] = { 5, 5, -93, 1125 },
			["Mdmaxlockx|spineshatter"] = { 8, 2, 8, 945 },
			["Myrtilles|spineshatter"] = { 7, 3, 46, 1261 },
			["Rotarepmi|thunderstrike"] = { 4, 6, -9, 1262 },
			["Vetó|thunderstrike"] = { 4, 6, -2, 1259 },
			["Doko|spineshatter"] = { 5, 4, 6, 1390 },
			["Walida|spineshatter"] = { 5, 4, 6, 1340 },
			["Luxani|spineshatter"] = { 6, 2, 43, 1305 },
			["Weavex|spineshatter"] = { 6, 2, 47, 1305 },
			["Daddybeast|spineshatter"] = { 6, 1, 26, 1125 },
			["Delivers|spineshatter"] = { 4, 3, 5, 1305 },
			["Moscuerta|spineshatter"] = { 6, 1, 10, 1125 },
			["Ellilol|thunderstrike"] = { 1, 5, -45, 1305 },
			["Shadøwsfall|thunderstrike"] = { 1, 5, -45, 1361 },
			["Nitroshield|spineshatter"] = { 3, 2, 21, 1262 },
			["Sákuråßurst|spineshatter"] = { 4, 0, 0, 1044 },
			["Enhbeastx|spineshatter"] = { 1, 2, -26, 1213 },
		},
		[2] = {
			["Matum|spineshatter"] = { 4, 0, 36, 1131 },
			["Soulfacter|spineshatter"] = { 4, 0, 36, 1132 },
			["Brubru|spineshatter"] = { 3, 0, 12, 1305 },
			["Lôlgroundit|spineshatter"] = { 3, 0, 19, 1305 },
			["Palabola|spineshatter"] = { 3, 0, 12, 1305 },
			["Vemma|spineshatter"] = { 1, 2, -26, 1305 },
			["Rethex|thunderstrike"] = { 0, 2, -39, 1305 },
			["Diodexy|spineshatter"] = { 1, 0, 6, 1305 },
			["Ironhound|spineshatter"] = { 1, 0, 6, 1305 },
		},
		[3] = {
			["Brubru|spineshatter"] = { 25, 1, 115, 1124 },
			["Lôlgroundit|spineshatter"] = { 25, 1, 87, 1125 },
			["Palabola|spineshatter"] = { 25, 1, 83, 1125 },
			["Glk|spineshatter"] = { 9, 1, 27, 1350 },
			["Libertyy|thunderstrike"] = { 2, 2, -45, 1125 },
			["Vemma|spineshatter"] = { 1, 1, -17, 1125 },
		},
	},
}

