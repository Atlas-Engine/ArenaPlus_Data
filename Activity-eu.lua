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
	built = 1796666426,
	builtText = "2026-12-07 01:00 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Momeny|norushen"] = { 7, 3, 20, 47 },
			["Zerback|norushen"] = { 7, 3, 14, 47 },
			["Ineo|shekzeer"] = { 1, 7, -22, 47 },
			["Kream|shekzeer"] = { 3, 0, 33, 47 },
		},
		[2] = {
			["Frannkytv|shekzeer"] = { 10, 6, 517, 53 },
			["Kream|shekzeer"] = { 8, 6, 768, 47 },
			["Batix|shekzeer"] = { 6, 6, 110, 47 },
			["Ineo|shekzeer"] = { 3, 1, 285, 47 },
			["Xasos|mirage-raceway"] = { 3, 1, 288, 47 },
			["ßenimãru|shekzeer"] = { 3, 0, 143, 6 },
			["Цианидвектор|flamegor"] = { 0, 2, 0, 20 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Momeny|norushen"] = { 7, 3, 20, 47 },
			["Zerback|norushen"] = { 7, 3, 14, 47 },
			["Ineo|shekzeer"] = { 1, 7, -22, 47 },
			["Kream|shekzeer"] = { 3, 0, 33, 47 },
			["Цианидвектор|flamegor"] = { 3, 0, 23, 62 },
		},
		[2] = {
			["Цианидвектор|flamegor"] = { 10, 8, 156, 20 },
			["Frannkytv|shekzeer"] = { 10, 6, 517, 53 },
			["ßenimãru|shekzeer"] = { 9, 6, 719, 6 },
			["Kream|shekzeer"] = { 8, 6, 768, 47 },
			["Crazyskill|shekzeer"] = { 6, 7, 503, 79 },
			["Batix|shekzeer"] = { 6, 6, 110, 47 },
			["Bulba|auberdine"] = { 0, 5, 0, 129 },
			["Ineo|shekzeer"] = { 3, 1, 285, 47 },
			["Xasos|mirage-raceway"] = { 3, 1, 288, 47 },
			["Tamr|auberdine"] = { 0, 3, 0, 128 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Momeny|norushen"] = { 7, 3, 20, 47 },
			["Zerback|norushen"] = { 7, 3, 14, 47 },
			["Ineo|shekzeer"] = { 1, 7, -22, 47 },
			["Kream|shekzeer"] = { 3, 0, 33, 47 },
			["Цианидвектор|flamegor"] = { 3, 0, 23, 62 },
		},
		[2] = {
			["Цианидвектор|flamegor"] = { 10, 8, 156, 20 },
			["Frannkytv|shekzeer"] = { 10, 6, 517, 53 },
			["ßenimãru|shekzeer"] = { 9, 6, 719, 6 },
			["Kream|shekzeer"] = { 8, 6, 768, 47 },
			["Crazyskill|shekzeer"] = { 6, 7, 503, 79 },
			["Batix|shekzeer"] = { 6, 6, 110, 47 },
			["Bulba|auberdine"] = { 0, 5, 0, 129 },
			["Ineo|shekzeer"] = { 3, 1, 285, 47 },
			["Xasos|mirage-raceway"] = { 3, 1, 288, 47 },
			["Tamr|auberdine"] = { 0, 3, 0, 128 },
			["Ceendare|auberdine"] = { 0, 2, 0, 205 },
			["Cendriier|auberdine"] = { 0, 2, 0, 189 },
			["Sangore|auberdine"] = { 0, 2, 0, 205 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Momeny|norushen"] = { 7, 3, 20, 47 },
			["Zerback|norushen"] = { 7, 3, 14, 47 },
			["Ineo|shekzeer"] = { 1, 7, -22, 47 },
			["Kream|shekzeer"] = { 3, 0, 33, 47 },
			["Цианидвектор|flamegor"] = { 3, 0, 23, 62 },
		},
		[2] = {
			["Цианидвектор|flamegor"] = { 10, 8, 156, 20 },
			["Frannkytv|shekzeer"] = { 10, 6, 517, 53 },
			["ßenimãru|shekzeer"] = { 9, 6, 719, 6 },
			["Kream|shekzeer"] = { 8, 6, 768, 47 },
			["Crazyskill|shekzeer"] = { 6, 7, 503, 79 },
			["Batix|shekzeer"] = { 6, 6, 110, 47 },
			["Bulba|auberdine"] = { 0, 5, 0, 129 },
			["Ineo|shekzeer"] = { 3, 1, 285, 47 },
			["Xasos|mirage-raceway"] = { 3, 1, 288, 47 },
			["Tamr|auberdine"] = { 0, 3, 0, 128 },
			["Ceendare|auberdine"] = { 0, 2, 0, 205 },
			["Cendriier|auberdine"] = { 0, 2, 0, 189 },
			["Sangore|auberdine"] = { 0, 2, 0, 205 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Лордметал|flamegor"] = { 15, 19, 148, 1213 },
			["Лилрой|flamegor"] = { 12, 17, -29, 1225 },
			["Прокнула|flamegor"] = { 12, 15, 21, 1127 },
			["Шаманнутая|flamegor"] = { 12, 15, 53, 1271 },
			["Savexx|shekzeer"] = { 10, 12, 7, 1127 },
			["Frannkytv|shekzeer"] = { 6, 14, -41, 1127 },
			["Brazqrx|shekzeer"] = { 11, 8, 32, 1211 },
			["Dkv|garalon"] = { 7, 10, -28, 1240 },
			["ßonnießlue|shekzeer"] = { 14, 2, 27, 1217 },
			["Yhwatch|shekzeer"] = { 14, 2, 28, 1229 },
			["Cõmbustz|shekzeer"] = { 6, 9, -9, 1194 },
			["Madaurmada|shekzeer"] = { 9, 6, 27, 1127 },
			["Qwanya|shekzeer"] = { 9, 6, 21, 1243 },
			["Rainbowrïder|shekzeer"] = { 6, 9, -15, 1194 },
			["Lilrooster|shekzeer"] = { 5, 9, -21, 1054 },
			["Biggestegoeu|shekzeer"] = { 11, 2, 9, 1076 },
			["Choroba|mirage-raceway"] = { 10, 3, 82, 1349 },
			["Ivonsa|garalon"] = { 7, 6, 8, 1183 },
			["Királyfickó|shekzeer"] = { 11, 2, 6, 1076 },
			["Ayvara|shekzeer"] = { 5, 7, 10, 1234 },
			["Mythrugun|shekzeer"] = { 5, 7, 10, 1213 },
			["Cuckmycoocon|shekzeer"] = { 8, 3, 59, 1254 },
			["Huanita|shekzeer"] = { 3, 8, -23, 1191 },
			["Tackiella|shekzeer"] = { 3, 8, -23, 1191 },
			["Triplepizza|shekzeer"] = { 8, 3, 47, 1257 },
			["Ineozalto|mirage-raceway"] = { 5, 5, 96, 1204 },
			["Momeny|norushen"] = { 7, 3, 20, 47 },
			["Zerback|norushen"] = { 7, 3, 14, 47 },
			["Yezze|garalon"] = { 6, 3, 28, 1236 },
			["Zok|shekzeer"] = { 3, 6, -30, 1061 },
			["Хаулдженкинс|flamegor"] = { 6, 3, 58, 1230 },
			["Ineo|shekzeer"] = { 1, 7, -22, 47 },
			["Tastemydmg|shekzeer"] = { 5, 3, 20, 1375 },
			["Tyralíon|shekzeer"] = { 5, 3, 20, 1374 },
			["Marlk|shekzeer"] = { 2, 5, -29, 1151 },
			["Snairip|shekzeer"] = { 3, 4, 36, 1390 },
			["Ginftw|shekzeer"] = { 1, 4, 2, 1201 },
			["Hopedieslast|shekzeer"] = { 4, 0, 50, 1127 },
			["Sheidheda|shekzeer"] = { 4, 0, 49, 1127 },
			["Shlouh|shekzeer"] = { 2, 2, -4, 1236 },
			["Stopsheep|shekzeer"] = { 2, 2, 5, 1237 },
			["Zirkniaq|shekzeer"] = { 0, 4, -5, 1307 },
			["Cavitas|everlook"] = { 3, 0, 19, 1370 },
			["Commitment|shekzeer"] = { 2, 1, 5, 1259 },
			["Karnex|shekzeer"] = { 3, 0, 27, 1307 },
			["Kream|shekzeer"] = { 3, 0, 33, 47 },
			["ßenimãru|shekzeer"] = { 3, 0, 28, 1405 },
			["Xuen|everlook"] = { 3, 0, 20, 1378 },
			["Zhili|hoptallus"] = { 3, 0, 27, 1307 },
			["Цианидвектор|flamegor"] = { 3, 0, 23, 62 },
			["Abdiwallahi|shekzeer"] = { 2, 0, 27, 1127 },
			["Batix|shekzeer"] = { 1, 1, 6, 1179 },
			["Enjoybro|shekzeer"] = { 0, 2, -22, 1347 },
			["Idontflinch|garalon"] = { 1, 1, -4, 1307 },
			["Kalreth|shekzeer"] = { 1, 1, -3, 1258 },
			["Keyoo|shekzeer"] = { 1, 1, 5, 1382 },
			["Reginalds|shekzeer"] = { 1, 1, -12, 1286 },
			["Tenex|norushen"] = { 0, 2, -24, 1307 },
			["Bibeed|shekzeer"] = { 1, 0, 21, 1189 },
			["Froheostern|shekzeer"] = { 1, 0, 3, 1222 },
			["Healdbyme|shekzeer"] = { 0, 1, -2, 1161 },
			["Sixbullet|hoptallus"] = { 0, 1, -3, 1189 },
		},
		[2] = {
			["Цианидвектор|flamegor"] = { 10, 8, 156, 20 },
			["Frannkytv|shekzeer"] = { 10, 6, 517, 53 },
			["ßenimãru|shekzeer"] = { 9, 6, 719, 6 },
			["Kream|shekzeer"] = { 8, 6, 768, 47 },
			["Crazyskill|shekzeer"] = { 6, 7, 503, 79 },
			["Batix|shekzeer"] = { 6, 6, 110, 47 },
			["Bulba|auberdine"] = { 0, 5, 0, 129 },
			["Ineo|shekzeer"] = { 3, 1, 285, 47 },
			["Xasos|mirage-raceway"] = { 3, 1, 288, 47 },
			["Tamr|auberdine"] = { 0, 3, 0, 128 },
			["Ceendare|auberdine"] = { 0, 2, 0, 205 },
			["Cendriier|auberdine"] = { 0, 2, 0, 189 },
			["Sangore|auberdine"] = { 0, 2, 0, 205 },
		},
	},
}

