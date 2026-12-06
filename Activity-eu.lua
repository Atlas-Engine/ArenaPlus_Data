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
	built = 1796536829,
	builtText = "2026-12-06 01:00 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Abdiwallahi|shekzeer"] = { 0, 3, -6, 227 },
			["Cherryontop|shekzeer"] = { 3, 0, 29, 227 },
			["Kream|shekzeer"] = { 3, 0, 31, 261 },
			["Lilrooster|shekzeer"] = { 0, 3, -9, 349 },
			["Gangshift|shekzeer"] = { 0, 1, 0, 227 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Ivonsa|garalon"] = { 14, 11, 0, 453 },
			["Biggestegoeu|shekzeer"] = { 16, 6, -17, 399 },
			["Yhwatch|shekzeer"] = { 16, 6, -4, 399 },
			["Frannkytv|shekzeer"] = { 7, 11, -29, 407 },
			["Kream|shekzeer"] = { 5, 12, 33, 261 },
			["Bozzclqwnx|shekzeer"] = { 8, 5, 30, 456 },
			["Challedge|garalon"] = { 6, 7, 18, 429 },
			["Elimia|garalon"] = { 6, 7, 18, 426 },
			["Madaurmada|shekzeer"] = { 9, 4, 59, 407 },
			["Qwanya|shekzeer"] = { 9, 4, 92, 489 },
			["Вялыйхант|flamegor"] = { 5, 7, -22, 510 },
			["Brazqrx|shekzeer"] = { 5, 5, -2, 573 },
			["Heyblinkin|shekzeer"] = { 5, 5, 32, 573 },
			["Abdiwallahi|shekzeer"] = { 2, 7, -9, 227 },
			["Cõmbustz|shekzeer"] = { 4, 5, -3, 517 },
			["Conservé|shekzeer"] = { 4, 5, 8, 448 },
			["Deepshelter|shekzeer"] = { 7, 2, 65, 407 },
			["Lilrooster|shekzeer"] = { 2, 7, -23, 349 },
			["Rainbowrider|shekzeer"] = { 4, 5, -12, 516 },
			["Zabir|everlook"] = { 4, 5, -2, 447 },
			["Лилрой|flamegor"] = { 7, 2, 45, 462 },
			["Icantrap|shekzeer"] = { 1, 7, -38, 498 },
			["Azrin|shekzeer"] = { 5, 2, 74, 654 },
			["Seera|shekzeer"] = { 3, 4, -1, 664 },
			["Antitektonik|auberdine"] = { 3, 2, 17, 407 },
			["Gitrdone|shekzeer"] = { 2, 3, -19, 474 },
			["Rainbowrïder|shekzeer"] = { 2, 3, -19, 474 },
			["Marlk|shekzeer"] = { 4, 0, 33, 619 },
			["Tenex|norushen"] = { 0, 4, -15, 534 },
			["Twarlx|shekzeer"] = { 2, 2, -12, 380 },
			["Cavitas|everlook"] = { 3, 0, 15, 366 },
			["Cherryontop|shekzeer"] = { 3, 0, 29, 227 },
			["Jeffkaplan|shekzeer"] = { 3, 0, 68, 392 },
			["Luxzys|shekzeer"] = { 3, 0, 23, 381 },
			["Xuen|everlook"] = { 3, 0, 15, 367 },
			["Цианидвектор|flamegor"] = { 1, 2, -4, 694 },
			["Commitment|shekzeer"] = { 1, 1, -8, 466 },
			["Filmar|shekzeer"] = { 0, 2, 0, 587 },
			["Ginftw|shekzeer"] = { 2, 0, 27, 489 },
			["Rainbôwrider|shekzeer"] = { 1, 1, 5, 454 },
			["Semiazas|shekzeer"] = { 1, 1, 1, 407 },
			["Sumtinrother|shekzeer"] = { 1, 1, 5, 453 },
			["Gangshift|shekzeer"] = { 0, 1, 0, 227 },
			["Titangel|shekzeer"] = { 0, 1, -11, 407 },
		},
		[2] = {
			["Golmash|shekzeer"] = { 1, 1, -1, 587 },
			["Lazzinka|norushen"] = { 0, 2, 0, 587 },
			["Frannkytv|shekzeer"] = { 1, 0, 96, 587 },
			["Screwella|firemaw"] = { 0, 1, 0, 587 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Ivonsa|garalon"] = { 17, 12, 5, 453 },
			["Biggestegoeu|shekzeer"] = { 18, 8, -33, 399 },
			["Yhwatch|shekzeer"] = { 18, 8, -17, 399 },
			["Kream|shekzeer"] = { 6, 15, 48, 261 },
			["Madaurmada|shekzeer"] = { 13, 7, 65, 407 },
			["Qwanya|shekzeer"] = { 14, 5, 171, 489 },
			["Frannkytv|shekzeer"] = { 7, 11, -29, 407 },
			["Brazqrx|shekzeer"] = { 8, 8, -22, 573 },
			["Bozzclqwnx|shekzeer"] = { 8, 5, 30, 456 },
			["Challedge|garalon"] = { 6, 7, 18, 429 },
			["Elimia|garalon"] = { 6, 7, 18, 426 },
			["Icantrap|shekzeer"] = { 2, 11, -43, 498 },
			["Вялыйхант|flamegor"] = { 5, 7, -22, 510 },
			["Heyblinkin|shekzeer"] = { 5, 5, 32, 573 },
			["Abdiwallahi|shekzeer"] = { 2, 7, -9, 227 },
			["Cõmbustz|shekzeer"] = { 4, 5, -3, 517 },
			["Conservé|shekzeer"] = { 4, 5, 8, 448 },
			["Deepshelter|shekzeer"] = { 7, 2, 65, 407 },
			["Lilrooster|shekzeer"] = { 2, 7, -23, 349 },
			["Rainbowrider|shekzeer"] = { 4, 5, -12, 516 },
			["Zabir|everlook"] = { 4, 5, -2, 447 },
			["Лилрой|flamegor"] = { 7, 2, 45, 462 },
			["Azrin|shekzeer"] = { 5, 2, 74, 654 },
			["Seera|shekzeer"] = { 3, 4, -1, 664 },
			["Angrycubanx|shekzeer"] = { 5, 1, 39, 969 },
			["Antitektonik|auberdine"] = { 3, 2, 17, 407 },
			["Gitrdone|shekzeer"] = { 2, 3, -19, 474 },
			["Rainbowrïder|shekzeer"] = { 2, 3, -19, 474 },
			["Marlk|shekzeer"] = { 4, 0, 33, 619 },
			["Tenex|norushen"] = { 0, 4, -15, 534 },
			["Twarlx|shekzeer"] = { 2, 2, -12, 380 },
			["Cavitas|everlook"] = { 3, 0, 15, 366 },
			["Cherryontop|shekzeer"] = { 3, 0, 29, 227 },
			["Derxibro|shekzeer"] = { 3, 0, 3, 856 },
			["Idontflinch|garalon"] = { 3, 0, 3, 767 },
			["Jeffkaplan|shekzeer"] = { 3, 0, 68, 392 },
			["Luxzys|shekzeer"] = { 3, 0, 23, 381 },
			["Tastemydmg|shekzeer"] = { 0, 3, -3, 842 },
			["Tyralíon|shekzeer"] = { 0, 3, -3, 842 },
			["Xuen|everlook"] = { 3, 0, 15, 367 },
			["Цианидвектор|flamegor"] = { 1, 2, -4, 694 },
			["Commitment|shekzeer"] = { 1, 1, -8, 466 },
			["Enjoybro|shekzeer"] = { 0, 2, -20, 1098 },
			["Filmar|shekzeer"] = { 0, 2, 0, 587 },
			["Ginftw|shekzeer"] = { 2, 0, 27, 489 },
			["Rainbôwrider|shekzeer"] = { 1, 1, 5, 454 },
			["Semiazas|shekzeer"] = { 1, 1, 1, 407 },
			["Sumtinrother|shekzeer"] = { 1, 1, 5, 453 },
			["Gangshift|shekzeer"] = { 0, 1, 0, 227 },
			["Titangel|shekzeer"] = { 0, 1, -11, 407 },
		},
		[2] = {
			["Atamal|shekzeer"] = { 11, 1, 42, 747 },
			["Golmash|shekzeer"] = { 11, 1, 85, 587 },
			["Melatonin|everlook"] = { 11, 1, 29, 751 },
			["Ceendare|auberdine"] = { 2, 7, 192, 807 },
			["Bulba|auberdine"] = { 1, 7, 96, 807 },
			["Tamr|auberdine"] = { 1, 7, 96, 807 },
			["Lazzinka|norushen"] = { 0, 5, 0, 587 },
			["Рыкай|flamegor"] = { 0, 5, -54, 767 },
			["Hekpo|norushen"] = { 0, 3, 0, 804 },
			["Deathlullaby|gehennas"] = { 0, 2, 0, 803 },
			["Frannkytv|shekzeer"] = { 1, 0, 96, 587 },
			["Icantrap|shekzeer"] = { 1, 0, 96, 759 },
			["Inhale|hoptallus"] = { 0, 1, 0, 744 },
			["Sangore|auberdine"] = { 1, 0, 96, 890 },
			["Screwella|firemaw"] = { 0, 1, 0, 587 },
		},
	},
}

