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
	built = 1796641224,
	builtText = "2026-12-07 06:00 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Savexx|shekzeer"] = { 7, 9, 1, 707 },
			["Lilrooster|shekzeer"] = { 5, 9, -21, 634 },
			["Biggestegoeu|shekzeer"] = { 11, 2, 9, 656 },
			["Királyfickó|shekzeer"] = { 11, 2, 6, 656 },
			["Frannkytv|shekzeer"] = { 3, 9, -34, 707 },
			["Zok|shekzeer"] = { 3, 6, -30, 640 },
			["Hopedieslast|shekzeer"] = { 4, 0, 50, 707 },
			["Sheidheda|shekzeer"] = { 4, 0, 49, 707 },
			["Прокнула|flamegor"] = { 1, 3, -10, 707 },
			["Abdiwallahi|shekzeer"] = { 2, 0, 27, 707 },
			["Madaurmada|shekzeer"] = { 1, 0, 8, 707 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Madaurmada|shekzeer"] = { 19, 21, -30, 707 },
			["Лордметал|flamegor"] = { 17, 23, 153, 793 },
			["Лилрой|flamegor"] = { 14, 21, -59, 805 },
			["Qwanya|shekzeer"] = { 17, 16, 0, 823 },
			["Yhwatch|shekzeer"] = { 24, 4, 74, 809 },
			["Прокнула|flamegor"] = { 12, 15, 21, 707 },
			["Шаманнутая|flamegor"] = { 12, 15, 53, 851 },
			["Ivonsa|garalon"] = { 11, 15, -33, 763 },
			["Biggestegoeu|shekzeer"] = { 21, 4, 48, 656 },
			["Savexx|shekzeer"] = { 12, 13, 16, 707 },
			["Brazqrx|shekzeer"] = { 13, 10, 30, 791 },
			["Frannkytv|shekzeer"] = { 8, 15, -28, 707 },
			["Dkv|garalon"] = { 7, 10, -28, 820 },
			["ßonnießlue|shekzeer"] = { 14, 2, 27, 797 },
			["Cõmbustz|shekzeer"] = { 6, 9, -9, 774 },
			["Rainbowrïder|shekzeer"] = { 6, 9, -15, 774 },
			["Karnex|shekzeer"] = { 8, 6, 6, 887 },
			["Lilrooster|shekzeer"] = { 5, 9, -21, 634 },
			["Choroba|mirage-raceway"] = { 10, 3, 82, 929 },
			["Királyfickó|shekzeer"] = { 11, 2, 6, 656 },
			["Ayvara|shekzeer"] = { 5, 7, 10, 814 },
			["Mythrugun|shekzeer"] = { 5, 7, 10, 793 },
			["Conservé|shekzeer"] = { 6, 5, -21, 1184 },
			["Cuckmycoocon|shekzeer"] = { 8, 3, 59, 834 },
			["Huanita|shekzeer"] = { 3, 8, -23, 771 },
			["Marlk|shekzeer"] = { 4, 7, -38, 731 },
			["Tackiella|shekzeer"] = { 3, 8, -23, 771 },
			["Triplepizza|shekzeer"] = { 8, 3, 47, 837 },
			["Ineozalto|mirage-raceway"] = { 5, 5, 96, 784 },
			["Doublecheese|shekzeer"] = { 7, 2, 69, 1325 },
			["Yezze|garalon"] = { 6, 3, 28, 816 },
			["Zok|shekzeer"] = { 3, 6, -30, 640 },
			["Хаулдженкинс|flamegor"] = { 6, 3, 58, 810 },
			["Alesant|shekzeer"] = { 4, 4, 0, 1049 },
			["Tastemydmg|shekzeer"] = { 5, 3, 20, 955 },
			["Tyralíon|shekzeer"] = { 5, 3, 20, 954 },
			["Voodomann|mirage-raceway"] = { 5, 3, 18, 1233 },
			["Вялыйхантер|flamegor"] = { 5, 3, 3, 1226 },
			["Injurieux|shekzeer"] = { 4, 3, 8, 1048 },
			["Snairip|shekzeer"] = { 3, 4, 36, 970 },
			["ßenimãru|shekzeer"] = { 5, 2, 26, 985 },
			["Bozzclqwnx|shekzeer"] = { 2, 4, -21, 1044 },
			["Derxibro|shekzeer"] = { 2, 4, -28, 1110 },
			["Zabir|everlook"] = { 3, 3, -15, 1235 },
			["Ginftw|shekzeer"] = { 1, 4, 2, 781 },
			["Abdiwallahi|shekzeer"] = { 2, 2, 8, 707 },
			["Hopedieslast|shekzeer"] = { 4, 0, 50, 707 },
			["Sheidheda|shekzeer"] = { 4, 0, 49, 707 },
			["Shlouh|shekzeer"] = { 2, 2, -4, 816 },
			["Stopsheep|shekzeer"] = { 2, 2, 5, 817 },
			["Zirkniaq|shekzeer"] = { 0, 4, -5, 887 },
			["Cavitas|everlook"] = { 3, 0, 19, 950 },
			["Commitment|shekzeer"] = { 2, 1, 5, 839 },
			["Xuen|everlook"] = { 3, 0, 20, 958 },
			["Zhili|hoptallus"] = { 3, 0, 27, 887 },
			["Batix|shekzeer"] = { 1, 1, 6, 759 },
			["Enjoybro|shekzeer"] = { 0, 2, -22, 927 },
			["Idontflinch|garalon"] = { 1, 1, -4, 887 },
			["Kalreth|shekzeer"] = { 1, 1, -3, 838 },
			["Keyoo|shekzeer"] = { 1, 1, 5, 962 },
			["Reginalds|shekzeer"] = { 1, 1, -12, 866 },
			["Tenex|norushen"] = { 0, 2, -24, 887 },
			["Yezze|shekzeer"] = { 0, 2, -18, 1319 },
			["Bibeed|shekzeer"] = { 1, 0, 21, 769 },
			["Ceendare|auberdine"] = { 0, 1, 0, 1267 },
			["Derxi|shekzeer"] = { 1, 0, 12, 1165 },
			["Froheostern|shekzeer"] = { 1, 0, 3, 802 },
			["Healdbyme|shekzeer"] = { 0, 1, -2, 741 },
			["Sixbullet|hoptallus"] = { 0, 1, -3, 769 },
		},
		[2] = {
			["Atamal|shekzeer"] = { 18, 1, 54, 1379 },
			["Deathlullaby|gehennas"] = { 0, 19, 0, 1403 },
			["Голмаш|flamegor"] = { 0, 19, -19, 1247 },
			["Рыкай|flamegor"] = { 0, 19, -76, 1247 },
			["Gnomidge|hoptallus"] = { 17, 0, 63, 1422 },
			["Exhale|hoptallus"] = { 5, 1, 5, 1412 },
			["Frannkytv|shekzeer"] = { 3, 0, 287, 1247 },
			["Цианидвектор|flamegor"] = { 3, 0, 39, 1328 },
			["Ineo|shekzeer"] = { 0, 1, 0, 1261 },
			["Inhale|hoptallus"] = { 1, 0, 96, 1403 },
			["Longshen|everlook"] = { 1, 0, 95, 1403 },
			["Melatonin|everlook"] = { 0, 1, -10, 1412 },
			["Xasos|mirage-raceway"] = { 0, 1, 0, 1286 },
		},
	},
}

