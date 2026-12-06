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
	built = 1796565653,
	builtText = "2026-12-06 09:00 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Yezze|shekzeer"] = { 0, 2, -18, 59 },
			["Ceendare|auberdine"] = { 0, 1, 0, 8 },
		},
		[2] = {
			["Xasos|mirage-raceway"] = { 0, 1, 0, 27 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Doublecheese|shekzeer"] = { 7, 2, 69, 66 },
			["Ivonsa|garalon"] = { 2, 5, -18, 86 },
			["Yezze|shekzeer"] = { 0, 2, -18, 59 },
			["Ceendare|auberdine"] = { 0, 1, 0, 8 },
		},
		[2] = {
			["Atamal|shekzeer"] = { 18, 1, 54, 120 },
			["Deathlullaby|gehennas"] = { 0, 19, 0, 144 },
			["Gnomidge|hoptallus"] = { 17, 0, 63, 162 },
			["Рыкай|flamegor"] = { 0, 16, -64, 168 },
			["Голмаш|flamegor"] = { 0, 15, -12, 168 },
			["Exhale|hoptallus"] = { 5, 1, 5, 152 },
			["Цианидвектор|flamegor"] = { 3, 0, 39, 68 },
			["Inhale|hoptallus"] = { 1, 0, 96, 144 },
			["Longshen|everlook"] = { 1, 0, 95, 144 },
			["Melatonin|everlook"] = { 0, 1, -10, 152 },
			["Xasos|mirage-raceway"] = { 0, 1, 0, 27 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Doublecheese|shekzeer"] = { 7, 2, 69, 66 },
			["Ivonsa|garalon"] = { 2, 5, -18, 86 },
			["Yezze|shekzeer"] = { 0, 2, -18, 59 },
			["Ceendare|auberdine"] = { 0, 1, 0, 8 },
		},
		[2] = {
			["Atamal|shekzeer"] = { 18, 1, 54, 120 },
			["Deathlullaby|gehennas"] = { 0, 19, 0, 144 },
			["Gnomidge|hoptallus"] = { 17, 0, 63, 162 },
			["Рыкай|flamegor"] = { 0, 16, -64, 168 },
			["Голмаш|flamegor"] = { 0, 15, -12, 168 },
			["Melatonin|everlook"] = { 11, 1, 25, 152 },
			["Exhale|hoptallus"] = { 5, 2, 5, 152 },
			["Цианидвектор|flamegor"] = { 3, 0, 39, 68 },
			["Inhale|hoptallus"] = { 1, 0, 96, 144 },
			["Longshen|everlook"] = { 1, 0, 95, 144 },
			["Xasos|mirage-raceway"] = { 0, 1, 0, 27 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Doublecheese|shekzeer"] = { 7, 2, 69, 66 },
			["Ivonsa|garalon"] = { 2, 5, -18, 86 },
			["Abdiwallahi|shekzeer"] = { 0, 3, -6, 708 },
			["Cherryontop|shekzeer"] = { 3, 0, 29, 708 },
			["Yezze|shekzeer"] = { 0, 2, -18, 59 },
			["Ceendare|auberdine"] = { 0, 1, 0, 8 },
			["Gangshift|shekzeer"] = { 0, 1, 0, 708 },
		},
		[2] = {
			["Atamal|shekzeer"] = { 18, 1, 54, 120 },
			["Deathlullaby|gehennas"] = { 0, 19, 0, 144 },
			["Gnomidge|hoptallus"] = { 17, 0, 63, 162 },
			["Рыкай|flamegor"] = { 0, 16, -64, 168 },
			["Голмаш|flamegor"] = { 0, 15, -12, 168 },
			["Melatonin|everlook"] = { 11, 1, 25, 152 },
			["Exhale|hoptallus"] = { 5, 2, 5, 152 },
			["Цианидвектор|flamegor"] = { 3, 0, 39, 68 },
			["Inhale|hoptallus"] = { 1, 0, 96, 144 },
			["Longshen|everlook"] = { 1, 0, 95, 144 },
			["Xasos|mirage-raceway"] = { 0, 1, 0, 27 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Ivonsa|garalon"] = { 19, 17, -13, 86 },
			["Biggestegoeu|shekzeer"] = { 17, 6, -15, 880 },
			["Yhwatch|shekzeer"] = { 17, 6, -2, 879 },
			["Kream|shekzeer"] = { 6, 15, 48, 742 },
			["Madaurmada|shekzeer"] = { 13, 7, 65, 888 },
			["Frannkytv|shekzeer"] = { 7, 11, -29, 888 },
			["Brazqrx|shekzeer"] = { 8, 6, 2, 1054 },
			["Bozzclqwnx|shekzeer"] = { 8, 5, 30, 936 },
			["Challedge|garalon"] = { 6, 7, 18, 910 },
			["Elimia|garalon"] = { 6, 7, 18, 907 },
			["Icantrap|shekzeer"] = { 2, 11, -43, 979 },
			["Qwanya|shekzeer"] = { 9, 4, 92, 969 },
			["Вялыйхант|flamegor"] = { 5, 7, -22, 990 },
			["Heyblinkin|shekzeer"] = { 5, 5, 32, 1054 },
			["Abdiwallahi|shekzeer"] = { 2, 7, -9, 708 },
			["Cõmbustz|shekzeer"] = { 4, 5, -3, 997 },
			["Conservé|shekzeer"] = { 4, 5, 8, 928 },
			["Deepshelter|shekzeer"] = { 7, 2, 65, 888 },
			["Doublecheese|shekzeer"] = { 7, 2, 69, 66 },
			["Lilrooster|shekzeer"] = { 2, 7, -23, 830 },
			["Rainbowrider|shekzeer"] = { 4, 5, -12, 997 },
			["Zabir|everlook"] = { 4, 5, -2, 928 },
			["Лилрой|flamegor"] = { 7, 2, 45, 942 },
			["Azrin|shekzeer"] = { 5, 2, 74, 1135 },
			["Seera|shekzeer"] = { 3, 4, -1, 1144 },
			["Antitektonik|auberdine"] = { 3, 2, 17, 888 },
			["Gitrdone|shekzeer"] = { 2, 3, -19, 954 },
			["Rainbowrïder|shekzeer"] = { 2, 3, -19, 954 },
			["Marlk|shekzeer"] = { 4, 0, 33, 1099 },
			["Tenex|norushen"] = { 0, 4, -15, 1014 },
			["Twarlx|shekzeer"] = { 2, 2, -12, 860 },
			["Cavitas|everlook"] = { 3, 0, 15, 847 },
			["Cherryontop|shekzeer"] = { 3, 0, 29, 708 },
			["Derxibro|shekzeer"] = { 3, 0, 3, 1336 },
			["Idontflinch|garalon"] = { 3, 0, 3, 1248 },
			["Jeffkaplan|shekzeer"] = { 3, 0, 68, 873 },
			["Luxzys|shekzeer"] = { 3, 0, 23, 861 },
			["Tastemydmg|shekzeer"] = { 0, 3, -3, 1322 },
			["Tyralíon|shekzeer"] = { 0, 3, -3, 1323 },
			["Xuen|everlook"] = { 3, 0, 15, 847 },
			["Цианидвектор|flamegor"] = { 1, 2, -4, 1174 },
			["Commitment|shekzeer"] = { 1, 1, -8, 946 },
			["Filmar|shekzeer"] = { 0, 2, 0, 1068 },
			["Ginftw|shekzeer"] = { 2, 0, 27, 969 },
			["Rainbôwrider|shekzeer"] = { 1, 1, 5, 934 },
			["Semiazas|shekzeer"] = { 1, 1, 1, 888 },
			["Sumtinrother|shekzeer"] = { 1, 1, 5, 934 },
			["Yezze|shekzeer"] = { 0, 2, -18, 59 },
			["Ceendare|auberdine"] = { 0, 1, 0, 8 },
			["Gangshift|shekzeer"] = { 0, 1, 0, 708 },
			["Titangel|shekzeer"] = { 0, 1, -11, 888 },
		},
		[2] = {
			["Atamal|shekzeer"] = { 29, 2, 96, 120 },
			["Melatonin|everlook"] = { 22, 2, 54, 152 },
			["Deathlullaby|gehennas"] = { 0, 21, 0, 144 },
			["Рыкай|flamegor"] = { 0, 21, -118, 168 },
			["Gnomidge|hoptallus"] = { 17, 0, 63, 162 },
			["Голмаш|flamegor"] = { 0, 15, -12, 168 },
			["Golmash|shekzeer"] = { 11, 1, 85, 1068 },
			["Ceendare|auberdine"] = { 2, 7, 192, 1287 },
			["Bulba|auberdine"] = { 1, 7, 96, 1287 },
			["Tamr|auberdine"] = { 1, 7, 96, 1287 },
			["Exhale|hoptallus"] = { 5, 2, 5, 152 },
			["Lazzinka|norushen"] = { 0, 5, 0, 1068 },
			["Hekpo|norushen"] = { 0, 3, 0, 1285 },
			["Цианидвектор|flamegor"] = { 3, 0, 39, 68 },
			["Inhale|hoptallus"] = { 1, 1, 96, 144 },
			["Frannkytv|shekzeer"] = { 1, 0, 96, 1068 },
			["Icantrap|shekzeer"] = { 1, 0, 96, 1240 },
			["Longshen|everlook"] = { 1, 0, 95, 144 },
			["Sangore|auberdine"] = { 1, 0, 96, 1370 },
			["Screwella|firemaw"] = { 0, 1, 0, 1068 },
			["Xasos|mirage-raceway"] = { 0, 1, 0, 27 },
		},
	},
}

