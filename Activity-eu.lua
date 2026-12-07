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
	built = 1796673626,
	builtText = "2026-12-07 03:00 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[2] = {
			["Kream|shekzeer"] = { 0, 3, 0, 53 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Momeny|norushen"] = { 7, 3, 20, 167 },
			["Zerback|norushen"] = { 7, 3, 14, 167 },
			["Ineo|shekzeer"] = { 1, 7, -22, 167 },
			["Bakomba|shekzeer"] = { 3, 0, 19, 74 },
			["Kream|shekzeer"] = { 3, 0, 33, 167 },
			["Choroba|mirage-raceway"] = { 0, 2, -2, 82 },
			["Flárin|shekzeer"] = { 2, 0, 10, 77 },
			["Flárín|shekzeer"] = { 1, 0, 8, 104 },
			["Tipsons|shekzeer"] = { 0, 1, 0, 65 },
		},
		[2] = {
			["Kream|shekzeer"] = { 8, 9, 768, 53 },
			["Frannkytv|shekzeer"] = { 10, 6, 517, 173 },
			["Batix|shekzeer"] = { 6, 7, 110, 116 },
			["Ineo|shekzeer"] = { 3, 1, 285, 167 },
			["Xasos|mirage-raceway"] = { 3, 1, 288, 167 },
			["ßenimãru|shekzeer"] = { 3, 0, 143, 126 },
			["Цианидвектор|flamegor"] = { 0, 2, 0, 140 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Momeny|norushen"] = { 7, 3, 20, 167 },
			["Zerback|norushen"] = { 7, 3, 14, 167 },
			["Ineo|shekzeer"] = { 1, 7, -22, 167 },
			["Bakomba|shekzeer"] = { 3, 0, 19, 74 },
			["Kream|shekzeer"] = { 3, 0, 33, 167 },
			["Цианидвектор|flamegor"] = { 3, 0, 23, 182 },
			["Choroba|mirage-raceway"] = { 0, 2, -2, 82 },
			["Flárin|shekzeer"] = { 2, 0, 10, 77 },
			["Flárín|shekzeer"] = { 1, 0, 8, 104 },
			["Tipsons|shekzeer"] = { 0, 1, 0, 65 },
		},
		[2] = {
			["Цианидвектор|flamegor"] = { 10, 8, 156, 140 },
			["Kream|shekzeer"] = { 8, 9, 768, 53 },
			["Frannkytv|shekzeer"] = { 10, 6, 517, 173 },
			["ßenimãru|shekzeer"] = { 9, 6, 719, 126 },
			["Batix|shekzeer"] = { 6, 7, 110, 116 },
			["Crazyskill|shekzeer"] = { 6, 7, 503, 199 },
			["Bulba|auberdine"] = { 0, 5, 0, 249 },
			["Ineo|shekzeer"] = { 3, 1, 285, 167 },
			["Xasos|mirage-raceway"] = { 3, 1, 288, 167 },
			["Tamr|auberdine"] = { 0, 3, 0, 248 },
			["Ceendare|auberdine"] = { 0, 2, 0, 325 },
			["Cendriier|auberdine"] = { 0, 2, 0, 309 },
			["Sangore|auberdine"] = { 0, 2, 0, 325 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Momeny|norushen"] = { 7, 3, 20, 167 },
			["Zerback|norushen"] = { 7, 3, 14, 167 },
			["Ineo|shekzeer"] = { 1, 7, -22, 167 },
			["Bakomba|shekzeer"] = { 3, 0, 19, 74 },
			["Kream|shekzeer"] = { 3, 0, 33, 167 },
			["Цианидвектор|flamegor"] = { 3, 0, 23, 182 },
			["Choroba|mirage-raceway"] = { 0, 2, -2, 82 },
			["Flárin|shekzeer"] = { 2, 0, 10, 77 },
			["Flárín|shekzeer"] = { 1, 0, 8, 104 },
			["Tipsons|shekzeer"] = { 0, 1, 0, 65 },
		},
		[2] = {
			["Цианидвектор|flamegor"] = { 10, 8, 156, 140 },
			["Kream|shekzeer"] = { 8, 9, 768, 53 },
			["Frannkytv|shekzeer"] = { 10, 6, 517, 173 },
			["ßenimãru|shekzeer"] = { 9, 6, 719, 126 },
			["Batix|shekzeer"] = { 6, 7, 110, 116 },
			["Crazyskill|shekzeer"] = { 6, 7, 503, 199 },
			["Bulba|auberdine"] = { 0, 5, 0, 249 },
			["Ineo|shekzeer"] = { 3, 1, 285, 167 },
			["Xasos|mirage-raceway"] = { 3, 1, 288, 167 },
			["Tamr|auberdine"] = { 0, 3, 0, 248 },
			["Ceendare|auberdine"] = { 0, 2, 0, 325 },
			["Cendriier|auberdine"] = { 0, 2, 0, 309 },
			["Sangore|auberdine"] = { 0, 2, 0, 325 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Лордметал|flamegor"] = { 15, 19, 148, 1333 },
			["Лилрой|flamegor"] = { 12, 17, -29, 1345 },
			["Прокнула|flamegor"] = { 12, 15, 21, 1247 },
			["Шаманнутая|flamegor"] = { 12, 15, 53, 1391 },
			["Brazqrx|shekzeer"] = { 11, 8, 32, 1331 },
			["Dkv|garalon"] = { 7, 10, -28, 1360 },
			["Savexx|shekzeer"] = { 7, 9, 1, 1247 },
			["ßonnießlue|shekzeer"] = { 14, 2, 27, 1337 },
			["Yhwatch|shekzeer"] = { 14, 2, 28, 1349 },
			["Cõmbustz|shekzeer"] = { 6, 9, -9, 1314 },
			["Madaurmada|shekzeer"] = { 9, 6, 27, 1247 },
			["Qwanya|shekzeer"] = { 9, 6, 21, 1363 },
			["Rainbowrïder|shekzeer"] = { 6, 9, -15, 1314 },
			["Frannkytv|shekzeer"] = { 3, 11, -56, 1247 },
			["Lilrooster|shekzeer"] = { 5, 9, -21, 1174 },
			["Biggestegoeu|shekzeer"] = { 11, 2, 9, 1196 },
			["Ivonsa|garalon"] = { 7, 6, 8, 1303 },
			["Királyfickó|shekzeer"] = { 11, 2, 6, 1196 },
			["Ayvara|shekzeer"] = { 5, 7, 10, 1354 },
			["Mythrugun|shekzeer"] = { 5, 7, 10, 1333 },
			["Cuckmycoocon|shekzeer"] = { 8, 3, 59, 1374 },
			["Huanita|shekzeer"] = { 3, 8, -23, 1311 },
			["Tackiella|shekzeer"] = { 3, 8, -23, 1311 },
			["Triplepizza|shekzeer"] = { 8, 3, 47, 1377 },
			["Ineozalto|mirage-raceway"] = { 5, 5, 96, 1324 },
			["Momeny|norushen"] = { 7, 3, 20, 167 },
			["Zerback|norushen"] = { 7, 3, 14, 167 },
			["Yezze|garalon"] = { 6, 3, 28, 1356 },
			["Zok|shekzeer"] = { 3, 6, -30, 1181 },
			["Хаулдженкинс|flamegor"] = { 6, 3, 58, 1350 },
			["Ineo|shekzeer"] = { 1, 7, -22, 167 },
			["Marlk|shekzeer"] = { 2, 5, -29, 1271 },
			["Ginftw|shekzeer"] = { 1, 4, 2, 1321 },
			["Hopedieslast|shekzeer"] = { 4, 0, 50, 1247 },
			["Sheidheda|shekzeer"] = { 4, 0, 49, 1247 },
			["Shlouh|shekzeer"] = { 2, 2, -4, 1356 },
			["Stopsheep|shekzeer"] = { 2, 2, 5, 1357 },
			["Zirkniaq|shekzeer"] = { 0, 4, -5, 1427 },
			["Bakomba|shekzeer"] = { 3, 0, 19, 74 },
			["Commitment|shekzeer"] = { 2, 1, 5, 1379 },
			["Karnex|shekzeer"] = { 3, 0, 27, 1427 },
			["Kream|shekzeer"] = { 3, 0, 33, 167 },
			["Zhili|hoptallus"] = { 3, 0, 27, 1427 },
			["Цианидвектор|flamegor"] = { 3, 0, 23, 182 },
			["Abdiwallahi|shekzeer"] = { 2, 0, 27, 1247 },
			["Batix|shekzeer"] = { 1, 1, 6, 1299 },
			["Choroba|mirage-raceway"] = { 0, 2, -2, 82 },
			["Flárin|shekzeer"] = { 2, 0, 10, 77 },
			["Idontflinch|garalon"] = { 1, 1, -4, 1427 },
			["Kalreth|shekzeer"] = { 1, 1, -3, 1378 },
			["Reginalds|shekzeer"] = { 1, 1, -12, 1406 },
			["Tenex|norushen"] = { 0, 2, -24, 1427 },
			["Bibeed|shekzeer"] = { 1, 0, 21, 1309 },
			["Flárín|shekzeer"] = { 1, 0, 8, 104 },
			["Froheostern|shekzeer"] = { 1, 0, 3, 1342 },
			["Healdbyme|shekzeer"] = { 0, 1, -2, 1281 },
			["Sixbullet|hoptallus"] = { 0, 1, -3, 1309 },
			["Tipsons|shekzeer"] = { 0, 1, 0, 65 },
		},
		[2] = {
			["Цианидвектор|flamegor"] = { 10, 8, 156, 140 },
			["Kream|shekzeer"] = { 8, 9, 768, 53 },
			["Frannkytv|shekzeer"] = { 10, 6, 517, 173 },
			["ßenimãru|shekzeer"] = { 9, 6, 719, 126 },
			["Batix|shekzeer"] = { 6, 7, 110, 116 },
			["Crazyskill|shekzeer"] = { 6, 7, 503, 199 },
			["Bulba|auberdine"] = { 0, 5, 0, 249 },
			["Ineo|shekzeer"] = { 3, 1, 285, 167 },
			["Xasos|mirage-raceway"] = { 3, 1, 288, 167 },
			["Tamr|auberdine"] = { 0, 3, 0, 248 },
			["Ceendare|auberdine"] = { 0, 2, 0, 325 },
			["Cendriier|auberdine"] = { 0, 2, 0, 309 },
			["Sangore|auberdine"] = { 0, 2, 0, 325 },
		},
	},
}

