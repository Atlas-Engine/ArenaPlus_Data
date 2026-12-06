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
	built = 1796562034,
	builtText = "2026-12-06 08:00 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Doublecheese|shekzeer"] = { 7, 2, 69, 6 },
			["Ivonsa|garalon"] = { 2, 5, -18, 25 },
		},
		[2] = {
			["Atamal|shekzeer"] = { 2, 1, -4, 59 },
			["Цианидвектор|flamegor"] = { 3, 0, 39, 8 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Doublecheese|shekzeer"] = { 7, 2, 69, 6 },
			["Ivonsa|garalon"] = { 2, 5, -18, 25 },
		},
		[2] = {
			["Atamal|shekzeer"] = { 18, 1, 54, 59 },
			["Deathlullaby|gehennas"] = { 0, 19, 0, 83 },
			["Gnomidge|hoptallus"] = { 17, 0, 63, 102 },
			["Рыкай|flamegor"] = { 0, 16, -64, 108 },
			["Голмаш|flamegor"] = { 0, 15, -12, 108 },
			["Melatonin|everlook"] = { 11, 1, 25, 92 },
			["Exhale|hoptallus"] = { 5, 2, 5, 92 },
			["Цианидвектор|flamegor"] = { 3, 0, 39, 8 },
			["Inhale|hoptallus"] = { 1, 0, 96, 83 },
			["Longshen|everlook"] = { 1, 0, 95, 83 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Doublecheese|shekzeer"] = { 7, 2, 69, 6 },
			["Ivonsa|garalon"] = { 2, 5, -18, 25 },
		},
		[2] = {
			["Atamal|shekzeer"] = { 18, 1, 54, 59 },
			["Deathlullaby|gehennas"] = { 0, 19, 0, 83 },
			["Gnomidge|hoptallus"] = { 17, 0, 63, 102 },
			["Рыкай|flamegor"] = { 0, 16, -64, 108 },
			["Голмаш|flamegor"] = { 0, 15, -12, 108 },
			["Melatonin|everlook"] = { 11, 1, 25, 92 },
			["Exhale|hoptallus"] = { 5, 2, 5, 92 },
			["Цианидвектор|flamegor"] = { 3, 0, 39, 8 },
			["Inhale|hoptallus"] = { 1, 0, 96, 83 },
			["Longshen|everlook"] = { 1, 0, 95, 83 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Doublecheese|shekzeer"] = { 7, 2, 69, 6 },
			["Ivonsa|garalon"] = { 2, 5, -18, 25 },
			["Abdiwallahi|shekzeer"] = { 0, 3, -6, 648 },
			["Cherryontop|shekzeer"] = { 3, 0, 29, 648 },
			["Kream|shekzeer"] = { 3, 0, 31, 682 },
			["Gangshift|shekzeer"] = { 0, 1, 0, 648 },
		},
		[2] = {
			["Atamal|shekzeer"] = { 18, 1, 54, 59 },
			["Deathlullaby|gehennas"] = { 0, 19, 0, 83 },
			["Gnomidge|hoptallus"] = { 17, 0, 63, 102 },
			["Рыкай|flamegor"] = { 0, 16, -64, 108 },
			["Голмаш|flamegor"] = { 0, 15, -12, 108 },
			["Melatonin|everlook"] = { 11, 1, 25, 92 },
			["Exhale|hoptallus"] = { 5, 2, 5, 92 },
			["Цианидвектор|flamegor"] = { 3, 0, 39, 8 },
			["Inhale|hoptallus"] = { 1, 0, 96, 83 },
			["Longshen|everlook"] = { 1, 0, 95, 83 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Ivonsa|garalon"] = { 19, 17, -13, 25 },
			["Biggestegoeu|shekzeer"] = { 18, 8, -33, 820 },
			["Yhwatch|shekzeer"] = { 18, 8, -17, 819 },
			["Kream|shekzeer"] = { 6, 15, 48, 682 },
			["Madaurmada|shekzeer"] = { 13, 7, 65, 828 },
			["Qwanya|shekzeer"] = { 14, 5, 171, 909 },
			["Frannkytv|shekzeer"] = { 7, 11, -29, 828 },
			["Brazqrx|shekzeer"] = { 8, 6, 2, 993 },
			["Bozzclqwnx|shekzeer"] = { 8, 5, 30, 876 },
			["Challedge|garalon"] = { 6, 7, 18, 849 },
			["Elimia|garalon"] = { 6, 7, 18, 847 },
			["Icantrap|shekzeer"] = { 2, 11, -43, 918 },
			["Вялыйхант|flamegor"] = { 5, 7, -22, 930 },
			["Heyblinkin|shekzeer"] = { 5, 5, 32, 994 },
			["Abdiwallahi|shekzeer"] = { 2, 7, -9, 648 },
			["Cõmbustz|shekzeer"] = { 4, 5, -3, 937 },
			["Conservé|shekzeer"] = { 4, 5, 8, 868 },
			["Deepshelter|shekzeer"] = { 7, 2, 65, 828 },
			["Doublecheese|shekzeer"] = { 7, 2, 69, 6 },
			["Lilrooster|shekzeer"] = { 2, 7, -23, 769 },
			["Rainbowrider|shekzeer"] = { 4, 5, -12, 936 },
			["Zabir|everlook"] = { 4, 5, -2, 867 },
			["Лилрой|flamegor"] = { 7, 2, 45, 882 },
			["Azrin|shekzeer"] = { 5, 2, 74, 1074 },
			["Seera|shekzeer"] = { 3, 4, -1, 1084 },
			["Angrycubanx|shekzeer"] = { 5, 1, 39, 1389 },
			["Antitektonik|auberdine"] = { 3, 2, 17, 828 },
			["Gitrdone|shekzeer"] = { 2, 3, -19, 894 },
			["Rainbowrïder|shekzeer"] = { 2, 3, -19, 894 },
			["Marlk|shekzeer"] = { 4, 0, 33, 1039 },
			["Tenex|norushen"] = { 0, 4, -15, 954 },
			["Twarlx|shekzeer"] = { 2, 2, -12, 800 },
			["Cavitas|everlook"] = { 3, 0, 15, 787 },
			["Cherryontop|shekzeer"] = { 3, 0, 29, 648 },
			["Derxibro|shekzeer"] = { 3, 0, 3, 1276 },
			["Idontflinch|garalon"] = { 3, 0, 3, 1188 },
			["Jeffkaplan|shekzeer"] = { 3, 0, 68, 812 },
			["Luxzys|shekzeer"] = { 3, 0, 23, 801 },
			["Tastemydmg|shekzeer"] = { 0, 3, -3, 1262 },
			["Tyralíon|shekzeer"] = { 0, 3, -3, 1262 },
			["Xuen|everlook"] = { 3, 0, 15, 787 },
			["Цианидвектор|flamegor"] = { 1, 2, -4, 1114 },
			["Commitment|shekzeer"] = { 1, 1, -8, 886 },
			["Filmar|shekzeer"] = { 0, 2, 0, 1008 },
			["Ginftw|shekzeer"] = { 2, 0, 27, 909 },
			["Rainbôwrider|shekzeer"] = { 1, 1, 5, 874 },
			["Semiazas|shekzeer"] = { 1, 1, 1, 828 },
			["Sumtinrother|shekzeer"] = { 1, 1, 5, 873 },
			["Gangshift|shekzeer"] = { 0, 1, 0, 648 },
			["Titangel|shekzeer"] = { 0, 1, -11, 828 },
		},
		[2] = {
			["Atamal|shekzeer"] = { 29, 2, 96, 59 },
			["Melatonin|everlook"] = { 22, 2, 54, 92 },
			["Deathlullaby|gehennas"] = { 0, 21, 0, 83 },
			["Рыкай|flamegor"] = { 0, 21, -118, 108 },
			["Gnomidge|hoptallus"] = { 17, 0, 63, 102 },
			["Голмаш|flamegor"] = { 0, 15, -12, 108 },
			["Golmash|shekzeer"] = { 11, 1, 85, 1008 },
			["Ceendare|auberdine"] = { 2, 7, 192, 1227 },
			["Bulba|auberdine"] = { 1, 7, 96, 1227 },
			["Tamr|auberdine"] = { 1, 7, 96, 1227 },
			["Exhale|hoptallus"] = { 5, 2, 5, 92 },
			["Lazzinka|norushen"] = { 0, 5, 0, 1008 },
			["Hekpo|norushen"] = { 0, 3, 0, 1225 },
			["Цианидвектор|flamegor"] = { 3, 0, 39, 8 },
			["Inhale|hoptallus"] = { 1, 1, 96, 83 },
			["Frannkytv|shekzeer"] = { 1, 0, 96, 1008 },
			["Icantrap|shekzeer"] = { 1, 0, 96, 1179 },
			["Longshen|everlook"] = { 1, 0, 95, 83 },
			["Sangore|auberdine"] = { 1, 0, 96, 1310 },
			["Screwella|firemaw"] = { 0, 1, 0, 1008 },
		},
	},
}

