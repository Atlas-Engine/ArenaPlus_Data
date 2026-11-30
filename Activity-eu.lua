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
	built = 1796050831,
	builtText = "2026-11-30 10:00 AM",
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
			["Savexx|shekzeer"] = { 24, 22, -53, 853 },
			["Frannkytv|shekzeer"] = { 20, 19, 358, 929 },
			["Лилрой|flamegor"] = { 13, 14, 72, 1136 },
			["Huanita|shekzeer"] = { 13, 9, 54, 996 },
			["Tackiella|shekzeer"] = { 13, 9, 56, 996 },
			["Grumpyolbaby|shekzeer"] = { 7, 13, -38, 768 },
			["Hopedieslast|shekzeer"] = { 10, 10, 39, 768 },
			["Ivonsa|garalon"] = { 14, 6, 28, 1158 },
			["Roels|shekzeer"] = { 10, 10, -2, 853 },
			["Brazqrx|shekzeer"] = { 14, 4, 91, 1013 },
			["Holyknightlx|shekzeer"] = { 7, 10, -39, 910 },
			["Doublecheese|shekzeer"] = { 12, 4, 72, 1011 },
			["Prayzthebozz|everlook"] = { 8, 8, 121, 1030 },
			["Yezze|garalon"] = { 8, 8, -10, 1030 },
			["Edgelocked|shekzeer"] = { 6, 9, -2, 948 },
			["Marlk|shekzeer"] = { 5, 10, 18, 937 },
			["Tastemydmg|shekzeer"] = { 6, 9, 19, 1200 },
			["Tube|shekzeer"] = { 6, 9, -2, 948 },
			["Tyralíon|shekzeer"] = { 6, 9, 19, 1200 },
			["Jakamaestro|shekzeer"] = { 12, 2, 56, 935 },
			["ßonnießlue|shekzeer"] = { 12, 2, 41, 940 },
			["Ginftw|shekzeer"] = { 8, 5, 107, 948 },
			["Jakam|shekzeer"] = { 9, 4, 35, 1165 },
			["Xpa|everlook"] = { 9, 4, 15, 1166 },
			["Hitofzaza|shekzeer"] = { 11, 1, 72, 1149 },
			["Sírpressheal|auberdine"] = { 6, 6, -22, 1259 },
			["Talbyfirst|shekzeer"] = { 5, 7, 21, 922 },
			["Weaverok|shekzeer"] = { 7, 5, -29, 1128 },
			["Kalreth|shekzeer"] = { 7, 4, 49, 901 },
			["Rainbôwrider|shekzeer"] = { 6, 5, 8, 1029 },
			["Ryuuman|shekzeer"] = { 7, 4, 126, 768 },
			["Sumtinrother|shekzeer"] = { 6, 5, 9, 1029 },
			["Challedge|garalon"] = { 2, 7, -42, 1041 },
			["Elimia|garalon"] = { 2, 7, -42, 1041 },
			["Ayvara|shekzeer"] = { 3, 5, -22, 1039 },
			["Hayvanqt|shekzeer"] = { 5, 3, 3, 1390 },
			["Mythrugun|shekzeer"] = { 3, 5, -22, 1002 },
			["Orestis|norushen"] = { 0, 8, -51, 1235 },
			["Khobkhunkrap|shekzeer"] = { 3, 4, -4, 948 },
			["Zok|shekzeer"] = { 3, 4, -17, 1088 },
			["Conservé|shekzeer"] = { 3, 3, -2, 1412 },
			["Crazyskill|shekzeer"] = { 4, 2, 22, 1319 },
			["Heallnah|shekzeer"] = { 3, 3, 7, 1147 },
			["Icantrap|shekzeer"] = { 4, 2, 45, 1321 },
			["Kream|shekzeer"] = { 1, 5, -10, 1128 },
			["ßlinkd|shekzeer"] = { 1, 5, -59, 929 },
			["Zabir|everlook"] = { 3, 3, -14, 1415 },
			["Brazqr|shekzeer"] = { 1, 4, -48, 1180 },
			["Resaladin|shekzeer"] = { 2, 3, -25, 1298 },
			["Susrog|shekzeer"] = { 2, 3, 6, 932 },
			["Лордметал|flamegor"] = { 0, 5, -15, 1232 },
			["Adesanya|shekzeer"] = { 3, 1, 23, 1089 },
			["Derxibro|shekzeer"] = { 4, 0, 29, 1193 },
			["Dkv|garalon"] = { 0, 4, -22, 991 },
			["Idontflinch|garalon"] = { 4, 0, 31, 1128 },
			["Ineo|shekzeer"] = { 0, 4, -16, 982 },
			["Reginalds|shekzeer"] = { 0, 4, -48, 1079 },
			["Remedy|shekzeer"] = { 3, 1, 23, 1091 },
			["Seera|shekzeer"] = { 2, 2, -2, 1173 },
			["Biggestegoeu|shekzeer"] = { 1, 2, -18, 839 },
			["Makû|auberdine"] = { 1, 2, -12, 1052 },
			["Mists|shekzeer"] = { 3, 0, 3, 1010 },
			["Pizzapizza|shekzeer"] = { 1, 2, -23, 1114 },
			["Saralyssa|auberdine"] = { 1, 2, -12, 1052 },
			["Tpriestlx|shekzeer"] = { 3, 0, 28, 887 },
			["Vrct|shekzeer"] = { 3, 0, 14, 957 },
			["Yhwatch|shekzeer"] = { 1, 2, -18, 889 },
			["Ashbringr|shekzeer"] = { 0, 2, -10, 1380 },
			["Cavitaas|ook-ook"] = { 2, 0, 12, 1032 },
			["Deepshelter|shekzeer"] = { 0, 2, -11, 1308 },
			["Knouckouds|auberdine"] = { 0, 2, -21, 948 },
			["Lácana|everlook"] = { 1, 1, -2, 1308 },
			["Sixtyzen|everlook"] = { 2, 0, 12, 948 },
			["Susmonk|shekzeer"] = { 0, 2, -25, 948 },
			["Woodsboro|auberdine"] = { 0, 2, -21, 1037 },
			["Dufgaal|hoptallus"] = { 0, 1, -4, 1123 },
			["Pähkinä|hoptallus"] = { 0, 1, -4, 1124 },
			["Parkettaszeg|shekzeer"] = { 0, 1, -15, 930 },
			["Resen|shekzeer"] = { 1, 0, 2, 1320 },
			["Satåna|shekzeer"] = { 1, 0, 5, 871 },
			["Satånaz|shekzeer"] = { 1, 0, 1, 1078 },
			["Satåntrapbot|shekzeer"] = { 1, 0, 7, 1093 },
			["Vêrcêttîx|shekzeer"] = { 1, 0, 6, 873 },
			["Zirkniaq|shekzeer"] = { 1, 0, 14, 1308 },
		},
		[2] = {
			["Lazzinka|norushen"] = { 6, 6, 572, 1308 },
			["Deathlullaby|gehennas"] = { 6, 5, 344, 1406 },
			["Screwella|firemaw"] = { 6, 4, 569, 1308 },
			["Ceendare|auberdine"] = { 1, 3, 96, 1360 },
			["Golmash|shekzeer"] = { 3, 1, 5, 1308 },
			["Травоядность|flamegor"] = { 0, 1, 0, 1308 },
		},
	},
}

