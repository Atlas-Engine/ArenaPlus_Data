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
	built = 1796659228,
	builtText = "2026-12-07 11:00 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[2] = {
			["Bulba|auberdine"] = { 0, 5, 0, 9 },
			["Tamr|auberdine"] = { 0, 3, 0, 8 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[2] = {
			["Bulba|auberdine"] = { 0, 5, 0, 9 },
			["Tamr|auberdine"] = { 0, 3, 0, 8 },
			["Ceendare|auberdine"] = { 0, 2, 0, 85 },
			["Cendriier|auberdine"] = { 0, 2, 0, 69 },
			["Sangore|auberdine"] = { 0, 2, 0, 85 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[2] = {
			["Bulba|auberdine"] = { 0, 5, 0, 9 },
			["Tamr|auberdine"] = { 0, 3, 0, 8 },
			["Ceendare|auberdine"] = { 0, 2, 0, 85 },
			["Cendriier|auberdine"] = { 0, 2, 0, 69 },
			["Sangore|auberdine"] = { 0, 2, 0, 85 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[2] = {
			["Bulba|auberdine"] = { 0, 5, 0, 9 },
			["Tamr|auberdine"] = { 0, 3, 0, 8 },
			["Ceendare|auberdine"] = { 0, 2, 0, 85 },
			["Cendriier|auberdine"] = { 0, 2, 0, 69 },
			["Sangore|auberdine"] = { 0, 2, 0, 85 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Лордметал|flamegor"] = { 17, 23, 153, 1093 },
			["Лилрой|flamegor"] = { 14, 21, -59, 1105 },
			["Madaurmada|shekzeer"] = { 14, 16, -9, 1007 },
			["Qwanya|shekzeer"] = { 14, 16, -28, 1123 },
			["Yhwatch|shekzeer"] = { 24, 3, 89, 1109 },
			["Прокнула|flamegor"] = { 12, 15, 21, 1007 },
			["Шаманнутая|flamegor"] = { 12, 15, 53, 1151 },
			["Savexx|shekzeer"] = { 12, 13, 16, 1007 },
			["Biggestegoeu|shekzeer"] = { 21, 3, 63, 956 },
			["Brazqrx|shekzeer"] = { 13, 10, 30, 1091 },
			["Frannkytv|shekzeer"] = { 8, 15, -28, 1007 },
			["Ivonsa|garalon"] = { 9, 10, -15, 1063 },
			["Dkv|garalon"] = { 7, 10, -28, 1120 },
			["ßonnießlue|shekzeer"] = { 14, 2, 27, 1097 },
			["Cõmbustz|shekzeer"] = { 6, 9, -9, 1074 },
			["Rainbowrïder|shekzeer"] = { 6, 9, -15, 1074 },
			["Karnex|shekzeer"] = { 8, 6, 6, 1187 },
			["Lilrooster|shekzeer"] = { 5, 9, -21, 934 },
			["Choroba|mirage-raceway"] = { 10, 3, 82, 1229 },
			["Királyfickó|shekzeer"] = { 11, 2, 6, 956 },
			["Ayvara|shekzeer"] = { 5, 7, 10, 1114 },
			["Mythrugun|shekzeer"] = { 5, 7, 10, 1093 },
			["Cuckmycoocon|shekzeer"] = { 8, 3, 59, 1134 },
			["Huanita|shekzeer"] = { 3, 8, -23, 1071 },
			["Marlk|shekzeer"] = { 4, 7, -38, 1031 },
			["Tackiella|shekzeer"] = { 3, 8, -23, 1071 },
			["Triplepizza|shekzeer"] = { 8, 3, 47, 1137 },
			["Ineozalto|mirage-raceway"] = { 5, 5, 96, 1084 },
			["Yezze|garalon"] = { 6, 3, 28, 1116 },
			["Zok|shekzeer"] = { 3, 6, -30, 941 },
			["Хаулдженкинс|flamegor"] = { 6, 3, 58, 1110 },
			["Tastemydmg|shekzeer"] = { 5, 3, 20, 1255 },
			["Tyralíon|shekzeer"] = { 5, 3, 20, 1254 },
			["Alesant|shekzeer"] = { 4, 3, 2, 1349 },
			["Injurieux|shekzeer"] = { 4, 3, 8, 1348 },
			["Snairip|shekzeer"] = { 3, 4, 36, 1270 },
			["ßenimãru|shekzeer"] = { 5, 2, 26, 1285 },
			["Bozzclqwnx|shekzeer"] = { 2, 4, -21, 1344 },
			["Derxibro|shekzeer"] = { 2, 4, -28, 1410 },
			["Ginftw|shekzeer"] = { 1, 4, 2, 1081 },
			["Hopedieslast|shekzeer"] = { 4, 0, 50, 1007 },
			["Sheidheda|shekzeer"] = { 4, 0, 49, 1007 },
			["Shlouh|shekzeer"] = { 2, 2, -4, 1116 },
			["Stopsheep|shekzeer"] = { 2, 2, 5, 1117 },
			["Zirkniaq|shekzeer"] = { 0, 4, -5, 1187 },
			["Cavitas|everlook"] = { 3, 0, 19, 1250 },
			["Commitment|shekzeer"] = { 2, 1, 5, 1139 },
			["Xuen|everlook"] = { 3, 0, 20, 1258 },
			["Zhili|hoptallus"] = { 3, 0, 27, 1187 },
			["Abdiwallahi|shekzeer"] = { 2, 0, 27, 1007 },
			["Batix|shekzeer"] = { 1, 1, 6, 1059 },
			["Enjoybro|shekzeer"] = { 0, 2, -22, 1227 },
			["Idontflinch|garalon"] = { 1, 1, -4, 1187 },
			["Kalreth|shekzeer"] = { 1, 1, -3, 1138 },
			["Keyoo|shekzeer"] = { 1, 1, 5, 1262 },
			["Reginalds|shekzeer"] = { 1, 1, -12, 1166 },
			["Tenex|norushen"] = { 0, 2, -24, 1187 },
			["Bibeed|shekzeer"] = { 1, 0, 21, 1069 },
			["Froheostern|shekzeer"] = { 1, 0, 3, 1102 },
			["Healdbyme|shekzeer"] = { 0, 1, -2, 1041 },
			["Sixbullet|hoptallus"] = { 0, 1, -3, 1069 },
		},
		[2] = {
			["Bulba|auberdine"] = { 0, 5, 0, 9 },
			["Tamr|auberdine"] = { 0, 3, 0, 8 },
			["Ceendare|auberdine"] = { 0, 2, 0, 85 },
			["Cendriier|auberdine"] = { 0, 2, 0, 69 },
			["Sangore|auberdine"] = { 0, 2, 0, 85 },
		},
	},
}

