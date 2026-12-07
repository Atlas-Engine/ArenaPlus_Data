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
	built = 1796644825,
	builtText = "2026-12-07 07:00 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Biggestegoeu|shekzeer"] = { 4, 1, 5, 716 },
			["Királyfickó|shekzeer"] = { 4, 1, 4, 716 },
			["Lilrooster|shekzeer"] = { 1, 4, -10, 694 },
			["Zok|shekzeer"] = { 1, 4, -23, 700 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Madaurmada|shekzeer"] = { 19, 21, -30, 767 },
			["Лордметал|flamegor"] = { 17, 23, 153, 853 },
			["Лилрой|flamegor"] = { 14, 21, -59, 865 },
			["Qwanya|shekzeer"] = { 17, 16, 0, 883 },
			["Yhwatch|shekzeer"] = { 24, 4, 74, 869 },
			["Прокнула|flamegor"] = { 12, 15, 21, 767 },
			["Шаманнутая|flamegor"] = { 12, 15, 53, 911 },
			["Ivonsa|garalon"] = { 11, 15, -33, 823 },
			["Biggestegoeu|shekzeer"] = { 21, 4, 48, 716 },
			["Savexx|shekzeer"] = { 12, 13, 16, 767 },
			["Brazqrx|shekzeer"] = { 13, 10, 30, 851 },
			["Frannkytv|shekzeer"] = { 8, 15, -28, 767 },
			["Dkv|garalon"] = { 7, 10, -28, 880 },
			["ßonnießlue|shekzeer"] = { 14, 2, 27, 857 },
			["Cõmbustz|shekzeer"] = { 6, 9, -9, 834 },
			["Rainbowrïder|shekzeer"] = { 6, 9, -15, 834 },
			["Karnex|shekzeer"] = { 8, 6, 6, 947 },
			["Lilrooster|shekzeer"] = { 5, 9, -21, 694 },
			["Choroba|mirage-raceway"] = { 10, 3, 82, 989 },
			["Királyfickó|shekzeer"] = { 11, 2, 6, 716 },
			["Ayvara|shekzeer"] = { 5, 7, 10, 874 },
			["Mythrugun|shekzeer"] = { 5, 7, 10, 853 },
			["Conservé|shekzeer"] = { 6, 5, -21, 1244 },
			["Cuckmycoocon|shekzeer"] = { 8, 3, 59, 894 },
			["Huanita|shekzeer"] = { 3, 8, -23, 831 },
			["Marlk|shekzeer"] = { 4, 7, -38, 791 },
			["Tackiella|shekzeer"] = { 3, 8, -23, 831 },
			["Triplepizza|shekzeer"] = { 8, 3, 47, 897 },
			["Ineozalto|mirage-raceway"] = { 5, 5, 96, 844 },
			["Doublecheese|shekzeer"] = { 7, 2, 69, 1385 },
			["Yezze|garalon"] = { 6, 3, 28, 876 },
			["Zok|shekzeer"] = { 3, 6, -30, 700 },
			["Хаулдженкинс|flamegor"] = { 6, 3, 58, 870 },
			["Alesant|shekzeer"] = { 4, 4, 0, 1109 },
			["Tastemydmg|shekzeer"] = { 5, 3, 20, 1015 },
			["Tyralíon|shekzeer"] = { 5, 3, 20, 1014 },
			["Voodomann|mirage-raceway"] = { 5, 3, 18, 1293 },
			["Вялыйхантер|flamegor"] = { 5, 3, 3, 1286 },
			["Injurieux|shekzeer"] = { 4, 3, 8, 1108 },
			["Snairip|shekzeer"] = { 3, 4, 36, 1030 },
			["ßenimãru|shekzeer"] = { 5, 2, 26, 1045 },
			["Bozzclqwnx|shekzeer"] = { 2, 4, -21, 1104 },
			["Derxibro|shekzeer"] = { 2, 4, -28, 1170 },
			["Zabir|everlook"] = { 3, 3, -15, 1295 },
			["Ginftw|shekzeer"] = { 1, 4, 2, 841 },
			["Abdiwallahi|shekzeer"] = { 2, 2, 8, 767 },
			["Hopedieslast|shekzeer"] = { 4, 0, 50, 767 },
			["Sheidheda|shekzeer"] = { 4, 0, 49, 767 },
			["Shlouh|shekzeer"] = { 2, 2, -4, 876 },
			["Stopsheep|shekzeer"] = { 2, 2, 5, 877 },
			["Zirkniaq|shekzeer"] = { 0, 4, -5, 947 },
			["Cavitas|everlook"] = { 3, 0, 19, 1010 },
			["Commitment|shekzeer"] = { 2, 1, 5, 899 },
			["Xuen|everlook"] = { 3, 0, 20, 1018 },
			["Zhili|hoptallus"] = { 3, 0, 27, 947 },
			["Batix|shekzeer"] = { 1, 1, 6, 819 },
			["Enjoybro|shekzeer"] = { 0, 2, -22, 987 },
			["Idontflinch|garalon"] = { 1, 1, -4, 947 },
			["Kalreth|shekzeer"] = { 1, 1, -3, 898 },
			["Keyoo|shekzeer"] = { 1, 1, 5, 1022 },
			["Reginalds|shekzeer"] = { 1, 1, -12, 926 },
			["Tenex|norushen"] = { 0, 2, -24, 947 },
			["Yezze|shekzeer"] = { 0, 2, -18, 1379 },
			["Bibeed|shekzeer"] = { 1, 0, 21, 829 },
			["Ceendare|auberdine"] = { 0, 1, 0, 1327 },
			["Derxi|shekzeer"] = { 1, 0, 12, 1225 },
			["Froheostern|shekzeer"] = { 1, 0, 3, 862 },
			["Healdbyme|shekzeer"] = { 0, 1, -2, 801 },
			["Sixbullet|hoptallus"] = { 0, 1, -3, 829 },
		},
		[2] = {
			["Голмаш|flamegor"] = { 0, 4, -7, 1307 },
			["Atamal|shekzeer"] = { 2, 1, -4, 1439 },
			["Frannkytv|shekzeer"] = { 3, 0, 287, 1307 },
			["Рыкай|flamegor"] = { 0, 3, -12, 1307 },
			["Цианидвектор|flamegor"] = { 3, 0, 39, 1388 },
			["Ineo|shekzeer"] = { 0, 1, 0, 1321 },
			["Xasos|mirage-raceway"] = { 0, 1, 0, 1347 },
		},
	},
}

