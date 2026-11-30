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
	built = 1796043629,
	builtText = "2026-11-30 08:00 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Grumpyolbaby|shekzeer"] = { 2, 4, -21, 647 },
			["Hopedieslast|shekzeer"] = { 1, 3, -11, 647 },
			["Biggestegoeu|shekzeer"] = { 1, 2, -18, 719 },
			["Ryuuman|shekzeer"] = { 2, 1, 36, 647 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Savexx|shekzeer"] = { 24, 22, -53, 733 },
			["Frannkytv|shekzeer"] = { 20, 19, 358, 809 },
			["Лилрой|flamegor"] = { 13, 14, 72, 1016 },
			["Brazqrx|shekzeer"] = { 17, 7, 81, 893 },
			["Doublecheese|shekzeer"] = { 15, 7, 57, 891 },
			["Huanita|shekzeer"] = { 13, 9, 54, 876 },
			["Tackiella|shekzeer"] = { 13, 9, 56, 876 },
			["Grumpyolbaby|shekzeer"] = { 7, 13, -38, 647 },
			["Hopedieslast|shekzeer"] = { 10, 10, 39, 647 },
			["Ivonsa|garalon"] = { 14, 6, 28, 1038 },
			["Roels|shekzeer"] = { 10, 10, -2, 733 },
			["Holyknightlx|shekzeer"] = { 7, 10, -39, 790 },
			["Prayzthebozz|everlook"] = { 8, 8, 121, 910 },
			["Yezze|garalon"] = { 8, 8, -10, 910 },
			["Edgelocked|shekzeer"] = { 6, 9, -2, 827 },
			["Marlk|shekzeer"] = { 5, 10, 18, 817 },
			["Tastemydmg|shekzeer"] = { 6, 9, 19, 1080 },
			["Tube|shekzeer"] = { 6, 9, -2, 827 },
			["Tyralíon|shekzeer"] = { 6, 9, 19, 1080 },
			["Jakamaestro|shekzeer"] = { 12, 2, 56, 815 },
			["ßonnießlue|shekzeer"] = { 12, 2, 41, 820 },
			["Ginftw|shekzeer"] = { 8, 5, 107, 827 },
			["Jakam|shekzeer"] = { 9, 4, 35, 1045 },
			["Xpa|everlook"] = { 9, 4, 15, 1046 },
			["Hitofzaza|shekzeer"] = { 11, 1, 72, 1029 },
			["Sírpressheal|auberdine"] = { 6, 6, -22, 1139 },
			["Talbyfirst|shekzeer"] = { 5, 7, 21, 802 },
			["Weaverok|shekzeer"] = { 7, 5, -29, 1007 },
			["Kalreth|shekzeer"] = { 7, 4, 49, 781 },
			["Rainbôwrider|shekzeer"] = { 6, 5, 8, 909 },
			["Ryuuman|shekzeer"] = { 7, 4, 126, 647 },
			["Sumtinrother|shekzeer"] = { 6, 5, 9, 909 },
			["Challedge|garalon"] = { 2, 7, -42, 921 },
			["Conservé|shekzeer"] = { 6, 3, 37, 1291 },
			["Elimia|garalon"] = { 2, 7, -42, 921 },
			["Zabir|everlook"] = { 6, 3, 18, 1295 },
			["Ayvara|shekzeer"] = { 3, 5, -22, 919 },
			["Deepshelter|shekzeer"] = { 1, 7, -35, 1187 },
			["Hayvanqt|shekzeer"] = { 5, 3, 3, 1270 },
			["Mythrugun|shekzeer"] = { 3, 5, -22, 882 },
			["Orestis|norushen"] = { 0, 8, -51, 1115 },
			["Ashbringr|shekzeer"] = { 1, 6, -27, 1260 },
			["Khobkhunkrap|shekzeer"] = { 3, 4, -4, 827 },
			["Zok|shekzeer"] = { 3, 4, -17, 968 },
			["Crazyskill|shekzeer"] = { 4, 2, 22, 1199 },
			["Heallnah|shekzeer"] = { 3, 3, 7, 1027 },
			["Icantrap|shekzeer"] = { 4, 2, 45, 1201 },
			["Kakalocko|shekzeer"] = { 4, 2, 29, 1333 },
			["Kream|shekzeer"] = { 1, 5, -10, 1007 },
			["ßlinkd|shekzeer"] = { 1, 5, -59, 809 },
			["Brazqr|shekzeer"] = { 1, 4, -48, 1059 },
			["Resaladin|shekzeer"] = { 2, 3, -25, 1178 },
			["Susrog|shekzeer"] = { 2, 3, 6, 812 },
			["Zirkniaq|shekzeer"] = { 4, 1, 55, 1187 },
			["Лордметал|flamegor"] = { 0, 5, -15, 1112 },
			["Adesanya|shekzeer"] = { 3, 1, 23, 969 },
			["Derxibro|shekzeer"] = { 4, 0, 29, 1073 },
			["Dkv|garalon"] = { 0, 4, -22, 871 },
			["Idontflinch|garalon"] = { 4, 0, 31, 1007 },
			["Ineo|shekzeer"] = { 0, 4, -16, 862 },
			["Reginalds|shekzeer"] = { 0, 4, -48, 959 },
			["Remedy|shekzeer"] = { 3, 1, 23, 971 },
			["Seera|shekzeer"] = { 2, 2, -2, 1053 },
			["Biggestegoeu|shekzeer"] = { 1, 2, -18, 719 },
			["Makû|auberdine"] = { 1, 2, -12, 932 },
			["Mists|shekzeer"] = { 3, 0, 3, 890 },
			["Pizzapizza|shekzeer"] = { 1, 2, -23, 994 },
			["Saralyssa|auberdine"] = { 1, 2, -12, 932 },
			["Tpriestlx|shekzeer"] = { 3, 0, 28, 767 },
			["Vrct|shekzeer"] = { 3, 0, 14, 837 },
			["Yhwatch|shekzeer"] = { 1, 2, -18, 769 },
			["Cavitaas|ook-ook"] = { 2, 0, 12, 912 },
			["Knouckouds|auberdine"] = { 0, 2, -21, 827 },
			["Lácana|everlook"] = { 1, 1, -2, 1187 },
			["Nightstream|hoptallus"] = { 2, 0, 29, 1367 },
			["Sixtyzen|everlook"] = { 2, 0, 12, 827 },
			["Susmonk|shekzeer"] = { 0, 2, -25, 827 },
			["Woodsboro|auberdine"] = { 0, 2, -21, 917 },
			["Dufgaal|hoptallus"] = { 0, 1, -4, 1003 },
			["Pähkinä|hoptallus"] = { 0, 1, -4, 1004 },
			["Parkettaszeg|shekzeer"] = { 0, 1, -15, 810 },
			["Resen|shekzeer"] = { 1, 0, 2, 1200 },
			["Satåna|shekzeer"] = { 1, 0, 5, 751 },
			["Satånaz|shekzeer"] = { 1, 0, 1, 958 },
			["Satåntrapbot|shekzeer"] = { 1, 0, 7, 973 },
			["Vêrcêttîx|shekzeer"] = { 1, 0, 6, 753 },
		},
		[2] = {
			["Lazzinka|norushen"] = { 6, 6, 572, 1187 },
			["Deathlullaby|gehennas"] = { 6, 5, 344, 1286 },
			["Screwella|firemaw"] = { 7, 4, 665, 1187 },
			["Holylax|garalon"] = { 7, 0, 39, 1426 },
			["Ceendare|auberdine"] = { 1, 3, 96, 1240 },
			["Cendriier|auberdine"] = { 1, 3, 96, 1346 },
			["Golmash|shekzeer"] = { 3, 1, 5, 1187 },
			["Doublecheese|shekzeer"] = { 1, 0, 20, 1367 },
			["Therealfq|shekzeer"] = { 1, 0, 0, 1434 },
			["Травоядность|flamegor"] = { 0, 1, 0, 1187 },
		},
	},
}

