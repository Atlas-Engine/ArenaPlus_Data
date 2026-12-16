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
	built = 1797440357,
	builtText = "2026-12-16 11:59 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Kugellblitz|spineshatter"] = { 1, 1, -5, 12 },
			["Nutcracky|spineshatter"] = { 1, 1, -1, 39 },
			["Brubru|spineshatter"] = { 0, 1, -12, 50 },
			["Xiaohong|spineshatter"] = { 1, 0, 10, 25 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Kugellblitz|spineshatter"] = { 1, 1, -5, 12 },
			["Nutcracky|spineshatter"] = { 1, 1, -1, 39 },
			["Brubru|spineshatter"] = { 0, 1, -12, 50 },
			["Lôlgroundit|spineshatter"] = { 0, 1, -17, 72 },
			["Xiaohong|spineshatter"] = { 1, 0, 10, 25 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Kugellblitz|spineshatter"] = { 1, 1, -5, 12 },
			["Nutcracky|spineshatter"] = { 1, 1, -1, 39 },
			["Brubru|spineshatter"] = { 0, 1, -12, 50 },
			["Lôlgroundit|spineshatter"] = { 0, 1, -17, 72 },
			["Xiaohong|spineshatter"] = { 1, 0, 10, 25 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Brubru|spineshatter"] = { 6, 5, -38, 50 },
			["Kugellblitz|spineshatter"] = { 1, 1, -5, 12 },
			["Nutcracky|spineshatter"] = { 1, 1, -1, 39 },
			["Lôlgroundit|spineshatter"] = { 0, 1, -17, 72 },
			["Xiaohong|spineshatter"] = { 1, 0, 10, 25 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Clivv|spineshatter"] = { 23, 26, 1, 1004 },
			["Daisyqt|spineshatter"] = { 23, 26, 1, 1002 },
			["Träkniv|spineshatter"] = { 19, 22, -42, 1048 },
			["Vemma|spineshatter"] = { 19, 22, -32, 1044 },
			["Izabelyrg|spineshatter"] = { 23, 16, 60, 1014 },
			["Brubru|spineshatter"] = { 17, 8, -20, 50 },
			["Iogaila|spineshatter"] = { 15, 8, 96, 1034 },
			["Quernx|spineshatter"] = { 12, 9, -20, 1161 },
			["Stupidänimal|spineshatter"] = { 12, 9, -12, 1160 },
			["Sprö|spineshatter"] = { 14, 6, 101, 1000 },
			["ßéstcømp|spineshatter"] = { 14, 6, 78, 1000 },
			["Kiirbylølz|thunderstrike"] = { 10, 7, 117, 1247 },
			["Nutcracky|spineshatter"] = { 4, 13, -115, 39 },
			["Skillexe|thunderstrike"] = { 10, 7, 35, 1245 },
			["Xiaohong|spineshatter"] = { 9, 8, 5, 25 },
			["Sonickan|thunderstrike"] = { 9, 7, -5, 1142 },
			["Bernadotte|thunderstrike"] = { 6, 8, 1, 1130 },
			["Egirlshealer|spineshatter"] = { 6, 8, -11, 1181 },
			["Gangstuh|spineshatter"] = { 6, 8, -11, 1182 },
			["Lôlgroundit|spineshatter"] = { 7, 7, -4, 72 },
			["Monstertilin|thunderstrike"] = { 6, 8, 0, 1065 },
			["Forksache|spineshatter"] = { 7, 6, 11, 1132 },
			["Ggnextdisc|spineshatter"] = { 10, 3, 58, 1217 },
			["Meramoon|spineshatter"] = { 11, 2, 39, 1288 },
			["Milevabog|spineshatter"] = { 10, 3, 87, 1219 },
			["Nennx|spineshatter"] = { 7, 6, 5, 1132 },
			["Nosoxx|thunderstrike"] = { 6, 7, -33, 1177 },
			["Tomatohead|spineshatter"] = { 11, 2, 35, 1287 },
			["Firles|spineshatter"] = { 6, 6, -40, 1329 },
			["Gaspot|spineshatter"] = { 7, 5, 25, 1321 },
			["Tearjerkerx|spineshatter"] = { 7, 5, 7, 1245 },
			["Aphaneprimë|spineshatter"] = { 9, 2, 4, 1161 },
			["Carrÿ|spineshatter"] = { 2, 9, -88, 1242 },
			["Delivers|spineshatter"] = { 8, 3, 29, 1245 },
			["Druidcoachx|spineshatter"] = { 8, 3, 26, 1384 },
			["Kugellblitz|spineshatter"] = { 6, 5, -27, 12 },
			["Lotorx|spineshatter"] = { 9, 2, 43, 1065 },
			["Skullords|spineshatter"] = { 10, 1, 33, 1425 },
			["Amahasala|spineshatter"] = { 4, 6, -41, 1065 },
			["Ctrlaltdad|thunderstrike"] = { 5, 5, 5, 1217 },
			["Libertyy|thunderstrike"] = { 5, 5, -93, 1065 },
			["Mdmaxlockx|spineshatter"] = { 8, 2, 8, 885 },
			["Myrtilles|spineshatter"] = { 7, 3, 46, 1201 },
			["Rotarepmi|thunderstrike"] = { 4, 6, -9, 1202 },
			["Vetó|thunderstrike"] = { 4, 6, -2, 1199 },
			["Doko|spineshatter"] = { 5, 4, 6, 1330 },
			["Walida|spineshatter"] = { 5, 4, 6, 1280 },
			["Luxani|spineshatter"] = { 6, 2, 43, 1245 },
			["Weavex|spineshatter"] = { 6, 2, 47, 1245 },
			["Daddybeast|spineshatter"] = { 6, 1, 26, 1065 },
			["Moscuerta|spineshatter"] = { 6, 1, 10, 1065 },
			["Ellilol|thunderstrike"] = { 1, 5, -45, 1245 },
			["Shadøwsfall|thunderstrike"] = { 1, 5, -45, 1301 },
			["Nitroshield|spineshatter"] = { 3, 2, 21, 1202 },
			["Sákuråßurst|spineshatter"] = { 4, 0, 0, 984 },
			["Enhbeastx|spineshatter"] = { 1, 2, -26, 1153 },
			["Finerqt|spineshatter"] = { 1, 2, -43, 1425 },
		},
		[2] = {
			["Matum|spineshatter"] = { 4, 0, 36, 1071 },
			["Soulfacter|spineshatter"] = { 4, 0, 36, 1072 },
			["Brubru|spineshatter"] = { 3, 0, 12, 1245 },
			["Lôlgroundit|spineshatter"] = { 3, 0, 19, 1245 },
			["Palabola|spineshatter"] = { 3, 0, 12, 1245 },
			["Vemma|spineshatter"] = { 1, 2, -26, 1245 },
			["Rethex|thunderstrike"] = { 0, 2, -39, 1245 },
			["Diodexy|spineshatter"] = { 1, 0, 6, 1245 },
			["Ironhound|spineshatter"] = { 1, 0, 6, 1245 },
		},
		[3] = {
			["Brubru|spineshatter"] = { 25, 1, 115, 1064 },
			["Lôlgroundit|spineshatter"] = { 25, 1, 87, 1065 },
			["Palabola|spineshatter"] = { 25, 1, 83, 1065 },
			["Glk|spineshatter"] = { 9, 1, 27, 1290 },
			["Libertyy|thunderstrike"] = { 2, 2, -45, 1065 },
			["Vemma|spineshatter"] = { 1, 1, -17, 1065 },
		},
	},
}

