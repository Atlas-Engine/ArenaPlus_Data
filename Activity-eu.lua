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
	built = 1796652037,
	builtText = "2026-12-07 09:00 AM",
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
			["Madaurmada|shekzeer"] = { 19, 21, -30, 888 },
			["Лордметал|flamegor"] = { 17, 23, 153, 973 },
			["Лилрой|flamegor"] = { 14, 21, -59, 985 },
			["Qwanya|shekzeer"] = { 17, 16, 0, 1003 },
			["Yhwatch|shekzeer"] = { 24, 4, 74, 989 },
			["Прокнула|flamegor"] = { 12, 15, 21, 888 },
			["Шаманнутая|flamegor"] = { 12, 15, 53, 1031 },
			["Biggestegoeu|shekzeer"] = { 21, 4, 48, 836 },
			["Savexx|shekzeer"] = { 12, 13, 16, 888 },
			["Brazqrx|shekzeer"] = { 13, 10, 30, 971 },
			["Frannkytv|shekzeer"] = { 8, 15, -28, 888 },
			["Ivonsa|garalon"] = { 9, 10, -15, 943 },
			["Dkv|garalon"] = { 7, 10, -28, 1000 },
			["ßonnießlue|shekzeer"] = { 14, 2, 27, 977 },
			["Cõmbustz|shekzeer"] = { 6, 9, -9, 954 },
			["Rainbowrïder|shekzeer"] = { 6, 9, -15, 954 },
			["Karnex|shekzeer"] = { 8, 6, 6, 1068 },
			["Lilrooster|shekzeer"] = { 5, 9, -21, 814 },
			["Choroba|mirage-raceway"] = { 10, 3, 82, 1109 },
			["Királyfickó|shekzeer"] = { 11, 2, 6, 836 },
			["Ayvara|shekzeer"] = { 5, 7, 10, 994 },
			["Mythrugun|shekzeer"] = { 5, 7, 10, 974 },
			["Conservé|shekzeer"] = { 6, 5, -21, 1364 },
			["Cuckmycoocon|shekzeer"] = { 8, 3, 59, 1015 },
			["Huanita|shekzeer"] = { 3, 8, -23, 951 },
			["Marlk|shekzeer"] = { 4, 7, -38, 911 },
			["Tackiella|shekzeer"] = { 3, 8, -23, 951 },
			["Triplepizza|shekzeer"] = { 8, 3, 47, 1017 },
			["Ineozalto|mirage-raceway"] = { 5, 5, 96, 964 },
			["Yezze|garalon"] = { 6, 3, 28, 997 },
			["Zok|shekzeer"] = { 3, 6, -30, 821 },
			["Хаулдженкинс|flamegor"] = { 6, 3, 58, 990 },
			["Alesant|shekzeer"] = { 4, 4, 0, 1229 },
			["Tastemydmg|shekzeer"] = { 5, 3, 20, 1135 },
			["Tyralíon|shekzeer"] = { 5, 3, 20, 1134 },
			["Voodomann|mirage-raceway"] = { 5, 3, 18, 1413 },
			["Вялыйхантер|flamegor"] = { 5, 3, 3, 1407 },
			["Injurieux|shekzeer"] = { 4, 3, 8, 1228 },
			["Snairip|shekzeer"] = { 3, 4, 36, 1150 },
			["ßenimãru|shekzeer"] = { 5, 2, 26, 1166 },
			["Bozzclqwnx|shekzeer"] = { 2, 4, -21, 1224 },
			["Derxibro|shekzeer"] = { 2, 4, -28, 1290 },
			["Zabir|everlook"] = { 3, 3, -15, 1415 },
			["Ginftw|shekzeer"] = { 1, 4, 2, 961 },
			["Abdiwallahi|shekzeer"] = { 2, 2, 8, 888 },
			["Hopedieslast|shekzeer"] = { 4, 0, 50, 888 },
			["Sheidheda|shekzeer"] = { 4, 0, 49, 888 },
			["Shlouh|shekzeer"] = { 2, 2, -4, 996 },
			["Stopsheep|shekzeer"] = { 2, 2, 5, 997 },
			["Zirkniaq|shekzeer"] = { 0, 4, -5, 1068 },
			["Cavitas|everlook"] = { 3, 0, 19, 1130 },
			["Commitment|shekzeer"] = { 2, 1, 5, 1019 },
			["Xuen|everlook"] = { 3, 0, 20, 1138 },
			["Zhili|hoptallus"] = { 3, 0, 27, 1068 },
			["Batix|shekzeer"] = { 1, 1, 6, 939 },
			["Enjoybro|shekzeer"] = { 0, 2, -22, 1107 },
			["Idontflinch|garalon"] = { 1, 1, -4, 1068 },
			["Kalreth|shekzeer"] = { 1, 1, -3, 1018 },
			["Keyoo|shekzeer"] = { 1, 1, 5, 1142 },
			["Reginalds|shekzeer"] = { 1, 1, -12, 1046 },
			["Tenex|norushen"] = { 0, 2, -24, 1068 },
			["Bibeed|shekzeer"] = { 1, 0, 21, 949 },
			["Derxi|shekzeer"] = { 1, 0, 12, 1345 },
			["Froheostern|shekzeer"] = { 1, 0, 3, 982 },
			["Healdbyme|shekzeer"] = { 0, 1, -2, 922 },
			["Sixbullet|hoptallus"] = { 0, 1, -3, 949 },
		},
		[2] = {
			["Голмаш|flamegor"] = { 0, 4, -7, 1428 },
			["Frannkytv|shekzeer"] = { 3, 0, 287, 1428 },
			["Рыкай|flamegor"] = { 0, 3, -12, 1428 },
		},
	},
}

