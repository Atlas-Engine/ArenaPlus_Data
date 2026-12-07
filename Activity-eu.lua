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
	built = 1796637624,
	builtText = "2026-12-07 05:00 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Savexx|shekzeer"] = { 7, 9, 1, 647 },
			["Cõmbustz|shekzeer"] = { 5, 9, -19, 714 },
			["Lilrooster|shekzeer"] = { 5, 9, -21, 574 },
			["Rainbowrïder|shekzeer"] = { 5, 9, -24, 714 },
			["Biggestegoeu|shekzeer"] = { 11, 2, 9, 596 },
			["Királyfickó|shekzeer"] = { 11, 2, 6, 596 },
			["Frannkytv|shekzeer"] = { 3, 9, -34, 647 },
			["Huanita|shekzeer"] = { 3, 8, -23, 711 },
			["Tackiella|shekzeer"] = { 3, 8, -23, 711 },
			["Zok|shekzeer"] = { 3, 6, -30, 580 },
			["Ivonsa|garalon"] = { 3, 3, -10, 703 },
			["Marlk|shekzeer"] = { 2, 3, -3, 671 },
			["Hopedieslast|shekzeer"] = { 4, 0, 50, 647 },
			["Sheidheda|shekzeer"] = { 4, 0, 49, 647 },
			["Прокнула|flamegor"] = { 1, 3, -10, 647 },
			["Abdiwallahi|shekzeer"] = { 2, 0, 27, 647 },
			["Batix|shekzeer"] = { 1, 1, 6, 699 },
			["Bibeed|shekzeer"] = { 1, 0, 21, 709 },
			["Healdbyme|shekzeer"] = { 0, 1, -2, 681 },
			["Madaurmada|shekzeer"] = { 1, 0, 8, 647 },
			["Sixbullet|hoptallus"] = { 0, 1, -3, 709 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Madaurmada|shekzeer"] = { 19, 21, -30, 647 },
			["Лордметал|flamegor"] = { 17, 23, 153, 733 },
			["Лилрой|flamegor"] = { 14, 21, -59, 745 },
			["Qwanya|shekzeer"] = { 17, 16, 0, 763 },
			["Yhwatch|shekzeer"] = { 24, 4, 74, 749 },
			["Прокнула|flamegor"] = { 12, 15, 21, 647 },
			["Шаманнутая|flamegor"] = { 12, 15, 53, 791 },
			["Ivonsa|garalon"] = { 11, 15, -33, 703 },
			["Biggestegoeu|shekzeer"] = { 21, 4, 48, 596 },
			["Savexx|shekzeer"] = { 12, 13, 16, 647 },
			["Brazqrx|shekzeer"] = { 13, 10, 30, 731 },
			["Frannkytv|shekzeer"] = { 8, 15, -28, 647 },
			["Dkv|garalon"] = { 7, 10, -28, 760 },
			["ßonnießlue|shekzeer"] = { 14, 2, 27, 737 },
			["Cõmbustz|shekzeer"] = { 6, 9, -9, 714 },
			["Rainbowrïder|shekzeer"] = { 6, 9, -15, 714 },
			["Karnex|shekzeer"] = { 8, 6, 6, 827 },
			["Lilrooster|shekzeer"] = { 5, 9, -21, 574 },
			["Choroba|mirage-raceway"] = { 10, 3, 82, 869 },
			["Királyfickó|shekzeer"] = { 11, 2, 6, 596 },
			["Ayvara|shekzeer"] = { 5, 7, 10, 754 },
			["Mythrugun|shekzeer"] = { 5, 7, 10, 733 },
			["Conservé|shekzeer"] = { 6, 5, -21, 1124 },
			["Cuckmycoocon|shekzeer"] = { 8, 3, 59, 774 },
			["Huanita|shekzeer"] = { 3, 8, -23, 711 },
			["Marlk|shekzeer"] = { 4, 7, -38, 671 },
			["Tackiella|shekzeer"] = { 3, 8, -23, 711 },
			["Triplepizza|shekzeer"] = { 8, 3, 47, 777 },
			["Ineozalto|mirage-raceway"] = { 5, 5, 96, 724 },
			["Doublecheese|shekzeer"] = { 7, 2, 69, 1265 },
			["Yezze|garalon"] = { 6, 3, 28, 756 },
			["Zok|shekzeer"] = { 3, 6, -30, 580 },
			["Хаулдженкинс|flamegor"] = { 6, 3, 58, 750 },
			["Alesant|shekzeer"] = { 4, 4, 0, 989 },
			["Tastemydmg|shekzeer"] = { 5, 3, 20, 895 },
			["Tyralíon|shekzeer"] = { 5, 3, 20, 894 },
			["Voodomann|mirage-raceway"] = { 5, 3, 18, 1173 },
			["Вялыйхантер|flamegor"] = { 5, 3, 3, 1166 },
			["Injurieux|shekzeer"] = { 4, 3, 8, 988 },
			["Snairip|shekzeer"] = { 3, 4, 36, 910 },
			["ßenimãru|shekzeer"] = { 5, 2, 26, 925 },
			["Bozzclqwnx|shekzeer"] = { 2, 4, -21, 984 },
			["Derxibro|shekzeer"] = { 2, 4, -28, 1050 },
			["Zabir|everlook"] = { 3, 3, -15, 1175 },
			["Ginftw|shekzeer"] = { 1, 4, 2, 721 },
			["Abdiwallahi|shekzeer"] = { 2, 2, 8, 647 },
			["Hopedieslast|shekzeer"] = { 4, 0, 50, 647 },
			["Sheidheda|shekzeer"] = { 4, 0, 49, 647 },
			["Shlouh|shekzeer"] = { 2, 2, -4, 756 },
			["Stopsheep|shekzeer"] = { 2, 2, 5, 757 },
			["Zirkniaq|shekzeer"] = { 0, 4, -5, 827 },
			["Cavitas|everlook"] = { 3, 0, 19, 890 },
			["Commitment|shekzeer"] = { 2, 1, 5, 779 },
			["Xuen|everlook"] = { 3, 0, 20, 898 },
			["Zhili|hoptallus"] = { 3, 0, 27, 827 },
			["Batix|shekzeer"] = { 1, 1, 6, 699 },
			["Enjoybro|shekzeer"] = { 0, 2, -22, 867 },
			["Idontflinch|garalon"] = { 1, 1, -4, 827 },
			["Kalreth|shekzeer"] = { 1, 1, -3, 778 },
			["Keyoo|shekzeer"] = { 1, 1, 5, 902 },
			["Reginalds|shekzeer"] = { 1, 1, -12, 806 },
			["Tenex|norushen"] = { 0, 2, -24, 827 },
			["Yezze|shekzeer"] = { 0, 2, -18, 1259 },
			["Bibeed|shekzeer"] = { 1, 0, 21, 709 },
			["Ceendare|auberdine"] = { 0, 1, 0, 1207 },
			["Derxi|shekzeer"] = { 1, 0, 12, 1105 },
			["Froheostern|shekzeer"] = { 1, 0, 3, 742 },
			["Healdbyme|shekzeer"] = { 0, 1, -2, 681 },
			["Sixbullet|hoptallus"] = { 0, 1, -3, 709 },
		},
		[2] = {
			["Atamal|shekzeer"] = { 18, 1, 54, 1319 },
			["Deathlullaby|gehennas"] = { 0, 19, 0, 1343 },
			["Голмаш|flamegor"] = { 0, 19, -19, 1187 },
			["Рыкай|flamegor"] = { 0, 19, -76, 1187 },
			["Gnomidge|hoptallus"] = { 17, 0, 63, 1362 },
			["Melatonin|everlook"] = { 11, 1, 25, 1352 },
			["Exhale|hoptallus"] = { 5, 2, 5, 1352 },
			["Frannkytv|shekzeer"] = { 3, 0, 287, 1187 },
			["Цианидвектор|flamegor"] = { 3, 0, 39, 1268 },
			["Ineo|shekzeer"] = { 0, 1, 0, 1201 },
			["Inhale|hoptallus"] = { 1, 0, 96, 1343 },
			["Longshen|everlook"] = { 1, 0, 95, 1343 },
			["Xasos|mirage-raceway"] = { 0, 1, 0, 1226 },
		},
	},
}

