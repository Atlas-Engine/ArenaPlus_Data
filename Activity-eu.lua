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
	built = 1796551228,
	builtText = "2026-12-06 05:00 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Biggestegoeu|shekzeer"] = { 13, 6, -29, 639 },
			["Yhwatch|shekzeer"] = { 13, 6, -18, 639 },
			["Bozzclqwnx|shekzeer"] = { 8, 5, 30, 696 },
			["Challedge|garalon"] = { 6, 7, 18, 669 },
			["Elimia|garalon"] = { 6, 7, 18, 666 },
			["Ivonsa|garalon"] = { 8, 5, 14, 693 },
			["Madaurmada|shekzeer"] = { 8, 3, 60, 647 },
			["Abdiwallahi|shekzeer"] = { 2, 7, -9, 467 },
			["Conservé|shekzeer"] = { 4, 5, 8, 688 },
			["Deepshelter|shekzeer"] = { 7, 2, 65, 647 },
			["Lilrooster|shekzeer"] = { 2, 7, -23, 589 },
			["Zabir|everlook"] = { 4, 5, -2, 687 },
			["Лилрой|flamegor"] = { 7, 2, 45, 702 },
			["Frannkytv|shekzeer"] = { 3, 4, -6, 647 },
			["Kream|shekzeer"] = { 4, 3, 28, 501 },
			["Antitektonik|auberdine"] = { 3, 2, 17, 647 },
			["Gitrdone|shekzeer"] = { 2, 3, -19, 714 },
			["Rainbowrïder|shekzeer"] = { 2, 3, -19, 714 },
			["Twarlx|shekzeer"] = { 2, 2, -12, 620 },
			["Cavitas|everlook"] = { 3, 0, 15, 606 },
			["Cherryontop|shekzeer"] = { 3, 0, 29, 467 },
			["Jeffkaplan|shekzeer"] = { 3, 0, 68, 632 },
			["Luxzys|shekzeer"] = { 3, 0, 23, 621 },
			["Xuen|everlook"] = { 3, 0, 15, 607 },
			["Commitment|shekzeer"] = { 1, 1, -8, 706 },
			["Rainbôwrider|shekzeer"] = { 1, 1, 5, 694 },
			["Semiazas|shekzeer"] = { 1, 1, 1, 647 },
			["Sumtinrother|shekzeer"] = { 1, 1, 5, 693 },
			["Gangshift|shekzeer"] = { 0, 1, 0, 467 },
			["Titangel|shekzeer"] = { 0, 1, -11, 647 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Ivonsa|garalon"] = { 17, 12, 5, 693 },
			["Biggestegoeu|shekzeer"] = { 18, 8, -33, 639 },
			["Yhwatch|shekzeer"] = { 18, 8, -17, 639 },
			["Kream|shekzeer"] = { 6, 15, 48, 501 },
			["Madaurmada|shekzeer"] = { 13, 7, 65, 647 },
			["Qwanya|shekzeer"] = { 14, 5, 171, 729 },
			["Frannkytv|shekzeer"] = { 7, 11, -29, 647 },
			["Brazqrx|shekzeer"] = { 8, 8, -22, 813 },
			["Bozzclqwnx|shekzeer"] = { 8, 5, 30, 696 },
			["Challedge|garalon"] = { 6, 7, 18, 669 },
			["Elimia|garalon"] = { 6, 7, 18, 666 },
			["Icantrap|shekzeer"] = { 2, 11, -43, 738 },
			["Вялыйхант|flamegor"] = { 5, 7, -22, 750 },
			["Heyblinkin|shekzeer"] = { 5, 5, 32, 813 },
			["Abdiwallahi|shekzeer"] = { 2, 7, -9, 467 },
			["Cõmbustz|shekzeer"] = { 4, 5, -3, 757 },
			["Conservé|shekzeer"] = { 4, 5, 8, 688 },
			["Deepshelter|shekzeer"] = { 7, 2, 65, 647 },
			["Lilrooster|shekzeer"] = { 2, 7, -23, 589 },
			["Rainbowrider|shekzeer"] = { 4, 5, -12, 756 },
			["Zabir|everlook"] = { 4, 5, -2, 687 },
			["Лилрой|flamegor"] = { 7, 2, 45, 702 },
			["Azrin|shekzeer"] = { 5, 2, 74, 894 },
			["Seera|shekzeer"] = { 3, 4, -1, 904 },
			["Angrycubanx|shekzeer"] = { 5, 1, 39, 1209 },
			["Antitektonik|auberdine"] = { 3, 2, 17, 647 },
			["Gitrdone|shekzeer"] = { 2, 3, -19, 714 },
			["Rainbowrïder|shekzeer"] = { 2, 3, -19, 714 },
			["Marlk|shekzeer"] = { 4, 0, 33, 859 },
			["Tenex|norushen"] = { 0, 4, -15, 774 },
			["Twarlx|shekzeer"] = { 2, 2, -12, 620 },
			["Cavitas|everlook"] = { 3, 0, 15, 606 },
			["Cherryontop|shekzeer"] = { 3, 0, 29, 467 },
			["Derxibro|shekzeer"] = { 3, 0, 3, 1096 },
			["Idontflinch|garalon"] = { 3, 0, 3, 1007 },
			["Jeffkaplan|shekzeer"] = { 3, 0, 68, 632 },
			["Luxzys|shekzeer"] = { 3, 0, 23, 621 },
			["Tastemydmg|shekzeer"] = { 0, 3, -3, 1082 },
			["Tyralíon|shekzeer"] = { 0, 3, -3, 1082 },
			["Xuen|everlook"] = { 3, 0, 15, 607 },
			["Цианидвектор|flamegor"] = { 1, 2, -4, 934 },
			["Commitment|shekzeer"] = { 1, 1, -8, 706 },
			["Enjoybro|shekzeer"] = { 0, 2, -20, 1338 },
			["Filmar|shekzeer"] = { 0, 2, 0, 827 },
			["Ginftw|shekzeer"] = { 2, 0, 27, 729 },
			["Rainbôwrider|shekzeer"] = { 1, 1, 5, 694 },
			["Semiazas|shekzeer"] = { 1, 1, 1, 647 },
			["Sumtinrother|shekzeer"] = { 1, 1, 5, 693 },
			["Gangshift|shekzeer"] = { 0, 1, 0, 467 },
			["Titangel|shekzeer"] = { 0, 1, -11, 647 },
		},
		[2] = {
			["Atamal|shekzeer"] = { 11, 1, 42, 987 },
			["Golmash|shekzeer"] = { 11, 1, 85, 827 },
			["Melatonin|everlook"] = { 11, 1, 29, 991 },
			["Ceendare|auberdine"] = { 2, 7, 192, 1047 },
			["Bulba|auberdine"] = { 1, 7, 96, 1047 },
			["Tamr|auberdine"] = { 1, 7, 96, 1047 },
			["Lazzinka|norushen"] = { 0, 5, 0, 827 },
			["Рыкай|flamegor"] = { 0, 5, -54, 1007 },
			["Hekpo|norushen"] = { 0, 3, 0, 1044 },
			["Deathlullaby|gehennas"] = { 0, 2, 0, 1043 },
			["Frannkytv|shekzeer"] = { 1, 0, 96, 827 },
			["Icantrap|shekzeer"] = { 1, 0, 96, 999 },
			["Inhale|hoptallus"] = { 0, 1, 0, 984 },
			["Sangore|auberdine"] = { 1, 0, 96, 1130 },
			["Screwella|firemaw"] = { 0, 1, 0, 827 },
		},
	},
}

