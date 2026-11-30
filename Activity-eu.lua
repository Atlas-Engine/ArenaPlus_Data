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

ns.ACTIVITY_BY_REGION["eu"] = {
	built = 1796058029,
	builtText = "2026-11-30 12:00 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[2] = {
			["Holylax|garalon"] = { 7, 0, 37, 57 },
			["Aramorth|mirage-raceway"] = { 4, 0, 15, 20 },
			["Skorpiys|norushen"] = { 3, 1, 12, 21 },
			["Deathlullaby|gehennas"] = { 0, 3, 0, 23 },
			["Therealfq|shekzeer"] = { 1, 0, 2, 16 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[2] = {
			["Holylax|garalon"] = { 7, 0, 37, 57 },
			["Aramorth|mirage-raceway"] = { 4, 0, 15, 20 },
			["Skorpiys|norushen"] = { 3, 1, 12, 21 },
			["Deathlullaby|gehennas"] = { 0, 3, 0, 23 },
			["Therealfq|shekzeer"] = { 1, 0, 2, 16 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[2] = {
			["Holylax|garalon"] = { 7, 0, 37, 57 },
			["Aramorth|mirage-raceway"] = { 4, 0, 15, 20 },
			["Skorpiys|norushen"] = { 3, 1, 12, 21 },
			["Deathlullaby|gehennas"] = { 0, 3, 0, 23 },
			["Therealfq|shekzeer"] = { 1, 0, 2, 16 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[2] = {
			["Holylax|garalon"] = { 7, 0, 37, 57 },
			["Aramorth|mirage-raceway"] = { 4, 0, 15, 20 },
			["Skorpiys|norushen"] = { 3, 1, 12, 21 },
			["Deathlullaby|gehennas"] = { 0, 3, 0, 23 },
			["Therealfq|shekzeer"] = { 1, 0, 2, 16 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Savexx|shekzeer"] = { 24, 22, -53, 973 },
			["Frannkytv|shekzeer"] = { 20, 19, 358, 1049 },
			["Лилрой|flamegor"] = { 13, 14, 72, 1256 },
			["Huanita|shekzeer"] = { 13, 9, 54, 1116 },
			["Tackiella|shekzeer"] = { 13, 9, 56, 1116 },
			["Grumpyolbaby|shekzeer"] = { 7, 13, -38, 887 },
			["Hopedieslast|shekzeer"] = { 10, 10, 39, 887 },
			["Ivonsa|garalon"] = { 14, 6, 28, 1278 },
			["Roels|shekzeer"] = { 10, 10, -2, 973 },
			["Holyknightlx|shekzeer"] = { 7, 10, -39, 1030 },
			["Brazqrx|shekzeer"] = { 12, 4, 75, 1133 },
			["Doublecheese|shekzeer"] = { 12, 4, 72, 1131 },
			["Prayzthebozz|everlook"] = { 8, 8, 121, 1150 },
			["Yezze|garalon"] = { 8, 8, -10, 1150 },
			["Edgelocked|shekzeer"] = { 6, 9, -2, 1067 },
			["Marlk|shekzeer"] = { 5, 10, 18, 1057 },
			["Tastemydmg|shekzeer"] = { 6, 9, 19, 1320 },
			["Tube|shekzeer"] = { 6, 9, -2, 1067 },
			["Tyralíon|shekzeer"] = { 6, 9, 19, 1320 },
			["Jakamaestro|shekzeer"] = { 12, 2, 56, 1055 },
			["ßonnießlue|shekzeer"] = { 12, 2, 41, 1060 },
			["Ginftw|shekzeer"] = { 8, 5, 107, 1067 },
			["Jakam|shekzeer"] = { 9, 4, 35, 1285 },
			["Xpa|everlook"] = { 9, 4, 15, 1286 },
			["Talbyfirst|shekzeer"] = { 5, 7, 21, 1042 },
			["Weaverok|shekzeer"] = { 7, 5, -29, 1247 },
			["Kalreth|shekzeer"] = { 7, 4, 49, 1021 },
			["Rainbôwrider|shekzeer"] = { 6, 5, 8, 1149 },
			["Ryuuman|shekzeer"] = { 7, 4, 126, 887 },
			["Sumtinrother|shekzeer"] = { 6, 5, 9, 1149 },
			["Hitofzaza|shekzeer"] = { 9, 1, 66, 1269 },
			["Challedge|garalon"] = { 2, 7, -42, 1161 },
			["Elimia|garalon"] = { 2, 7, -42, 1161 },
			["Ayvara|shekzeer"] = { 3, 5, -22, 1159 },
			["Mythrugun|shekzeer"] = { 3, 5, -22, 1122 },
			["Orestis|norushen"] = { 0, 8, -51, 1355 },
			["Khobkhunkrap|shekzeer"] = { 3, 4, -4, 1067 },
			["Sírpressheal|auberdine"] = { 5, 2, 16, 1379 },
			["Zok|shekzeer"] = { 3, 4, -17, 1208 },
			["Crazyskill|shekzeer"] = { 4, 2, 22, 1439 },
			["Heallnah|shekzeer"] = { 3, 3, 7, 1267 },
			["Kream|shekzeer"] = { 1, 5, -10, 1247 },
			["ßlinkd|shekzeer"] = { 1, 5, -59, 1049 },
			["Brazqr|shekzeer"] = { 1, 4, -48, 1299 },
			["Resaladin|shekzeer"] = { 2, 3, -25, 1418 },
			["Susrog|shekzeer"] = { 2, 3, 6, 1052 },
			["Лордметал|flamegor"] = { 0, 5, -15, 1352 },
			["Adesanya|shekzeer"] = { 3, 1, 23, 1209 },
			["Derxibro|shekzeer"] = { 4, 0, 29, 1313 },
			["Dkv|garalon"] = { 0, 4, -22, 1111 },
			["Idontflinch|garalon"] = { 4, 0, 31, 1247 },
			["Ineo|shekzeer"] = { 0, 4, -16, 1102 },
			["Reginalds|shekzeer"] = { 0, 4, -48, 1199 },
			["Remedy|shekzeer"] = { 3, 1, 23, 1211 },
			["Seera|shekzeer"] = { 2, 2, -2, 1293 },
			["Biggestegoeu|shekzeer"] = { 1, 2, -18, 959 },
			["Makû|auberdine"] = { 1, 2, -12, 1172 },
			["Mists|shekzeer"] = { 3, 0, 3, 1130 },
			["Pizzapizza|shekzeer"] = { 1, 2, -23, 1234 },
			["Saralyssa|auberdine"] = { 1, 2, -12, 1172 },
			["Tpriestlx|shekzeer"] = { 3, 0, 28, 1007 },
			["Vrct|shekzeer"] = { 3, 0, 14, 1077 },
			["Yhwatch|shekzeer"] = { 1, 2, -18, 1009 },
			["Cavitaas|ook-ook"] = { 2, 0, 12, 1152 },
			["Deepshelter|shekzeer"] = { 0, 2, -11, 1427 },
			["Knouckouds|auberdine"] = { 0, 2, -21, 1067 },
			["Lácana|everlook"] = { 1, 1, -2, 1427 },
			["Sixtyzen|everlook"] = { 2, 0, 12, 1067 },
			["Susmonk|shekzeer"] = { 0, 2, -25, 1067 },
			["Woodsboro|auberdine"] = { 0, 2, -21, 1157 },
			["Dufgaal|hoptallus"] = { 0, 1, -4, 1243 },
			["Pähkinä|hoptallus"] = { 0, 1, -4, 1244 },
			["Parkettaszeg|shekzeer"] = { 0, 1, -15, 1050 },
			["Resen|shekzeer"] = { 1, 0, 2, 1440 },
			["Satåna|shekzeer"] = { 1, 0, 5, 991 },
			["Satånaz|shekzeer"] = { 1, 0, 1, 1198 },
			["Satåntrapbot|shekzeer"] = { 1, 0, 7, 1213 },
			["Vêrcêttîx|shekzeer"] = { 1, 0, 6, 993 },
			["Zirkniaq|shekzeer"] = { 1, 0, 14, 1427 },
		},
		[2] = {
			["Lazzinka|norushen"] = { 6, 6, 572, 1427 },
			["Screwella|firemaw"] = { 6, 4, 569, 1427 },
			["Holylax|garalon"] = { 7, 0, 37, 57 },
			["Aramorth|mirage-raceway"] = { 4, 0, 15, 20 },
			["Golmash|shekzeer"] = { 3, 1, 5, 1427 },
			["Skorpiys|norushen"] = { 3, 1, 12, 21 },
			["Deathlullaby|gehennas"] = { 0, 3, 0, 23 },
			["Therealfq|shekzeer"] = { 1, 0, 2, 16 },
			["Травоядность|flamegor"] = { 0, 1, 0, 1427 },
		},
	},
}

