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
	built = 1796054425,
	builtText = "2026-11-30 11:00 AM",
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
			["Savexx|shekzeer"] = { 24, 22, -53, 913 },
			["Frannkytv|shekzeer"] = { 20, 19, 358, 989 },
			["Лилрой|flamegor"] = { 13, 14, 72, 1196 },
			["Huanita|shekzeer"] = { 13, 9, 54, 1056 },
			["Tackiella|shekzeer"] = { 13, 9, 56, 1056 },
			["Grumpyolbaby|shekzeer"] = { 7, 13, -38, 827 },
			["Hopedieslast|shekzeer"] = { 10, 10, 39, 827 },
			["Ivonsa|garalon"] = { 14, 6, 28, 1218 },
			["Roels|shekzeer"] = { 10, 10, -2, 913 },
			["Brazqrx|shekzeer"] = { 14, 4, 91, 1073 },
			["Holyknightlx|shekzeer"] = { 7, 10, -39, 970 },
			["Doublecheese|shekzeer"] = { 12, 4, 72, 1071 },
			["Prayzthebozz|everlook"] = { 8, 8, 121, 1090 },
			["Yezze|garalon"] = { 8, 8, -10, 1090 },
			["Edgelocked|shekzeer"] = { 6, 9, -2, 1007 },
			["Marlk|shekzeer"] = { 5, 10, 18, 997 },
			["Tastemydmg|shekzeer"] = { 6, 9, 19, 1260 },
			["Tube|shekzeer"] = { 6, 9, -2, 1007 },
			["Tyralíon|shekzeer"] = { 6, 9, 19, 1260 },
			["Jakamaestro|shekzeer"] = { 12, 2, 56, 995 },
			["ßonnießlue|shekzeer"] = { 12, 2, 41, 1000 },
			["Ginftw|shekzeer"] = { 8, 5, 107, 1007 },
			["Jakam|shekzeer"] = { 9, 4, 35, 1225 },
			["Xpa|everlook"] = { 9, 4, 15, 1226 },
			["Sírpressheal|auberdine"] = { 6, 6, -22, 1319 },
			["Talbyfirst|shekzeer"] = { 5, 7, 21, 982 },
			["Weaverok|shekzeer"] = { 7, 5, -29, 1187 },
			["Kalreth|shekzeer"] = { 7, 4, 49, 961 },
			["Rainbôwrider|shekzeer"] = { 6, 5, 8, 1089 },
			["Ryuuman|shekzeer"] = { 7, 4, 126, 827 },
			["Sumtinrother|shekzeer"] = { 6, 5, 9, 1089 },
			["Hitofzaza|shekzeer"] = { 9, 1, 66, 1209 },
			["Challedge|garalon"] = { 2, 7, -42, 1101 },
			["Elimia|garalon"] = { 2, 7, -42, 1101 },
			["Ayvara|shekzeer"] = { 3, 5, -22, 1099 },
			["Mythrugun|shekzeer"] = { 3, 5, -22, 1062 },
			["Orestis|norushen"] = { 0, 8, -51, 1295 },
			["Khobkhunkrap|shekzeer"] = { 3, 4, -4, 1007 },
			["Zok|shekzeer"] = { 3, 4, -17, 1148 },
			["Crazyskill|shekzeer"] = { 4, 2, 22, 1379 },
			["Heallnah|shekzeer"] = { 3, 3, 7, 1207 },
			["Icantrap|shekzeer"] = { 4, 2, 45, 1381 },
			["Kream|shekzeer"] = { 1, 5, -10, 1187 },
			["ßlinkd|shekzeer"] = { 1, 5, -59, 988 },
			["Brazqr|shekzeer"] = { 1, 4, -48, 1239 },
			["Resaladin|shekzeer"] = { 2, 3, -25, 1358 },
			["Susrog|shekzeer"] = { 2, 3, 6, 992 },
			["Лордметал|flamegor"] = { 0, 5, -15, 1292 },
			["Adesanya|shekzeer"] = { 3, 1, 23, 1149 },
			["Derxibro|shekzeer"] = { 4, 0, 29, 1253 },
			["Dkv|garalon"] = { 0, 4, -22, 1051 },
			["Idontflinch|garalon"] = { 4, 0, 31, 1187 },
			["Ineo|shekzeer"] = { 0, 4, -16, 1042 },
			["Reginalds|shekzeer"] = { 0, 4, -48, 1139 },
			["Remedy|shekzeer"] = { 3, 1, 23, 1151 },
			["Seera|shekzeer"] = { 2, 2, -2, 1233 },
			["Biggestegoeu|shekzeer"] = { 1, 2, -18, 899 },
			["Makû|auberdine"] = { 1, 2, -12, 1112 },
			["Mists|shekzeer"] = { 3, 0, 3, 1070 },
			["Pizzapizza|shekzeer"] = { 1, 2, -23, 1174 },
			["Saralyssa|auberdine"] = { 1, 2, -12, 1112 },
			["Tpriestlx|shekzeer"] = { 3, 0, 28, 947 },
			["Vrct|shekzeer"] = { 3, 0, 14, 1017 },
			["Yhwatch|shekzeer"] = { 1, 2, -18, 949 },
			["Ashbringr|shekzeer"] = { 0, 2, -10, 1440 },
			["Cavitaas|ook-ook"] = { 2, 0, 12, 1092 },
			["Deepshelter|shekzeer"] = { 0, 2, -11, 1367 },
			["Knouckouds|auberdine"] = { 0, 2, -21, 1007 },
			["Lácana|everlook"] = { 1, 1, -2, 1367 },
			["Sixtyzen|everlook"] = { 2, 0, 12, 1007 },
			["Susmonk|shekzeer"] = { 0, 2, -25, 1007 },
			["Woodsboro|auberdine"] = { 0, 2, -21, 1097 },
			["Dufgaal|hoptallus"] = { 0, 1, -4, 1183 },
			["Pähkinä|hoptallus"] = { 0, 1, -4, 1184 },
			["Parkettaszeg|shekzeer"] = { 0, 1, -15, 990 },
			["Resen|shekzeer"] = { 1, 0, 2, 1380 },
			["Satåna|shekzeer"] = { 1, 0, 5, 931 },
			["Satånaz|shekzeer"] = { 1, 0, 1, 1137 },
			["Satåntrapbot|shekzeer"] = { 1, 0, 7, 1153 },
			["Vêrcêttîx|shekzeer"] = { 1, 0, 6, 933 },
			["Zirkniaq|shekzeer"] = { 1, 0, 14, 1367 },
		},
		[2] = {
			["Lazzinka|norushen"] = { 6, 6, 572, 1367 },
			["Screwella|firemaw"] = { 6, 4, 569, 1367 },
			["Ceendare|auberdine"] = { 1, 3, 96, 1420 },
			["Golmash|shekzeer"] = { 3, 1, 5, 1367 },
			["Травоядность|flamegor"] = { 0, 1, 0, 1367 },
		},
	},
}

