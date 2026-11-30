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
	built = 1796040032,
	builtText = "2026-11-30 07:00 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Roels|shekzeer"] = { 6, 3, 29, 673 },
			["Grumpyolbaby|shekzeer"] = { 2, 4, -21, 588 },
			["Savexx|shekzeer"] = { 3, 3, 15, 673 },
			["Hopedieslast|shekzeer"] = { 1, 3, -11, 588 },
			["Biggestegoeu|shekzeer"] = { 1, 2, -18, 659 },
			["Ryuuman|shekzeer"] = { 2, 1, 36, 588 },
			["Tpriestlx|shekzeer"] = { 3, 0, 28, 707 },
			["Yhwatch|shekzeer"] = { 1, 2, -18, 709 },
			["Satåna|shekzeer"] = { 1, 0, 5, 691 },
			["Vêrcêttîx|shekzeer"] = { 1, 0, 6, 693 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Savexx|shekzeer"] = { 24, 22, -53, 673 },
			["Frannkytv|shekzeer"] = { 20, 19, 358, 749 },
			["Лилрой|flamegor"] = { 13, 14, 72, 956 },
			["Brazqrx|shekzeer"] = { 17, 7, 81, 833 },
			["Doublecheese|shekzeer"] = { 15, 7, 57, 831 },
			["Huanita|shekzeer"] = { 13, 9, 54, 816 },
			["Tackiella|shekzeer"] = { 13, 9, 56, 816 },
			["Grumpyolbaby|shekzeer"] = { 7, 13, -38, 588 },
			["Hopedieslast|shekzeer"] = { 10, 10, 39, 588 },
			["Ivonsa|garalon"] = { 14, 6, 28, 978 },
			["Roels|shekzeer"] = { 10, 10, -2, 673 },
			["Holyknightlx|shekzeer"] = { 7, 10, -39, 730 },
			["Prayzthebozz|everlook"] = { 8, 8, 121, 850 },
			["Yezze|garalon"] = { 8, 8, -10, 850 },
			["Edgelocked|shekzeer"] = { 6, 9, -2, 768 },
			["Marlk|shekzeer"] = { 5, 10, 18, 757 },
			["Tastemydmg|shekzeer"] = { 6, 9, 19, 1020 },
			["Tube|shekzeer"] = { 6, 9, -2, 768 },
			["Tyralíon|shekzeer"] = { 6, 9, 19, 1020 },
			["Jakamaestro|shekzeer"] = { 12, 2, 56, 755 },
			["ßonnießlue|shekzeer"] = { 12, 2, 41, 760 },
			["Ginftw|shekzeer"] = { 8, 5, 107, 768 },
			["Jakam|shekzeer"] = { 9, 4, 35, 985 },
			["Xpa|everlook"] = { 9, 4, 15, 986 },
			["Hitofzaza|shekzeer"] = { 11, 1, 72, 969 },
			["Sírpressheal|auberdine"] = { 6, 6, -22, 1079 },
			["Talbyfirst|shekzeer"] = { 5, 7, 21, 742 },
			["Weaverok|shekzeer"] = { 7, 5, -29, 948 },
			["Kalreth|shekzeer"] = { 7, 4, 49, 721 },
			["Rainbôwrider|shekzeer"] = { 6, 5, 8, 849 },
			["Ryuuman|shekzeer"] = { 7, 4, 126, 588 },
			["Sumtinrother|shekzeer"] = { 6, 5, 9, 849 },
			["Challedge|garalon"] = { 2, 7, -42, 861 },
			["Conservé|shekzeer"] = { 6, 3, 37, 1232 },
			["Elimia|garalon"] = { 2, 7, -42, 861 },
			["Zabir|everlook"] = { 6, 3, 18, 1235 },
			["Ayvara|shekzeer"] = { 3, 5, -22, 859 },
			["Deepshelter|shekzeer"] = { 1, 7, -35, 1128 },
			["Hayvanqt|shekzeer"] = { 5, 3, 3, 1211 },
			["Kakalocko|shekzeer"] = { 6, 2, 58, 1274 },
			["Mythrugun|shekzeer"] = { 3, 5, -22, 822 },
			["Orestis|norushen"] = { 0, 8, -51, 1055 },
			["Ashbringr|shekzeer"] = { 1, 6, -27, 1200 },
			["Khobkhunkrap|shekzeer"] = { 3, 4, -4, 768 },
			["Zok|shekzeer"] = { 3, 4, -17, 908 },
			["Crazyskill|shekzeer"] = { 4, 2, 22, 1139 },
			["Heallnah|shekzeer"] = { 3, 3, 7, 967 },
			["Icantrap|shekzeer"] = { 4, 2, 45, 1141 },
			["Kream|shekzeer"] = { 1, 5, -10, 948 },
			["ßlinkd|shekzeer"] = { 1, 5, -59, 749 },
			["Brazqr|shekzeer"] = { 1, 4, -48, 1000 },
			["Resaladin|shekzeer"] = { 2, 3, -25, 1118 },
			["Susrog|shekzeer"] = { 2, 3, 6, 752 },
			["Zirkniaq|shekzeer"] = { 4, 1, 55, 1128 },
			["Лордметал|flamegor"] = { 0, 5, -15, 1052 },
			["Adesanya|shekzeer"] = { 3, 1, 23, 909 },
			["Derxibro|shekzeer"] = { 4, 0, 29, 1013 },
			["Dkv|garalon"] = { 0, 4, -22, 811 },
			["Idontflinch|garalon"] = { 4, 0, 31, 948 },
			["Ineo|shekzeer"] = { 0, 4, -16, 802 },
			["Reginalds|shekzeer"] = { 0, 4, -48, 899 },
			["Remedy|shekzeer"] = { 3, 1, 23, 911 },
			["Seera|shekzeer"] = { 2, 2, -2, 993 },
			["Biggestegoeu|shekzeer"] = { 1, 2, -18, 659 },
			["Makû|auberdine"] = { 1, 2, -12, 872 },
			["Mists|shekzeer"] = { 3, 0, 3, 830 },
			["Pizzapizza|shekzeer"] = { 1, 2, -23, 934 },
			["Saralyssa|auberdine"] = { 1, 2, -12, 872 },
			["Tpriestlx|shekzeer"] = { 3, 0, 28, 707 },
			["Vrct|shekzeer"] = { 3, 0, 14, 777 },
			["Yhwatch|shekzeer"] = { 1, 2, -18, 709 },
			["Cavitaas|ook-ook"] = { 2, 0, 12, 852 },
			["Knouckouds|auberdine"] = { 0, 2, -21, 768 },
			["Lácana|everlook"] = { 1, 1, -2, 1128 },
			["Nightstream|hoptallus"] = { 2, 0, 29, 1308 },
			["Sixtyzen|everlook"] = { 2, 0, 12, 768 },
			["Susmonk|shekzeer"] = { 0, 2, -25, 768 },
			["Woodsboro|auberdine"] = { 0, 2, -21, 857 },
			["Dufgaal|hoptallus"] = { 0, 1, -4, 943 },
			["Pähkinä|hoptallus"] = { 0, 1, -4, 944 },
			["Parkettaszeg|shekzeer"] = { 0, 1, -15, 751 },
			["Resen|shekzeer"] = { 1, 0, 2, 1140 },
			["Satåna|shekzeer"] = { 1, 0, 5, 691 },
			["Satånaz|shekzeer"] = { 1, 0, 1, 898 },
			["Satåntrapbot|shekzeer"] = { 1, 0, 7, 913 },
			["Vêrcêttîx|shekzeer"] = { 1, 0, 6, 693 },
		},
		[2] = {
			["Lazzinka|norushen"] = { 6, 6, 572, 1128 },
			["Deathlullaby|gehennas"] = { 6, 5, 344, 1226 },
			["Screwella|firemaw"] = { 7, 4, 665, 1128 },
			["Aramorth|mirage-raceway"] = { 7, 0, 28, 1391 },
			["Holylax|garalon"] = { 7, 0, 39, 1366 },
			["Skorpiys|norushen"] = { 7, 0, 37, 1381 },
			["Ceendare|auberdine"] = { 1, 3, 96, 1180 },
			["Cendriier|auberdine"] = { 1, 3, 96, 1286 },
			["Golmash|shekzeer"] = { 3, 1, 5, 1128 },
			["Doublecheese|shekzeer"] = { 1, 0, 20, 1308 },
			["Therealfq|shekzeer"] = { 1, 0, 0, 1374 },
			["Weaverok|shekzeer"] = { 1, 0, 1, 1382 },
			["Травоядность|flamegor"] = { 0, 1, 0, 1128 },
		},
	},
}

