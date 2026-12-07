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
	built = 1796662830,
	builtText = "2026-12-07 12:00 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Цианидвектор|flamegor"] = { 3, 0, 23, 2 },
		},
		[2] = {
			["Цианидвектор|flamegor"] = { 10, 6, 156, 2 },
			["Crazyskill|shekzeer"] = { 6, 7, 503, 19 },
			["ßenimãru|shekzeer"] = { 6, 6, 576, 20 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Цианидвектор|flamegor"] = { 3, 0, 23, 2 },
		},
		[2] = {
			["Цианидвектор|flamegor"] = { 10, 6, 156, 2 },
			["Crazyskill|shekzeer"] = { 6, 7, 503, 19 },
			["ßenimãru|shekzeer"] = { 6, 6, 576, 20 },
			["Bulba|auberdine"] = { 0, 5, 0, 69 },
			["Tamr|auberdine"] = { 0, 3, 0, 68 },
			["Ceendare|auberdine"] = { 0, 2, 0, 145 },
			["Cendriier|auberdine"] = { 0, 2, 0, 129 },
			["Sangore|auberdine"] = { 0, 2, 0, 145 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Цианидвектор|flamegor"] = { 3, 0, 23, 2 },
		},
		[2] = {
			["Цианидвектор|flamegor"] = { 10, 6, 156, 2 },
			["Crazyskill|shekzeer"] = { 6, 7, 503, 19 },
			["ßenimãru|shekzeer"] = { 6, 6, 576, 20 },
			["Bulba|auberdine"] = { 0, 5, 0, 69 },
			["Tamr|auberdine"] = { 0, 3, 0, 68 },
			["Ceendare|auberdine"] = { 0, 2, 0, 145 },
			["Cendriier|auberdine"] = { 0, 2, 0, 129 },
			["Sangore|auberdine"] = { 0, 2, 0, 145 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Цианидвектор|flamegor"] = { 3, 0, 23, 2 },
		},
		[2] = {
			["Цианидвектор|flamegor"] = { 10, 6, 156, 2 },
			["Crazyskill|shekzeer"] = { 6, 7, 503, 19 },
			["ßenimãru|shekzeer"] = { 6, 6, 576, 20 },
			["Bulba|auberdine"] = { 0, 5, 0, 69 },
			["Tamr|auberdine"] = { 0, 3, 0, 68 },
			["Ceendare|auberdine"] = { 0, 2, 0, 145 },
			["Cendriier|auberdine"] = { 0, 2, 0, 129 },
			["Sangore|auberdine"] = { 0, 2, 0, 145 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Лордметал|flamegor"] = { 17, 23, 153, 1153 },
			["Лилрой|flamegor"] = { 14, 21, -59, 1165 },
			["Madaurmada|shekzeer"] = { 14, 16, -9, 1068 },
			["Qwanya|shekzeer"] = { 14, 16, -28, 1183 },
			["Прокнула|flamegor"] = { 12, 15, 21, 1068 },
			["Шаманнутая|flamegor"] = { 12, 15, 53, 1211 },
			["Savexx|shekzeer"] = { 12, 13, 16, 1068 },
			["Brazqrx|shekzeer"] = { 13, 10, 30, 1151 },
			["Frannkytv|shekzeer"] = { 8, 15, -28, 1068 },
			["Ivonsa|garalon"] = { 9, 10, -15, 1123 },
			["Dkv|garalon"] = { 7, 10, -28, 1180 },
			["ßonnießlue|shekzeer"] = { 14, 2, 27, 1157 },
			["Yhwatch|shekzeer"] = { 14, 2, 28, 1169 },
			["Cõmbustz|shekzeer"] = { 6, 9, -9, 1134 },
			["Rainbowrïder|shekzeer"] = { 6, 9, -15, 1134 },
			["Karnex|shekzeer"] = { 8, 6, 6, 1248 },
			["Lilrooster|shekzeer"] = { 5, 9, -21, 994 },
			["Biggestegoeu|shekzeer"] = { 11, 2, 9, 1016 },
			["Choroba|mirage-raceway"] = { 10, 3, 82, 1289 },
			["Királyfickó|shekzeer"] = { 11, 2, 6, 1016 },
			["Ayvara|shekzeer"] = { 5, 7, 10, 1174 },
			["Mythrugun|shekzeer"] = { 5, 7, 10, 1153 },
			["Cuckmycoocon|shekzeer"] = { 8, 3, 59, 1195 },
			["Huanita|shekzeer"] = { 3, 8, -23, 1131 },
			["Marlk|shekzeer"] = { 4, 7, -38, 1091 },
			["Tackiella|shekzeer"] = { 3, 8, -23, 1131 },
			["Triplepizza|shekzeer"] = { 8, 3, 47, 1197 },
			["Ineozalto|mirage-raceway"] = { 5, 5, 96, 1144 },
			["Yezze|garalon"] = { 6, 3, 28, 1176 },
			["Zok|shekzeer"] = { 3, 6, -30, 1001 },
			["Хаулдженкинс|flamegor"] = { 6, 3, 58, 1170 },
			["Tastemydmg|shekzeer"] = { 5, 3, 20, 1315 },
			["Tyralíon|shekzeer"] = { 5, 3, 20, 1314 },
			["Alesant|shekzeer"] = { 4, 3, 2, 1409 },
			["Injurieux|shekzeer"] = { 4, 3, 8, 1408 },
			["Snairip|shekzeer"] = { 3, 4, 36, 1330 },
			["ßenimãru|shekzeer"] = { 5, 2, 26, 1345 },
			["Bozzclqwnx|shekzeer"] = { 2, 4, -21, 1404 },
			["Ginftw|shekzeer"] = { 1, 4, 2, 1141 },
			["Hopedieslast|shekzeer"] = { 4, 0, 50, 1068 },
			["Sheidheda|shekzeer"] = { 4, 0, 49, 1068 },
			["Shlouh|shekzeer"] = { 2, 2, -4, 1176 },
			["Stopsheep|shekzeer"] = { 2, 2, 5, 1177 },
			["Zirkniaq|shekzeer"] = { 0, 4, -5, 1248 },
			["Cavitas|everlook"] = { 3, 0, 19, 1310 },
			["Commitment|shekzeer"] = { 2, 1, 5, 1199 },
			["Xuen|everlook"] = { 3, 0, 20, 1318 },
			["Zhili|hoptallus"] = { 3, 0, 27, 1248 },
			["Цианидвектор|flamegor"] = { 3, 0, 23, 2 },
			["Abdiwallahi|shekzeer"] = { 2, 0, 27, 1068 },
			["Batix|shekzeer"] = { 1, 1, 6, 1119 },
			["Enjoybro|shekzeer"] = { 0, 2, -22, 1287 },
			["Idontflinch|garalon"] = { 1, 1, -4, 1248 },
			["Kalreth|shekzeer"] = { 1, 1, -3, 1198 },
			["Keyoo|shekzeer"] = { 1, 1, 5, 1322 },
			["Reginalds|shekzeer"] = { 1, 1, -12, 1226 },
			["Tenex|norushen"] = { 0, 2, -24, 1248 },
			["Bibeed|shekzeer"] = { 1, 0, 21, 1129 },
			["Froheostern|shekzeer"] = { 1, 0, 3, 1162 },
			["Healdbyme|shekzeer"] = { 0, 1, -2, 1101 },
			["Sixbullet|hoptallus"] = { 0, 1, -3, 1129 },
		},
		[2] = {
			["Цианидвектор|flamegor"] = { 10, 6, 156, 2 },
			["Crazyskill|shekzeer"] = { 6, 7, 503, 19 },
			["ßenimãru|shekzeer"] = { 6, 6, 576, 20 },
			["Bulba|auberdine"] = { 0, 5, 0, 69 },
			["Tamr|auberdine"] = { 0, 3, 0, 68 },
			["Ceendare|auberdine"] = { 0, 2, 0, 145 },
			["Cendriier|auberdine"] = { 0, 2, 0, 129 },
			["Sangore|auberdine"] = { 0, 2, 0, 145 },
		},
	},
}

