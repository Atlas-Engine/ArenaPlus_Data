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
	built = 1796047233,
	builtText = "2026-11-30 09:00 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Grumpyolbaby|shekzeer"] = { 2, 4, -21, 708 },
			["Hopedieslast|shekzeer"] = { 1, 3, -11, 708 },
			["Ryuuman|shekzeer"] = { 2, 1, 36, 708 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Savexx|shekzeer"] = { 24, 22, -53, 793 },
			["Frannkytv|shekzeer"] = { 20, 19, 358, 869 },
			["Лилрой|flamegor"] = { 13, 14, 72, 1076 },
			["Brazqrx|shekzeer"] = { 17, 7, 81, 953 },
			["Doublecheese|shekzeer"] = { 15, 7, 57, 951 },
			["Huanita|shekzeer"] = { 13, 9, 54, 936 },
			["Tackiella|shekzeer"] = { 13, 9, 56, 936 },
			["Grumpyolbaby|shekzeer"] = { 7, 13, -38, 708 },
			["Hopedieslast|shekzeer"] = { 10, 10, 39, 708 },
			["Ivonsa|garalon"] = { 14, 6, 28, 1098 },
			["Roels|shekzeer"] = { 10, 10, -2, 793 },
			["Holyknightlx|shekzeer"] = { 7, 10, -39, 850 },
			["Prayzthebozz|everlook"] = { 8, 8, 121, 970 },
			["Yezze|garalon"] = { 8, 8, -10, 970 },
			["Edgelocked|shekzeer"] = { 6, 9, -2, 888 },
			["Marlk|shekzeer"] = { 5, 10, 18, 877 },
			["Tastemydmg|shekzeer"] = { 6, 9, 19, 1140 },
			["Tube|shekzeer"] = { 6, 9, -2, 888 },
			["Tyralíon|shekzeer"] = { 6, 9, 19, 1140 },
			["Jakamaestro|shekzeer"] = { 12, 2, 56, 875 },
			["ßonnießlue|shekzeer"] = { 12, 2, 41, 880 },
			["Ginftw|shekzeer"] = { 8, 5, 107, 888 },
			["Jakam|shekzeer"] = { 9, 4, 35, 1105 },
			["Xpa|everlook"] = { 9, 4, 15, 1107 },
			["Hitofzaza|shekzeer"] = { 11, 1, 72, 1089 },
			["Sírpressheal|auberdine"] = { 6, 6, -22, 1199 },
			["Talbyfirst|shekzeer"] = { 5, 7, 21, 862 },
			["Weaverok|shekzeer"] = { 7, 5, -29, 1068 },
			["Kalreth|shekzeer"] = { 7, 4, 49, 841 },
			["Rainbôwrider|shekzeer"] = { 6, 5, 8, 969 },
			["Ryuuman|shekzeer"] = { 7, 4, 126, 708 },
			["Sumtinrother|shekzeer"] = { 6, 5, 9, 969 },
			["Challedge|garalon"] = { 2, 7, -42, 981 },
			["Conservé|shekzeer"] = { 6, 3, 37, 1352 },
			["Elimia|garalon"] = { 2, 7, -42, 981 },
			["Zabir|everlook"] = { 6, 3, 18, 1355 },
			["Ayvara|shekzeer"] = { 3, 5, -22, 979 },
			["Deepshelter|shekzeer"] = { 1, 7, -35, 1248 },
			["Hayvanqt|shekzeer"] = { 5, 3, 3, 1331 },
			["Mythrugun|shekzeer"] = { 3, 5, -22, 942 },
			["Orestis|norushen"] = { 0, 8, -51, 1175 },
			["Khobkhunkrap|shekzeer"] = { 3, 4, -4, 888 },
			["Zok|shekzeer"] = { 3, 4, -17, 1028 },
			["Crazyskill|shekzeer"] = { 4, 2, 22, 1259 },
			["Heallnah|shekzeer"] = { 3, 3, 7, 1087 },
			["Icantrap|shekzeer"] = { 4, 2, 45, 1261 },
			["Kakalocko|shekzeer"] = { 4, 2, 29, 1394 },
			["Kream|shekzeer"] = { 1, 5, -10, 1068 },
			["ßlinkd|shekzeer"] = { 1, 5, -59, 869 },
			["Brazqr|shekzeer"] = { 1, 4, -48, 1120 },
			["Resaladin|shekzeer"] = { 2, 3, -25, 1238 },
			["Susrog|shekzeer"] = { 2, 3, 6, 872 },
			["Zirkniaq|shekzeer"] = { 4, 1, 55, 1248 },
			["Лордметал|flamegor"] = { 0, 5, -15, 1172 },
			["Adesanya|shekzeer"] = { 3, 1, 23, 1029 },
			["Derxibro|shekzeer"] = { 4, 0, 29, 1133 },
			["Dkv|garalon"] = { 0, 4, -22, 931 },
			["Idontflinch|garalon"] = { 4, 0, 31, 1068 },
			["Ineo|shekzeer"] = { 0, 4, -16, 922 },
			["Reginalds|shekzeer"] = { 0, 4, -48, 1019 },
			["Remedy|shekzeer"] = { 3, 1, 23, 1031 },
			["Seera|shekzeer"] = { 2, 2, -2, 1113 },
			["Biggestegoeu|shekzeer"] = { 1, 2, -18, 779 },
			["Makû|auberdine"] = { 1, 2, -12, 992 },
			["Mists|shekzeer"] = { 3, 0, 3, 950 },
			["Pizzapizza|shekzeer"] = { 1, 2, -23, 1054 },
			["Saralyssa|auberdine"] = { 1, 2, -12, 992 },
			["Tpriestlx|shekzeer"] = { 3, 0, 28, 827 },
			["Vrct|shekzeer"] = { 3, 0, 14, 897 },
			["Yhwatch|shekzeer"] = { 1, 2, -18, 829 },
			["Ashbringr|shekzeer"] = { 0, 2, -10, 1320 },
			["Cavitaas|ook-ook"] = { 2, 0, 12, 972 },
			["Knouckouds|auberdine"] = { 0, 2, -21, 888 },
			["Lácana|everlook"] = { 1, 1, -2, 1248 },
			["Nightstream|hoptallus"] = { 2, 0, 29, 1428 },
			["Sixtyzen|everlook"] = { 2, 0, 12, 888 },
			["Susmonk|shekzeer"] = { 0, 2, -25, 888 },
			["Woodsboro|auberdine"] = { 0, 2, -21, 977 },
			["Dufgaal|hoptallus"] = { 0, 1, -4, 1063 },
			["Pähkinä|hoptallus"] = { 0, 1, -4, 1064 },
			["Parkettaszeg|shekzeer"] = { 0, 1, -15, 871 },
			["Resen|shekzeer"] = { 1, 0, 2, 1260 },
			["Satåna|shekzeer"] = { 1, 0, 5, 811 },
			["Satånaz|shekzeer"] = { 1, 0, 1, 1018 },
			["Satåntrapbot|shekzeer"] = { 1, 0, 7, 1033 },
			["Vêrcêttîx|shekzeer"] = { 1, 0, 6, 813 },
		},
		[2] = {
			["Lazzinka|norushen"] = { 6, 6, 572, 1248 },
			["Deathlullaby|gehennas"] = { 6, 5, 344, 1346 },
			["Screwella|firemaw"] = { 7, 4, 665, 1248 },
			["Ceendare|auberdine"] = { 1, 3, 96, 1300 },
			["Cendriier|auberdine"] = { 1, 3, 96, 1406 },
			["Golmash|shekzeer"] = { 3, 1, 5, 1248 },
			["Doublecheese|shekzeer"] = { 1, 0, 20, 1428 },
			["Травоядность|flamegor"] = { 0, 1, 0, 1248 },
		},
	},
}

