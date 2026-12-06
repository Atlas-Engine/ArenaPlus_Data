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
	built = 1796558431,
	builtText = "2026-12-06 07:00 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[2] = {
			["Deathlullaby|gehennas"] = { 0, 19, 0, 23 },
			["Gnomidge|hoptallus"] = { 17, 0, 63, 42 },
			["Atamal|shekzeer"] = { 16, 0, 58, 48 },
			["Рыкай|flamegor"] = { 0, 16, -64, 48 },
			["Голмаш|flamegor"] = { 0, 15, -12, 48 },
			["Exhale|hoptallus"] = { 5, 1, 5, 32 },
			["Inhale|hoptallus"] = { 1, 0, 96, 23 },
			["Longshen|everlook"] = { 1, 0, 95, 23 },
			["Melatonin|everlook"] = { 0, 1, -10, 32 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[2] = {
			["Deathlullaby|gehennas"] = { 0, 19, 0, 23 },
			["Gnomidge|hoptallus"] = { 17, 0, 63, 42 },
			["Atamal|shekzeer"] = { 16, 0, 58, 48 },
			["Рыкай|flamegor"] = { 0, 16, -64, 48 },
			["Голмаш|flamegor"] = { 0, 15, -12, 48 },
			["Melatonin|everlook"] = { 11, 1, 25, 32 },
			["Exhale|hoptallus"] = { 5, 2, 5, 32 },
			["Inhale|hoptallus"] = { 1, 0, 96, 23 },
			["Longshen|everlook"] = { 1, 0, 95, 23 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[2] = {
			["Deathlullaby|gehennas"] = { 0, 19, 0, 23 },
			["Gnomidge|hoptallus"] = { 17, 0, 63, 42 },
			["Atamal|shekzeer"] = { 16, 0, 58, 48 },
			["Рыкай|flamegor"] = { 0, 16, -64, 48 },
			["Голмаш|flamegor"] = { 0, 15, -12, 48 },
			["Melatonin|everlook"] = { 11, 1, 25, 32 },
			["Exhale|hoptallus"] = { 5, 2, 5, 32 },
			["Inhale|hoptallus"] = { 1, 0, 96, 23 },
			["Longshen|everlook"] = { 1, 0, 95, 23 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Abdiwallahi|shekzeer"] = { 0, 3, -6, 588 },
			["Cherryontop|shekzeer"] = { 3, 0, 29, 588 },
			["Kream|shekzeer"] = { 3, 0, 31, 621 },
			["Lilrooster|shekzeer"] = { 0, 3, -9, 709 },
			["Gangshift|shekzeer"] = { 0, 1, 0, 588 },
		},
		[2] = {
			["Deathlullaby|gehennas"] = { 0, 19, 0, 23 },
			["Gnomidge|hoptallus"] = { 17, 0, 63, 42 },
			["Atamal|shekzeer"] = { 16, 0, 58, 48 },
			["Рыкай|flamegor"] = { 0, 16, -64, 48 },
			["Голмаш|flamegor"] = { 0, 15, -12, 48 },
			["Melatonin|everlook"] = { 11, 1, 25, 32 },
			["Exhale|hoptallus"] = { 5, 2, 5, 32 },
			["Inhale|hoptallus"] = { 1, 0, 96, 23 },
			["Longshen|everlook"] = { 1, 0, 95, 23 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Ivonsa|garalon"] = { 17, 12, 5, 813 },
			["Biggestegoeu|shekzeer"] = { 18, 8, -33, 759 },
			["Yhwatch|shekzeer"] = { 18, 8, -17, 759 },
			["Kream|shekzeer"] = { 6, 15, 48, 621 },
			["Madaurmada|shekzeer"] = { 13, 7, 65, 768 },
			["Qwanya|shekzeer"] = { 14, 5, 171, 849 },
			["Frannkytv|shekzeer"] = { 7, 11, -29, 768 },
			["Brazqrx|shekzeer"] = { 8, 6, 2, 933 },
			["Bozzclqwnx|shekzeer"] = { 8, 5, 30, 816 },
			["Challedge|garalon"] = { 6, 7, 18, 789 },
			["Elimia|garalon"] = { 6, 7, 18, 786 },
			["Icantrap|shekzeer"] = { 2, 11, -43, 858 },
			["Вялыйхант|flamegor"] = { 5, 7, -22, 870 },
			["Heyblinkin|shekzeer"] = { 5, 5, 32, 933 },
			["Abdiwallahi|shekzeer"] = { 2, 7, -9, 588 },
			["Cõmbustz|shekzeer"] = { 4, 5, -3, 877 },
			["Conservé|shekzeer"] = { 4, 5, 8, 808 },
			["Deepshelter|shekzeer"] = { 7, 2, 65, 768 },
			["Lilrooster|shekzeer"] = { 2, 7, -23, 709 },
			["Rainbowrider|shekzeer"] = { 4, 5, -12, 876 },
			["Zabir|everlook"] = { 4, 5, -2, 807 },
			["Лилрой|flamegor"] = { 7, 2, 45, 822 },
			["Azrin|shekzeer"] = { 5, 2, 74, 1014 },
			["Seera|shekzeer"] = { 3, 4, -1, 1024 },
			["Angrycubanx|shekzeer"] = { 5, 1, 39, 1329 },
			["Antitektonik|auberdine"] = { 3, 2, 17, 768 },
			["Gitrdone|shekzeer"] = { 2, 3, -19, 834 },
			["Rainbowrïder|shekzeer"] = { 2, 3, -19, 834 },
			["Marlk|shekzeer"] = { 4, 0, 33, 979 },
			["Tenex|norushen"] = { 0, 4, -15, 894 },
			["Twarlx|shekzeer"] = { 2, 2, -12, 740 },
			["Cavitas|everlook"] = { 3, 0, 15, 726 },
			["Cherryontop|shekzeer"] = { 3, 0, 29, 588 },
			["Derxibro|shekzeer"] = { 3, 0, 3, 1216 },
			["Idontflinch|garalon"] = { 3, 0, 3, 1128 },
			["Jeffkaplan|shekzeer"] = { 3, 0, 68, 752 },
			["Luxzys|shekzeer"] = { 3, 0, 23, 741 },
			["Tastemydmg|shekzeer"] = { 0, 3, -3, 1202 },
			["Tyralíon|shekzeer"] = { 0, 3, -3, 1202 },
			["Xuen|everlook"] = { 3, 0, 15, 727 },
			["Цианидвектор|flamegor"] = { 1, 2, -4, 1054 },
			["Commitment|shekzeer"] = { 1, 1, -8, 826 },
			["Filmar|shekzeer"] = { 0, 2, 0, 948 },
			["Ginftw|shekzeer"] = { 2, 0, 27, 849 },
			["Rainbôwrider|shekzeer"] = { 1, 1, 5, 814 },
			["Semiazas|shekzeer"] = { 1, 1, 1, 768 },
			["Sumtinrother|shekzeer"] = { 1, 1, 5, 813 },
			["Gangshift|shekzeer"] = { 0, 1, 0, 588 },
			["Titangel|shekzeer"] = { 0, 1, -11, 768 },
		},
		[2] = {
			["Atamal|shekzeer"] = { 27, 1, 100, 48 },
			["Melatonin|everlook"] = { 22, 2, 54, 32 },
			["Deathlullaby|gehennas"] = { 0, 21, 0, 23 },
			["Рыкай|flamegor"] = { 0, 21, -118, 48 },
			["Gnomidge|hoptallus"] = { 17, 0, 63, 42 },
			["Голмаш|flamegor"] = { 0, 15, -12, 48 },
			["Golmash|shekzeer"] = { 11, 1, 85, 948 },
			["Ceendare|auberdine"] = { 2, 7, 192, 1167 },
			["Bulba|auberdine"] = { 1, 7, 96, 1167 },
			["Tamr|auberdine"] = { 1, 7, 96, 1167 },
			["Exhale|hoptallus"] = { 5, 2, 5, 32 },
			["Lazzinka|norushen"] = { 0, 5, 0, 948 },
			["Hekpo|norushen"] = { 0, 3, 0, 1164 },
			["Inhale|hoptallus"] = { 1, 1, 96, 23 },
			["Frannkytv|shekzeer"] = { 1, 0, 96, 948 },
			["Icantrap|shekzeer"] = { 1, 0, 96, 1119 },
			["Longshen|everlook"] = { 1, 0, 95, 23 },
			["Sangore|auberdine"] = { 1, 0, 96, 1250 },
			["Screwella|firemaw"] = { 0, 1, 0, 948 },
		},
	},
}

