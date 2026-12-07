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
	built = 1796670024,
	builtText = "2026-12-07 02:00 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Bakomba|shekzeer"] = { 3, 0, 19, 14 },
			["Choroba|mirage-raceway"] = { 0, 2, -2, 22 },
			["Flárin|shekzeer"] = { 2, 0, 10, 17 },
			["Flárín|shekzeer"] = { 1, 0, 8, 44 },
		},
		[2] = {
			["Batix|shekzeer"] = { 0, 1, 0, 56 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Momeny|norushen"] = { 7, 3, 20, 107 },
			["Zerback|norushen"] = { 7, 3, 14, 107 },
			["Ineo|shekzeer"] = { 1, 7, -22, 107 },
			["Bakomba|shekzeer"] = { 3, 0, 19, 14 },
			["Kream|shekzeer"] = { 3, 0, 33, 107 },
			["Цианидвектор|flamegor"] = { 3, 0, 23, 122 },
			["Choroba|mirage-raceway"] = { 0, 2, -2, 22 },
			["Flárin|shekzeer"] = { 2, 0, 10, 17 },
			["Flárín|shekzeer"] = { 1, 0, 8, 44 },
		},
		[2] = {
			["Цианидвектор|flamegor"] = { 10, 8, 156, 80 },
			["Frannkytv|shekzeer"] = { 10, 6, 517, 113 },
			["ßenimãru|shekzeer"] = { 9, 6, 719, 66 },
			["Kream|shekzeer"] = { 8, 6, 768, 107 },
			["Batix|shekzeer"] = { 6, 7, 110, 56 },
			["Crazyskill|shekzeer"] = { 6, 7, 503, 139 },
			["Ineo|shekzeer"] = { 3, 1, 285, 107 },
			["Xasos|mirage-raceway"] = { 3, 1, 288, 107 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Momeny|norushen"] = { 7, 3, 20, 107 },
			["Zerback|norushen"] = { 7, 3, 14, 107 },
			["Ineo|shekzeer"] = { 1, 7, -22, 107 },
			["Bakomba|shekzeer"] = { 3, 0, 19, 14 },
			["Kream|shekzeer"] = { 3, 0, 33, 107 },
			["Цианидвектор|flamegor"] = { 3, 0, 23, 122 },
			["Choroba|mirage-raceway"] = { 0, 2, -2, 22 },
			["Flárin|shekzeer"] = { 2, 0, 10, 17 },
			["Flárín|shekzeer"] = { 1, 0, 8, 44 },
		},
		[2] = {
			["Цианидвектор|flamegor"] = { 10, 8, 156, 80 },
			["Frannkytv|shekzeer"] = { 10, 6, 517, 113 },
			["ßenimãru|shekzeer"] = { 9, 6, 719, 66 },
			["Kream|shekzeer"] = { 8, 6, 768, 107 },
			["Batix|shekzeer"] = { 6, 7, 110, 56 },
			["Crazyskill|shekzeer"] = { 6, 7, 503, 139 },
			["Bulba|auberdine"] = { 0, 5, 0, 189 },
			["Ineo|shekzeer"] = { 3, 1, 285, 107 },
			["Xasos|mirage-raceway"] = { 3, 1, 288, 107 },
			["Tamr|auberdine"] = { 0, 3, 0, 188 },
			["Ceendare|auberdine"] = { 0, 2, 0, 265 },
			["Cendriier|auberdine"] = { 0, 2, 0, 249 },
			["Sangore|auberdine"] = { 0, 2, 0, 265 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Momeny|norushen"] = { 7, 3, 20, 107 },
			["Zerback|norushen"] = { 7, 3, 14, 107 },
			["Ineo|shekzeer"] = { 1, 7, -22, 107 },
			["Bakomba|shekzeer"] = { 3, 0, 19, 14 },
			["Kream|shekzeer"] = { 3, 0, 33, 107 },
			["Цианидвектор|flamegor"] = { 3, 0, 23, 122 },
			["Choroba|mirage-raceway"] = { 0, 2, -2, 22 },
			["Flárin|shekzeer"] = { 2, 0, 10, 17 },
			["Flárín|shekzeer"] = { 1, 0, 8, 44 },
		},
		[2] = {
			["Цианидвектор|flamegor"] = { 10, 8, 156, 80 },
			["Frannkytv|shekzeer"] = { 10, 6, 517, 113 },
			["ßenimãru|shekzeer"] = { 9, 6, 719, 66 },
			["Kream|shekzeer"] = { 8, 6, 768, 107 },
			["Batix|shekzeer"] = { 6, 7, 110, 56 },
			["Crazyskill|shekzeer"] = { 6, 7, 503, 139 },
			["Bulba|auberdine"] = { 0, 5, 0, 189 },
			["Ineo|shekzeer"] = { 3, 1, 285, 107 },
			["Xasos|mirage-raceway"] = { 3, 1, 288, 107 },
			["Tamr|auberdine"] = { 0, 3, 0, 188 },
			["Ceendare|auberdine"] = { 0, 2, 0, 265 },
			["Cendriier|auberdine"] = { 0, 2, 0, 249 },
			["Sangore|auberdine"] = { 0, 2, 0, 265 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Лордметал|flamegor"] = { 15, 19, 148, 1273 },
			["Лилрой|flamegor"] = { 12, 17, -29, 1285 },
			["Прокнула|flamegor"] = { 12, 15, 21, 1187 },
			["Шаманнутая|flamegor"] = { 12, 15, 53, 1331 },
			["Brazqrx|shekzeer"] = { 11, 8, 32, 1271 },
			["Dkv|garalon"] = { 7, 10, -28, 1300 },
			["Savexx|shekzeer"] = { 7, 9, 1, 1187 },
			["ßonnießlue|shekzeer"] = { 14, 2, 27, 1277 },
			["Yhwatch|shekzeer"] = { 14, 2, 28, 1289 },
			["Choroba|mirage-raceway"] = { 10, 5, 80, 22 },
			["Cõmbustz|shekzeer"] = { 6, 9, -9, 1254 },
			["Madaurmada|shekzeer"] = { 9, 6, 27, 1187 },
			["Qwanya|shekzeer"] = { 9, 6, 21, 1303 },
			["Rainbowrïder|shekzeer"] = { 6, 9, -15, 1254 },
			["Frannkytv|shekzeer"] = { 3, 11, -56, 1187 },
			["Lilrooster|shekzeer"] = { 5, 9, -21, 1114 },
			["Biggestegoeu|shekzeer"] = { 11, 2, 9, 1136 },
			["Ivonsa|garalon"] = { 7, 6, 8, 1243 },
			["Királyfickó|shekzeer"] = { 11, 2, 6, 1136 },
			["Ayvara|shekzeer"] = { 5, 7, 10, 1294 },
			["Mythrugun|shekzeer"] = { 5, 7, 10, 1273 },
			["Cuckmycoocon|shekzeer"] = { 8, 3, 59, 1314 },
			["Huanita|shekzeer"] = { 3, 8, -23, 1251 },
			["Tackiella|shekzeer"] = { 3, 8, -23, 1251 },
			["Triplepizza|shekzeer"] = { 8, 3, 47, 1317 },
			["Ineozalto|mirage-raceway"] = { 5, 5, 96, 1264 },
			["Momeny|norushen"] = { 7, 3, 20, 107 },
			["Zerback|norushen"] = { 7, 3, 14, 107 },
			["Yezze|garalon"] = { 6, 3, 28, 1296 },
			["Zok|shekzeer"] = { 3, 6, -30, 1120 },
			["Хаулдженкинс|flamegor"] = { 6, 3, 58, 1290 },
			["Ineo|shekzeer"] = { 1, 7, -22, 107 },
			["Tastemydmg|shekzeer"] = { 5, 3, 20, 1435 },
			["Tyralíon|shekzeer"] = { 5, 3, 20, 1434 },
			["Marlk|shekzeer"] = { 2, 5, -29, 1211 },
			["Ginftw|shekzeer"] = { 1, 4, 2, 1261 },
			["Hopedieslast|shekzeer"] = { 4, 0, 50, 1187 },
			["Sheidheda|shekzeer"] = { 4, 0, 49, 1187 },
			["Shlouh|shekzeer"] = { 2, 2, -4, 1296 },
			["Stopsheep|shekzeer"] = { 2, 2, 5, 1297 },
			["Zirkniaq|shekzeer"] = { 0, 4, -5, 1367 },
			["Bakomba|shekzeer"] = { 3, 0, 19, 14 },
			["Cavitas|everlook"] = { 3, 0, 19, 1430 },
			["Commitment|shekzeer"] = { 2, 1, 5, 1319 },
			["Karnex|shekzeer"] = { 3, 0, 27, 1367 },
			["Kream|shekzeer"] = { 3, 0, 33, 107 },
			["Xuen|everlook"] = { 3, 0, 20, 1438 },
			["Zhili|hoptallus"] = { 3, 0, 27, 1367 },
			["Цианидвектор|flamegor"] = { 3, 0, 23, 122 },
			["Abdiwallahi|shekzeer"] = { 2, 0, 27, 1187 },
			["Batix|shekzeer"] = { 1, 1, 6, 1239 },
			["Enjoybro|shekzeer"] = { 0, 2, -22, 1407 },
			["Flárin|shekzeer"] = { 2, 0, 10, 17 },
			["Idontflinch|garalon"] = { 1, 1, -4, 1367 },
			["Kalreth|shekzeer"] = { 1, 1, -3, 1318 },
			["Reginalds|shekzeer"] = { 1, 1, -12, 1346 },
			["Tenex|norushen"] = { 0, 2, -24, 1367 },
			["Bibeed|shekzeer"] = { 1, 0, 21, 1249 },
			["Flárín|shekzeer"] = { 1, 0, 8, 44 },
			["Froheostern|shekzeer"] = { 1, 0, 3, 1282 },
			["Healdbyme|shekzeer"] = { 0, 1, -2, 1221 },
			["Sixbullet|hoptallus"] = { 0, 1, -3, 1249 },
		},
		[2] = {
			["Цианидвектор|flamegor"] = { 10, 8, 156, 80 },
			["Frannkytv|shekzeer"] = { 10, 6, 517, 113 },
			["ßenimãru|shekzeer"] = { 9, 6, 719, 66 },
			["Kream|shekzeer"] = { 8, 6, 768, 107 },
			["Batix|shekzeer"] = { 6, 7, 110, 56 },
			["Crazyskill|shekzeer"] = { 6, 7, 503, 139 },
			["Bulba|auberdine"] = { 0, 5, 0, 189 },
			["Ineo|shekzeer"] = { 3, 1, 285, 107 },
			["Xasos|mirage-raceway"] = { 3, 1, 288, 107 },
			["Tamr|auberdine"] = { 0, 3, 0, 188 },
			["Ceendare|auberdine"] = { 0, 2, 0, 265 },
			["Cendriier|auberdine"] = { 0, 2, 0, 249 },
			["Sangore|auberdine"] = { 0, 2, 0, 265 },
		},
	},
}

