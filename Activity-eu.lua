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
	built = 1796547630,
	builtText = "2026-12-06 04:00 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Biggestegoeu|shekzeer"] = { 13, 6, -29, 579 },
			["Yhwatch|shekzeer"] = { 13, 6, -18, 579 },
			["Bozzclqwnx|shekzeer"] = { 8, 5, 30, 636 },
			["Challedge|garalon"] = { 6, 7, 18, 609 },
			["Elimia|garalon"] = { 6, 7, 18, 606 },
			["Ivonsa|garalon"] = { 8, 5, 14, 633 },
			["Вялыйхант|flamegor"] = { 5, 7, -22, 690 },
			["Madaurmada|shekzeer"] = { 8, 3, 60, 588 },
			["Qwanya|shekzeer"] = { 8, 3, 84, 669 },
			["Abdiwallahi|shekzeer"] = { 2, 7, -9, 408 },
			["Cõmbustz|shekzeer"] = { 4, 5, -3, 697 },
			["Conservé|shekzeer"] = { 4, 5, 8, 628 },
			["Deepshelter|shekzeer"] = { 7, 2, 65, 588 },
			["Lilrooster|shekzeer"] = { 2, 7, -23, 529 },
			["Rainbowrider|shekzeer"] = { 4, 5, -12, 696 },
			["Zabir|everlook"] = { 4, 5, -2, 627 },
			["Лилрой|flamegor"] = { 7, 2, 45, 642 },
			["Frannkytv|shekzeer"] = { 3, 4, -6, 588 },
			["Kream|shekzeer"] = { 4, 3, 28, 441 },
			["Antitektonik|auberdine"] = { 3, 2, 17, 588 },
			["Gitrdone|shekzeer"] = { 2, 3, -19, 654 },
			["Rainbowrïder|shekzeer"] = { 2, 3, -19, 654 },
			["Tenex|norushen"] = { 0, 4, -15, 714 },
			["Twarlx|shekzeer"] = { 2, 2, -12, 560 },
			["Cavitas|everlook"] = { 3, 0, 15, 546 },
			["Cherryontop|shekzeer"] = { 3, 0, 29, 408 },
			["Jeffkaplan|shekzeer"] = { 3, 0, 68, 572 },
			["Luxzys|shekzeer"] = { 3, 0, 23, 561 },
			["Xuen|everlook"] = { 3, 0, 15, 547 },
			["Commitment|shekzeer"] = { 1, 1, -8, 646 },
			["Ginftw|shekzeer"] = { 2, 0, 27, 669 },
			["Icantrap|shekzeer"] = { 1, 1, -1, 678 },
			["Rainbôwrider|shekzeer"] = { 1, 1, 5, 634 },
			["Semiazas|shekzeer"] = { 1, 1, 1, 588 },
			["Sumtinrother|shekzeer"] = { 1, 1, 5, 633 },
			["Gangshift|shekzeer"] = { 0, 1, 0, 408 },
			["Titangel|shekzeer"] = { 0, 1, -11, 588 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Ivonsa|garalon"] = { 17, 12, 5, 633 },
			["Biggestegoeu|shekzeer"] = { 18, 8, -33, 579 },
			["Yhwatch|shekzeer"] = { 18, 8, -17, 579 },
			["Kream|shekzeer"] = { 6, 15, 48, 441 },
			["Madaurmada|shekzeer"] = { 13, 7, 65, 588 },
			["Qwanya|shekzeer"] = { 14, 5, 171, 669 },
			["Frannkytv|shekzeer"] = { 7, 11, -29, 588 },
			["Brazqrx|shekzeer"] = { 8, 8, -22, 753 },
			["Bozzclqwnx|shekzeer"] = { 8, 5, 30, 636 },
			["Challedge|garalon"] = { 6, 7, 18, 609 },
			["Elimia|garalon"] = { 6, 7, 18, 606 },
			["Icantrap|shekzeer"] = { 2, 11, -43, 678 },
			["Вялыйхант|flamegor"] = { 5, 7, -22, 690 },
			["Heyblinkin|shekzeer"] = { 5, 5, 32, 753 },
			["Abdiwallahi|shekzeer"] = { 2, 7, -9, 408 },
			["Cõmbustz|shekzeer"] = { 4, 5, -3, 697 },
			["Conservé|shekzeer"] = { 4, 5, 8, 628 },
			["Deepshelter|shekzeer"] = { 7, 2, 65, 588 },
			["Lilrooster|shekzeer"] = { 2, 7, -23, 529 },
			["Rainbowrider|shekzeer"] = { 4, 5, -12, 696 },
			["Zabir|everlook"] = { 4, 5, -2, 627 },
			["Лилрой|flamegor"] = { 7, 2, 45, 642 },
			["Azrin|shekzeer"] = { 5, 2, 74, 834 },
			["Seera|shekzeer"] = { 3, 4, -1, 844 },
			["Angrycubanx|shekzeer"] = { 5, 1, 39, 1149 },
			["Antitektonik|auberdine"] = { 3, 2, 17, 588 },
			["Gitrdone|shekzeer"] = { 2, 3, -19, 654 },
			["Rainbowrïder|shekzeer"] = { 2, 3, -19, 654 },
			["Marlk|shekzeer"] = { 4, 0, 33, 799 },
			["Tenex|norushen"] = { 0, 4, -15, 714 },
			["Twarlx|shekzeer"] = { 2, 2, -12, 560 },
			["Cavitas|everlook"] = { 3, 0, 15, 546 },
			["Cherryontop|shekzeer"] = { 3, 0, 29, 408 },
			["Derxibro|shekzeer"] = { 3, 0, 3, 1036 },
			["Idontflinch|garalon"] = { 3, 0, 3, 948 },
			["Jeffkaplan|shekzeer"] = { 3, 0, 68, 572 },
			["Luxzys|shekzeer"] = { 3, 0, 23, 561 },
			["Tastemydmg|shekzeer"] = { 0, 3, -3, 1022 },
			["Tyralíon|shekzeer"] = { 0, 3, -3, 1022 },
			["Xuen|everlook"] = { 3, 0, 15, 547 },
			["Цианидвектор|flamegor"] = { 1, 2, -4, 874 },
			["Commitment|shekzeer"] = { 1, 1, -8, 646 },
			["Enjoybro|shekzeer"] = { 0, 2, -20, 1278 },
			["Filmar|shekzeer"] = { 0, 2, 0, 768 },
			["Ginftw|shekzeer"] = { 2, 0, 27, 669 },
			["Rainbôwrider|shekzeer"] = { 1, 1, 5, 634 },
			["Semiazas|shekzeer"] = { 1, 1, 1, 588 },
			["Sumtinrother|shekzeer"] = { 1, 1, 5, 633 },
			["Gangshift|shekzeer"] = { 0, 1, 0, 408 },
			["Titangel|shekzeer"] = { 0, 1, -11, 588 },
		},
		[2] = {
			["Atamal|shekzeer"] = { 11, 1, 42, 927 },
			["Golmash|shekzeer"] = { 11, 1, 85, 768 },
			["Melatonin|everlook"] = { 11, 1, 29, 931 },
			["Ceendare|auberdine"] = { 2, 7, 192, 987 },
			["Bulba|auberdine"] = { 1, 7, 96, 987 },
			["Tamr|auberdine"] = { 1, 7, 96, 987 },
			["Lazzinka|norushen"] = { 0, 5, 0, 768 },
			["Рыкай|flamegor"] = { 0, 5, -54, 948 },
			["Hekpo|norushen"] = { 0, 3, 0, 984 },
			["Deathlullaby|gehennas"] = { 0, 2, 0, 983 },
			["Frannkytv|shekzeer"] = { 1, 0, 96, 768 },
			["Icantrap|shekzeer"] = { 1, 0, 96, 939 },
			["Inhale|hoptallus"] = { 0, 1, 0, 924 },
			["Sangore|auberdine"] = { 1, 0, 96, 1070 },
			["Screwella|firemaw"] = { 0, 1, 0, 768 },
		},
	},
}

