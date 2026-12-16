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
	built = 1797436767,
	builtText = "2026-12-16 10:59 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Lôlgroundit|spineshatter"] = { 0, 1, -17, 12 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Lôlgroundit|spineshatter"] = { 0, 1, -17, 12 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Lôlgroundit|spineshatter"] = { 0, 1, -17, 12 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Brubru|spineshatter"] = { 6, 4, -26, 362 },
			["Lôlgroundit|spineshatter"] = { 0, 1, -17, 12 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Clivv|spineshatter"] = { 23, 26, 1, 944 },
			["Daisyqt|spineshatter"] = { 23, 26, 1, 942 },
			["Träkniv|spineshatter"] = { 19, 22, -42, 988 },
			["Vemma|spineshatter"] = { 19, 22, -32, 984 },
			["Izabelyrg|spineshatter"] = { 23, 16, 60, 954 },
			["Brubru|spineshatter"] = { 17, 7, -8, 362 },
			["Iogaila|spineshatter"] = { 15, 8, 96, 974 },
			["Quernx|spineshatter"] = { 12, 9, -20, 1102 },
			["Stupidänimal|spineshatter"] = { 12, 9, -12, 1100 },
			["Sprö|spineshatter"] = { 14, 6, 101, 940 },
			["ßéstcømp|spineshatter"] = { 14, 6, 78, 940 },
			["Kiirbylølz|thunderstrike"] = { 10, 7, 117, 1188 },
			["Skillexe|thunderstrike"] = { 10, 7, 35, 1185 },
			["Sonickan|thunderstrike"] = { 9, 7, -5, 1082 },
			["Xiaohong|spineshatter"] = { 8, 8, -5, 1236 },
			["Nutcracky|spineshatter"] = { 3, 12, -114, 1005 },
			["Bernadotte|thunderstrike"] = { 6, 8, 1, 1070 },
			["Egirlshealer|spineshatter"] = { 6, 8, -11, 1121 },
			["Gangstuh|spineshatter"] = { 6, 8, -11, 1122 },
			["Lôlgroundit|spineshatter"] = { 7, 7, -4, 12 },
			["Monstertilin|thunderstrike"] = { 6, 8, 0, 1005 },
			["Forksache|spineshatter"] = { 7, 6, 11, 1072 },
			["Ggnextdisc|spineshatter"] = { 10, 3, 58, 1158 },
			["Meramoon|spineshatter"] = { 11, 2, 39, 1228 },
			["Milevabog|spineshatter"] = { 10, 3, 87, 1159 },
			["Nennx|spineshatter"] = { 7, 6, 5, 1073 },
			["Nosoxx|thunderstrike"] = { 6, 7, -33, 1117 },
			["Tomatohead|spineshatter"] = { 11, 2, 35, 1228 },
			["Firles|spineshatter"] = { 6, 6, -40, 1269 },
			["Gaspot|spineshatter"] = { 7, 5, 25, 1261 },
			["Tearjerkerx|spineshatter"] = { 7, 5, 7, 1185 },
			["Aphaneprimë|spineshatter"] = { 9, 2, 4, 1102 },
			["Carrÿ|spineshatter"] = { 2, 9, -88, 1182 },
			["Delivers|spineshatter"] = { 8, 3, 29, 1185 },
			["Druidcoachx|spineshatter"] = { 8, 3, 26, 1324 },
			["Lotorx|spineshatter"] = { 9, 2, 43, 1005 },
			["Skullords|spineshatter"] = { 10, 1, 33, 1365 },
			["Amahasala|spineshatter"] = { 4, 6, -41, 1005 },
			["Ctrlaltdad|thunderstrike"] = { 5, 5, 5, 1157 },
			["Libertyy|thunderstrike"] = { 5, 5, -93, 1005 },
			["Mdmaxlockx|spineshatter"] = { 8, 2, 8, 825 },
			["Myrtilles|spineshatter"] = { 7, 3, 46, 1141 },
			["Rotarepmi|thunderstrike"] = { 4, 6, -9, 1142 },
			["Vetó|thunderstrike"] = { 4, 6, -2, 1139 },
			["Doko|spineshatter"] = { 5, 4, 6, 1270 },
			["Kugellblitz|spineshatter"] = { 5, 4, -22, 1005 },
			["Walida|spineshatter"] = { 5, 4, 6, 1220 },
			["Luxani|spineshatter"] = { 6, 2, 43, 1185 },
			["Weavex|spineshatter"] = { 6, 2, 47, 1185 },
			["Daddybeast|spineshatter"] = { 6, 1, 26, 1005 },
			["Moscuerta|spineshatter"] = { 6, 1, 10, 1005 },
			["Ellilol|thunderstrike"] = { 1, 5, -45, 1185 },
			["Shadøwsfall|thunderstrike"] = { 1, 5, -45, 1241 },
			["Nitroshield|spineshatter"] = { 3, 2, 21, 1142 },
			["Sákuråßurst|spineshatter"] = { 4, 0, 0, 925 },
			["Enhbeastx|spineshatter"] = { 1, 2, -26, 1093 },
			["Finerqt|spineshatter"] = { 1, 2, -43, 1365 },
		},
		[2] = {
			["Matum|spineshatter"] = { 4, 0, 36, 1011 },
			["Soulfacter|spineshatter"] = { 4, 0, 36, 1013 },
			["Brubru|spineshatter"] = { 3, 0, 12, 1185 },
			["Lôlgroundit|spineshatter"] = { 3, 0, 19, 1185 },
			["Palabola|spineshatter"] = { 3, 0, 12, 1185 },
			["Vemma|spineshatter"] = { 1, 2, -26, 1185 },
			["Rethex|thunderstrike"] = { 0, 2, -39, 1185 },
			["Diodexy|spineshatter"] = { 1, 0, 6, 1185 },
			["Ironhound|spineshatter"] = { 1, 0, 6, 1185 },
		},
		[3] = {
			["Brubru|spineshatter"] = { 25, 1, 115, 1004 },
			["Lôlgroundit|spineshatter"] = { 25, 1, 87, 1005 },
			["Palabola|spineshatter"] = { 25, 1, 83, 1005 },
			["Glk|spineshatter"] = { 9, 1, 27, 1230 },
			["Libertyy|thunderstrike"] = { 2, 2, -45, 1005 },
			["Vemma|spineshatter"] = { 1, 1, -17, 1005 },
		},
	},
}

