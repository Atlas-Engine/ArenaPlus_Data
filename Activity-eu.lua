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
	built = 1796540429,
	builtText = "2026-12-06 02:00 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Abdiwallahi|shekzeer"] = { 0, 3, -6, 287 },
			["Cherryontop|shekzeer"] = { 3, 0, 29, 287 },
			["Kream|shekzeer"] = { 3, 0, 31, 321 },
			["Gangshift|shekzeer"] = { 0, 1, 0, 287 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Ivonsa|garalon"] = { 14, 11, 0, 513 },
			["Biggestegoeu|shekzeer"] = { 16, 6, -17, 459 },
			["Yhwatch|shekzeer"] = { 16, 6, -4, 459 },
			["Frannkytv|shekzeer"] = { 7, 11, -29, 467 },
			["Kream|shekzeer"] = { 5, 12, 33, 321 },
			["Bozzclqwnx|shekzeer"] = { 8, 5, 30, 516 },
			["Challedge|garalon"] = { 6, 7, 18, 489 },
			["Elimia|garalon"] = { 6, 7, 18, 486 },
			["Madaurmada|shekzeer"] = { 9, 4, 59, 467 },
			["Qwanya|shekzeer"] = { 9, 4, 92, 549 },
			["Вялыйхант|flamegor"] = { 5, 7, -22, 570 },
			["Brazqrx|shekzeer"] = { 5, 5, -2, 633 },
			["Heyblinkin|shekzeer"] = { 5, 5, 32, 633 },
			["Abdiwallahi|shekzeer"] = { 2, 7, -9, 287 },
			["Cõmbustz|shekzeer"] = { 4, 5, -3, 577 },
			["Conservé|shekzeer"] = { 4, 5, 8, 508 },
			["Deepshelter|shekzeer"] = { 7, 2, 65, 467 },
			["Lilrooster|shekzeer"] = { 2, 7, -23, 409 },
			["Rainbowrider|shekzeer"] = { 4, 5, -12, 576 },
			["Zabir|everlook"] = { 4, 5, -2, 507 },
			["Лилрой|flamegor"] = { 7, 2, 45, 522 },
			["Icantrap|shekzeer"] = { 1, 7, -38, 558 },
			["Azrin|shekzeer"] = { 5, 2, 74, 714 },
			["Antitektonik|auberdine"] = { 3, 2, 17, 467 },
			["Gitrdone|shekzeer"] = { 2, 3, -19, 534 },
			["Rainbowrïder|shekzeer"] = { 2, 3, -19, 534 },
			["Marlk|shekzeer"] = { 4, 0, 33, 679 },
			["Tenex|norushen"] = { 0, 4, -15, 594 },
			["Twarlx|shekzeer"] = { 2, 2, -12, 440 },
			["Cavitas|everlook"] = { 3, 0, 15, 426 },
			["Cherryontop|shekzeer"] = { 3, 0, 29, 287 },
			["Jeffkaplan|shekzeer"] = { 3, 0, 68, 452 },
			["Luxzys|shekzeer"] = { 3, 0, 23, 441 },
			["Xuen|everlook"] = { 3, 0, 15, 427 },
			["Commitment|shekzeer"] = { 1, 1, -8, 526 },
			["Filmar|shekzeer"] = { 0, 2, 0, 647 },
			["Ginftw|shekzeer"] = { 2, 0, 27, 549 },
			["Rainbôwrider|shekzeer"] = { 1, 1, 5, 514 },
			["Semiazas|shekzeer"] = { 1, 1, 1, 467 },
			["Sumtinrother|shekzeer"] = { 1, 1, 5, 513 },
			["Gangshift|shekzeer"] = { 0, 1, 0, 287 },
			["Titangel|shekzeer"] = { 0, 1, -11, 467 },
		},
		[2] = {
			["Golmash|shekzeer"] = { 1, 1, -1, 647 },
			["Lazzinka|norushen"] = { 0, 2, 0, 647 },
			["Frannkytv|shekzeer"] = { 1, 0, 96, 647 },
			["Screwella|firemaw"] = { 0, 1, 0, 647 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Ivonsa|garalon"] = { 17, 12, 5, 513 },
			["Biggestegoeu|shekzeer"] = { 18, 8, -33, 459 },
			["Yhwatch|shekzeer"] = { 18, 8, -17, 459 },
			["Kream|shekzeer"] = { 6, 15, 48, 321 },
			["Madaurmada|shekzeer"] = { 13, 7, 65, 467 },
			["Qwanya|shekzeer"] = { 14, 5, 171, 549 },
			["Frannkytv|shekzeer"] = { 7, 11, -29, 467 },
			["Brazqrx|shekzeer"] = { 8, 8, -22, 633 },
			["Bozzclqwnx|shekzeer"] = { 8, 5, 30, 516 },
			["Challedge|garalon"] = { 6, 7, 18, 489 },
			["Elimia|garalon"] = { 6, 7, 18, 486 },
			["Icantrap|shekzeer"] = { 2, 11, -43, 558 },
			["Вялыйхант|flamegor"] = { 5, 7, -22, 570 },
			["Heyblinkin|shekzeer"] = { 5, 5, 32, 633 },
			["Abdiwallahi|shekzeer"] = { 2, 7, -9, 287 },
			["Cõmbustz|shekzeer"] = { 4, 5, -3, 577 },
			["Conservé|shekzeer"] = { 4, 5, 8, 508 },
			["Deepshelter|shekzeer"] = { 7, 2, 65, 467 },
			["Lilrooster|shekzeer"] = { 2, 7, -23, 409 },
			["Rainbowrider|shekzeer"] = { 4, 5, -12, 576 },
			["Zabir|everlook"] = { 4, 5, -2, 507 },
			["Лилрой|flamegor"] = { 7, 2, 45, 522 },
			["Azrin|shekzeer"] = { 5, 2, 74, 714 },
			["Seera|shekzeer"] = { 3, 4, -1, 724 },
			["Angrycubanx|shekzeer"] = { 5, 1, 39, 1029 },
			["Antitektonik|auberdine"] = { 3, 2, 17, 467 },
			["Gitrdone|shekzeer"] = { 2, 3, -19, 534 },
			["Rainbowrïder|shekzeer"] = { 2, 3, -19, 534 },
			["Marlk|shekzeer"] = { 4, 0, 33, 679 },
			["Tenex|norushen"] = { 0, 4, -15, 594 },
			["Twarlx|shekzeer"] = { 2, 2, -12, 440 },
			["Cavitas|everlook"] = { 3, 0, 15, 426 },
			["Cherryontop|shekzeer"] = { 3, 0, 29, 287 },
			["Derxibro|shekzeer"] = { 3, 0, 3, 916 },
			["Idontflinch|garalon"] = { 3, 0, 3, 827 },
			["Jeffkaplan|shekzeer"] = { 3, 0, 68, 452 },
			["Luxzys|shekzeer"] = { 3, 0, 23, 441 },
			["Tastemydmg|shekzeer"] = { 0, 3, -3, 902 },
			["Tyralíon|shekzeer"] = { 0, 3, -3, 902 },
			["Xuen|everlook"] = { 3, 0, 15, 427 },
			["Цианидвектор|flamegor"] = { 1, 2, -4, 754 },
			["Commitment|shekzeer"] = { 1, 1, -8, 526 },
			["Enjoybro|shekzeer"] = { 0, 2, -20, 1158 },
			["Filmar|shekzeer"] = { 0, 2, 0, 647 },
			["Ginftw|shekzeer"] = { 2, 0, 27, 549 },
			["Rainbôwrider|shekzeer"] = { 1, 1, 5, 514 },
			["Semiazas|shekzeer"] = { 1, 1, 1, 467 },
			["Sumtinrother|shekzeer"] = { 1, 1, 5, 513 },
			["Gangshift|shekzeer"] = { 0, 1, 0, 287 },
			["Titangel|shekzeer"] = { 0, 1, -11, 467 },
		},
		[2] = {
			["Atamal|shekzeer"] = { 11, 1, 42, 807 },
			["Golmash|shekzeer"] = { 11, 1, 85, 647 },
			["Melatonin|everlook"] = { 11, 1, 29, 811 },
			["Ceendare|auberdine"] = { 2, 7, 192, 867 },
			["Bulba|auberdine"] = { 1, 7, 96, 867 },
			["Tamr|auberdine"] = { 1, 7, 96, 867 },
			["Lazzinka|norushen"] = { 0, 5, 0, 647 },
			["Рыкай|flamegor"] = { 0, 5, -54, 827 },
			["Hekpo|norushen"] = { 0, 3, 0, 864 },
			["Deathlullaby|gehennas"] = { 0, 2, 0, 863 },
			["Frannkytv|shekzeer"] = { 1, 0, 96, 647 },
			["Icantrap|shekzeer"] = { 1, 0, 96, 819 },
			["Inhale|hoptallus"] = { 0, 1, 0, 804 },
			["Sangore|auberdine"] = { 1, 0, 96, 950 },
			["Screwella|firemaw"] = { 0, 1, 0, 647 },
		},
	},
}

