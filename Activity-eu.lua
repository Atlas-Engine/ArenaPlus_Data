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
	built = 1796648424,
	builtText = "2026-12-07 08:00 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
	},
	[12] = {  -- the last 12 hour(s)
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Madaurmada|shekzeer"] = { 19, 21, -30, 827 },
			["Лордметал|flamegor"] = { 17, 23, 153, 913 },
			["Лилрой|flamegor"] = { 14, 21, -59, 925 },
			["Qwanya|shekzeer"] = { 17, 16, 0, 943 },
			["Yhwatch|shekzeer"] = { 24, 4, 74, 929 },
			["Прокнула|flamegor"] = { 12, 15, 21, 827 },
			["Шаманнутая|flamegor"] = { 12, 15, 53, 971 },
			["Biggestegoeu|shekzeer"] = { 21, 4, 48, 776 },
			["Savexx|shekzeer"] = { 12, 13, 16, 827 },
			["Brazqrx|shekzeer"] = { 13, 10, 30, 911 },
			["Frannkytv|shekzeer"] = { 8, 15, -28, 827 },
			["Ivonsa|garalon"] = { 9, 10, -15, 883 },
			["Dkv|garalon"] = { 7, 10, -28, 940 },
			["ßonnießlue|shekzeer"] = { 14, 2, 27, 917 },
			["Cõmbustz|shekzeer"] = { 6, 9, -9, 894 },
			["Rainbowrïder|shekzeer"] = { 6, 9, -15, 894 },
			["Karnex|shekzeer"] = { 8, 6, 6, 1007 },
			["Lilrooster|shekzeer"] = { 5, 9, -21, 754 },
			["Choroba|mirage-raceway"] = { 10, 3, 82, 1049 },
			["Királyfickó|shekzeer"] = { 11, 2, 6, 776 },
			["Ayvara|shekzeer"] = { 5, 7, 10, 934 },
			["Mythrugun|shekzeer"] = { 5, 7, 10, 913 },
			["Conservé|shekzeer"] = { 6, 5, -21, 1304 },
			["Cuckmycoocon|shekzeer"] = { 8, 3, 59, 954 },
			["Huanita|shekzeer"] = { 3, 8, -23, 891 },
			["Marlk|shekzeer"] = { 4, 7, -38, 851 },
			["Tackiella|shekzeer"] = { 3, 8, -23, 891 },
			["Triplepizza|shekzeer"] = { 8, 3, 47, 957 },
			["Ineozalto|mirage-raceway"] = { 5, 5, 96, 904 },
			["Yezze|garalon"] = { 6, 3, 28, 936 },
			["Zok|shekzeer"] = { 3, 6, -30, 760 },
			["Хаулдженкинс|flamegor"] = { 6, 3, 58, 930 },
			["Alesant|shekzeer"] = { 4, 4, 0, 1169 },
			["Tastemydmg|shekzeer"] = { 5, 3, 20, 1075 },
			["Tyralíon|shekzeer"] = { 5, 3, 20, 1074 },
			["Voodomann|mirage-raceway"] = { 5, 3, 18, 1353 },
			["Вялыйхантер|flamegor"] = { 5, 3, 3, 1346 },
			["Injurieux|shekzeer"] = { 4, 3, 8, 1168 },
			["Snairip|shekzeer"] = { 3, 4, 36, 1090 },
			["ßenimãru|shekzeer"] = { 5, 2, 26, 1105 },
			["Bozzclqwnx|shekzeer"] = { 2, 4, -21, 1164 },
			["Derxibro|shekzeer"] = { 2, 4, -28, 1230 },
			["Zabir|everlook"] = { 3, 3, -15, 1355 },
			["Ginftw|shekzeer"] = { 1, 4, 2, 901 },
			["Abdiwallahi|shekzeer"] = { 2, 2, 8, 827 },
			["Hopedieslast|shekzeer"] = { 4, 0, 50, 827 },
			["Sheidheda|shekzeer"] = { 4, 0, 49, 827 },
			["Shlouh|shekzeer"] = { 2, 2, -4, 936 },
			["Stopsheep|shekzeer"] = { 2, 2, 5, 937 },
			["Zirkniaq|shekzeer"] = { 0, 4, -5, 1007 },
			["Cavitas|everlook"] = { 3, 0, 19, 1070 },
			["Commitment|shekzeer"] = { 2, 1, 5, 959 },
			["Xuen|everlook"] = { 3, 0, 20, 1078 },
			["Zhili|hoptallus"] = { 3, 0, 27, 1007 },
			["Batix|shekzeer"] = { 1, 1, 6, 879 },
			["Enjoybro|shekzeer"] = { 0, 2, -22, 1047 },
			["Idontflinch|garalon"] = { 1, 1, -4, 1007 },
			["Kalreth|shekzeer"] = { 1, 1, -3, 958 },
			["Keyoo|shekzeer"] = { 1, 1, 5, 1082 },
			["Reginalds|shekzeer"] = { 1, 1, -12, 986 },
			["Tenex|norushen"] = { 0, 2, -24, 1007 },
			["Yezze|shekzeer"] = { 0, 2, -18, 1439 },
			["Bibeed|shekzeer"] = { 1, 0, 21, 889 },
			["Ceendare|auberdine"] = { 0, 1, 0, 1387 },
			["Derxi|shekzeer"] = { 1, 0, 12, 1285 },
			["Froheostern|shekzeer"] = { 1, 0, 3, 922 },
			["Healdbyme|shekzeer"] = { 0, 1, -2, 861 },
			["Sixbullet|hoptallus"] = { 0, 1, -3, 889 },
		},
		[2] = {
			["Голмаш|flamegor"] = { 0, 4, -7, 1367 },
			["Frannkytv|shekzeer"] = { 3, 0, 287, 1367 },
			["Рыкай|flamegor"] = { 0, 3, -12, 1367 },
			["Ineo|shekzeer"] = { 0, 1, 0, 1381 },
			["Xasos|mirage-raceway"] = { 0, 1, 0, 1406 },
		},
	},
}

