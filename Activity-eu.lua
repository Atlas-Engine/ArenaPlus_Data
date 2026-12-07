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
	built = 1796655627,
	builtText = "2026-12-07 10:00 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[2] = {
			["Ceendare|auberdine"] = { 0, 2, 0, 25 },
			["Cendriier|auberdine"] = { 0, 2, 0, 9 },
			["Sangore|auberdine"] = { 0, 2, 0, 25 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[2] = {
			["Ceendare|auberdine"] = { 0, 2, 0, 25 },
			["Cendriier|auberdine"] = { 0, 2, 0, 9 },
			["Sangore|auberdine"] = { 0, 2, 0, 25 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[2] = {
			["Ceendare|auberdine"] = { 0, 2, 0, 25 },
			["Cendriier|auberdine"] = { 0, 2, 0, 9 },
			["Sangore|auberdine"] = { 0, 2, 0, 25 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[2] = {
			["Ceendare|auberdine"] = { 0, 2, 0, 25 },
			["Cendriier|auberdine"] = { 0, 2, 0, 9 },
			["Sangore|auberdine"] = { 0, 2, 0, 25 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Лордметал|flamegor"] = { 17, 23, 153, 1033 },
			["Лилрой|flamegor"] = { 14, 21, -59, 1045 },
			["Madaurmada|shekzeer"] = { 14, 16, -9, 947 },
			["Qwanya|shekzeer"] = { 14, 16, -28, 1063 },
			["Yhwatch|shekzeer"] = { 24, 3, 89, 1049 },
			["Прокнула|flamegor"] = { 12, 15, 21, 947 },
			["Шаманнутая|flamegor"] = { 12, 15, 53, 1091 },
			["Savexx|shekzeer"] = { 12, 13, 16, 947 },
			["Biggestegoeu|shekzeer"] = { 21, 3, 63, 896 },
			["Brazqrx|shekzeer"] = { 13, 10, 30, 1031 },
			["Frannkytv|shekzeer"] = { 8, 15, -28, 947 },
			["Ivonsa|garalon"] = { 9, 10, -15, 1003 },
			["Dkv|garalon"] = { 7, 10, -28, 1060 },
			["ßonnießlue|shekzeer"] = { 14, 2, 27, 1037 },
			["Cõmbustz|shekzeer"] = { 6, 9, -9, 1014 },
			["Rainbowrïder|shekzeer"] = { 6, 9, -15, 1014 },
			["Karnex|shekzeer"] = { 8, 6, 6, 1127 },
			["Lilrooster|shekzeer"] = { 5, 9, -21, 874 },
			["Choroba|mirage-raceway"] = { 10, 3, 82, 1169 },
			["Királyfickó|shekzeer"] = { 11, 2, 6, 896 },
			["Ayvara|shekzeer"] = { 5, 7, 10, 1054 },
			["Mythrugun|shekzeer"] = { 5, 7, 10, 1033 },
			["Cuckmycoocon|shekzeer"] = { 8, 3, 59, 1074 },
			["Huanita|shekzeer"] = { 3, 8, -23, 1011 },
			["Marlk|shekzeer"] = { 4, 7, -38, 971 },
			["Tackiella|shekzeer"] = { 3, 8, -23, 1011 },
			["Triplepizza|shekzeer"] = { 8, 3, 47, 1077 },
			["Ineozalto|mirage-raceway"] = { 5, 5, 96, 1024 },
			["Yezze|garalon"] = { 6, 3, 28, 1056 },
			["Zok|shekzeer"] = { 3, 6, -30, 881 },
			["Хаулдженкинс|flamegor"] = { 6, 3, 58, 1050 },
			["Alesant|shekzeer"] = { 4, 4, 0, 1289 },
			["Tastemydmg|shekzeer"] = { 5, 3, 20, 1195 },
			["Tyralíon|shekzeer"] = { 5, 3, 20, 1194 },
			["Conservé|shekzeer"] = { 4, 3, -14, 1424 },
			["Injurieux|shekzeer"] = { 4, 3, 8, 1288 },
			["Snairip|shekzeer"] = { 3, 4, 36, 1210 },
			["ßenimãru|shekzeer"] = { 5, 2, 26, 1225 },
			["Bozzclqwnx|shekzeer"] = { 2, 4, -21, 1284 },
			["Derxibro|shekzeer"] = { 2, 4, -28, 1350 },
			["Ginftw|shekzeer"] = { 1, 4, 2, 1021 },
			["Hopedieslast|shekzeer"] = { 4, 0, 50, 947 },
			["Sheidheda|shekzeer"] = { 4, 0, 49, 947 },
			["Shlouh|shekzeer"] = { 2, 2, -4, 1056 },
			["Stopsheep|shekzeer"] = { 2, 2, 5, 1057 },
			["Zirkniaq|shekzeer"] = { 0, 4, -5, 1127 },
			["Cavitas|everlook"] = { 3, 0, 19, 1190 },
			["Commitment|shekzeer"] = { 2, 1, 5, 1079 },
			["Xuen|everlook"] = { 3, 0, 20, 1198 },
			["Zhili|hoptallus"] = { 3, 0, 27, 1127 },
			["Abdiwallahi|shekzeer"] = { 2, 0, 27, 947 },
			["Batix|shekzeer"] = { 1, 1, 6, 999 },
			["Enjoybro|shekzeer"] = { 0, 2, -22, 1167 },
			["Idontflinch|garalon"] = { 1, 1, -4, 1127 },
			["Kalreth|shekzeer"] = { 1, 1, -3, 1078 },
			["Keyoo|shekzeer"] = { 1, 1, 5, 1202 },
			["Reginalds|shekzeer"] = { 1, 1, -12, 1106 },
			["Tenex|norushen"] = { 0, 2, -24, 1127 },
			["Bibeed|shekzeer"] = { 1, 0, 21, 1009 },
			["Derxi|shekzeer"] = { 1, 0, 12, 1405 },
			["Froheostern|shekzeer"] = { 1, 0, 3, 1042 },
			["Healdbyme|shekzeer"] = { 0, 1, -2, 981 },
			["Sixbullet|hoptallus"] = { 0, 1, -3, 1009 },
		},
		[2] = {
			["Ceendare|auberdine"] = { 0, 2, 0, 25 },
			["Cendriier|auberdine"] = { 0, 2, 0, 9 },
			["Sangore|auberdine"] = { 0, 2, 0, 25 },
		},
	},
}

