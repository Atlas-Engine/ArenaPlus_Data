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
	built = 1796544034,
	builtText = "2026-12-06 03:00 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Abdiwallahi|shekzeer"] = { 0, 3, -6, 348 },
			["Cherryontop|shekzeer"] = { 3, 0, 29, 348 },
			["Gangshift|shekzeer"] = { 0, 1, 0, 348 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Biggestegoeu|shekzeer"] = { 16, 6, -17, 520 },
			["Yhwatch|shekzeer"] = { 16, 6, -4, 519 },
			["Frannkytv|shekzeer"] = { 7, 11, -29, 528 },
			["Ivonsa|garalon"] = { 9, 9, -15, 573 },
			["Kream|shekzeer"] = { 5, 12, 33, 382 },
			["Bozzclqwnx|shekzeer"] = { 8, 5, 30, 576 },
			["Challedge|garalon"] = { 6, 7, 18, 549 },
			["Elimia|garalon"] = { 6, 7, 18, 547 },
			["Madaurmada|shekzeer"] = { 9, 4, 59, 528 },
			["Qwanya|shekzeer"] = { 9, 4, 92, 609 },
			["Вялыйхант|flamegor"] = { 5, 7, -22, 630 },
			["Brazqrx|shekzeer"] = { 5, 5, -2, 693 },
			["Heyblinkin|shekzeer"] = { 5, 5, 32, 694 },
			["Abdiwallahi|shekzeer"] = { 2, 7, -9, 348 },
			["Cõmbustz|shekzeer"] = { 4, 5, -3, 637 },
			["Conservé|shekzeer"] = { 4, 5, 8, 568 },
			["Deepshelter|shekzeer"] = { 7, 2, 65, 528 },
			["Lilrooster|shekzeer"] = { 2, 7, -23, 469 },
			["Rainbowrider|shekzeer"] = { 4, 5, -12, 636 },
			["Zabir|everlook"] = { 4, 5, -2, 567 },
			["Лилрой|flamegor"] = { 7, 2, 45, 582 },
			["Icantrap|shekzeer"] = { 1, 7, -38, 618 },
			["Antitektonik|auberdine"] = { 3, 2, 17, 528 },
			["Gitrdone|shekzeer"] = { 2, 3, -19, 594 },
			["Rainbowrïder|shekzeer"] = { 2, 3, -19, 594 },
			["Tenex|norushen"] = { 0, 4, -15, 654 },
			["Twarlx|shekzeer"] = { 2, 2, -12, 500 },
			["Cavitas|everlook"] = { 3, 0, 15, 487 },
			["Cherryontop|shekzeer"] = { 3, 0, 29, 348 },
			["Jeffkaplan|shekzeer"] = { 3, 0, 68, 512 },
			["Luxzys|shekzeer"] = { 3, 0, 23, 501 },
			["Xuen|everlook"] = { 3, 0, 15, 487 },
			["Commitment|shekzeer"] = { 1, 1, -8, 586 },
			["Filmar|shekzeer"] = { 0, 2, 0, 708 },
			["Ginftw|shekzeer"] = { 2, 0, 27, 609 },
			["Rainbôwrider|shekzeer"] = { 1, 1, 5, 574 },
			["Semiazas|shekzeer"] = { 1, 1, 1, 528 },
			["Sumtinrother|shekzeer"] = { 1, 1, 5, 573 },
			["Gangshift|shekzeer"] = { 0, 1, 0, 348 },
			["Titangel|shekzeer"] = { 0, 1, -11, 528 },
		},
		[2] = {
			["Golmash|shekzeer"] = { 1, 1, -1, 708 },
			["Lazzinka|norushen"] = { 0, 2, 0, 708 },
			["Frannkytv|shekzeer"] = { 1, 0, 96, 708 },
			["Screwella|firemaw"] = { 0, 1, 0, 708 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Ivonsa|garalon"] = { 17, 12, 5, 573 },
			["Biggestegoeu|shekzeer"] = { 18, 8, -33, 520 },
			["Yhwatch|shekzeer"] = { 18, 8, -17, 519 },
			["Kream|shekzeer"] = { 6, 15, 48, 382 },
			["Madaurmada|shekzeer"] = { 13, 7, 65, 528 },
			["Qwanya|shekzeer"] = { 14, 5, 171, 609 },
			["Frannkytv|shekzeer"] = { 7, 11, -29, 528 },
			["Brazqrx|shekzeer"] = { 8, 8, -22, 693 },
			["Bozzclqwnx|shekzeer"] = { 8, 5, 30, 576 },
			["Challedge|garalon"] = { 6, 7, 18, 549 },
			["Elimia|garalon"] = { 6, 7, 18, 547 },
			["Icantrap|shekzeer"] = { 2, 11, -43, 618 },
			["Вялыйхант|flamegor"] = { 5, 7, -22, 630 },
			["Heyblinkin|shekzeer"] = { 5, 5, 32, 694 },
			["Abdiwallahi|shekzeer"] = { 2, 7, -9, 348 },
			["Cõmbustz|shekzeer"] = { 4, 5, -3, 637 },
			["Conservé|shekzeer"] = { 4, 5, 8, 568 },
			["Deepshelter|shekzeer"] = { 7, 2, 65, 528 },
			["Lilrooster|shekzeer"] = { 2, 7, -23, 469 },
			["Rainbowrider|shekzeer"] = { 4, 5, -12, 636 },
			["Zabir|everlook"] = { 4, 5, -2, 567 },
			["Лилрой|flamegor"] = { 7, 2, 45, 582 },
			["Azrin|shekzeer"] = { 5, 2, 74, 774 },
			["Seera|shekzeer"] = { 3, 4, -1, 784 },
			["Angrycubanx|shekzeer"] = { 5, 1, 39, 1089 },
			["Antitektonik|auberdine"] = { 3, 2, 17, 528 },
			["Gitrdone|shekzeer"] = { 2, 3, -19, 594 },
			["Rainbowrïder|shekzeer"] = { 2, 3, -19, 594 },
			["Marlk|shekzeer"] = { 4, 0, 33, 739 },
			["Tenex|norushen"] = { 0, 4, -15, 654 },
			["Twarlx|shekzeer"] = { 2, 2, -12, 500 },
			["Cavitas|everlook"] = { 3, 0, 15, 487 },
			["Cherryontop|shekzeer"] = { 3, 0, 29, 348 },
			["Derxibro|shekzeer"] = { 3, 0, 3, 976 },
			["Idontflinch|garalon"] = { 3, 0, 3, 888 },
			["Jeffkaplan|shekzeer"] = { 3, 0, 68, 512 },
			["Luxzys|shekzeer"] = { 3, 0, 23, 501 },
			["Tastemydmg|shekzeer"] = { 0, 3, -3, 962 },
			["Tyralíon|shekzeer"] = { 0, 3, -3, 962 },
			["Xuen|everlook"] = { 3, 0, 15, 487 },
			["Цианидвектор|flamegor"] = { 1, 2, -4, 814 },
			["Commitment|shekzeer"] = { 1, 1, -8, 586 },
			["Enjoybro|shekzeer"] = { 0, 2, -20, 1218 },
			["Filmar|shekzeer"] = { 0, 2, 0, 708 },
			["Ginftw|shekzeer"] = { 2, 0, 27, 609 },
			["Rainbôwrider|shekzeer"] = { 1, 1, 5, 574 },
			["Semiazas|shekzeer"] = { 1, 1, 1, 528 },
			["Sumtinrother|shekzeer"] = { 1, 1, 5, 573 },
			["Gangshift|shekzeer"] = { 0, 1, 0, 348 },
			["Titangel|shekzeer"] = { 0, 1, -11, 528 },
		},
		[2] = {
			["Atamal|shekzeer"] = { 11, 1, 42, 867 },
			["Golmash|shekzeer"] = { 11, 1, 85, 708 },
			["Melatonin|everlook"] = { 11, 1, 29, 871 },
			["Ceendare|auberdine"] = { 2, 7, 192, 927 },
			["Bulba|auberdine"] = { 1, 7, 96, 927 },
			["Tamr|auberdine"] = { 1, 7, 96, 927 },
			["Lazzinka|norushen"] = { 0, 5, 0, 708 },
			["Рыкай|flamegor"] = { 0, 5, -54, 888 },
			["Hekpo|norushen"] = { 0, 3, 0, 925 },
			["Deathlullaby|gehennas"] = { 0, 2, 0, 924 },
			["Frannkytv|shekzeer"] = { 1, 0, 96, 708 },
			["Icantrap|shekzeer"] = { 1, 0, 96, 879 },
			["Inhale|hoptallus"] = { 0, 1, 0, 864 },
			["Sangore|auberdine"] = { 1, 0, 96, 1010 },
			["Screwella|firemaw"] = { 0, 1, 0, 708 },
		},
	},
}

