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
	built = 1796554833,
	builtText = "2026-12-06 06:00 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[2] = {
			["Exhale|hoptallus"] = { 0, 1, 0, 18 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[2] = {
			["Exhale|hoptallus"] = { 0, 1, 0, 18 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[2] = {
			["Exhale|hoptallus"] = { 0, 1, 0, 18 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Biggestegoeu|shekzeer"] = { 13, 6, -29, 700 },
			["Yhwatch|shekzeer"] = { 13, 6, -18, 699 },
			["Madaurmada|shekzeer"] = { 8, 3, 60, 708 },
			["Abdiwallahi|shekzeer"] = { 2, 7, -9, 528 },
			["Deepshelter|shekzeer"] = { 7, 2, 65, 708 },
			["Lilrooster|shekzeer"] = { 2, 7, -23, 649 },
			["Frannkytv|shekzeer"] = { 3, 4, -6, 708 },
			["Kream|shekzeer"] = { 4, 3, 28, 562 },
			["Antitektonik|auberdine"] = { 3, 2, 17, 708 },
			["Twarlx|shekzeer"] = { 2, 2, -12, 680 },
			["Cavitas|everlook"] = { 3, 0, 15, 666 },
			["Cherryontop|shekzeer"] = { 3, 0, 29, 528 },
			["Jeffkaplan|shekzeer"] = { 3, 0, 68, 692 },
			["Luxzys|shekzeer"] = { 3, 0, 23, 681 },
			["Xuen|everlook"] = { 3, 0, 15, 667 },
			["Semiazas|shekzeer"] = { 1, 1, 1, 708 },
			["Gangshift|shekzeer"] = { 0, 1, 0, 528 },
			["Titangel|shekzeer"] = { 0, 1, -11, 708 },
		},
		[2] = {
			["Exhale|hoptallus"] = { 0, 1, 0, 18 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Ivonsa|garalon"] = { 17, 12, 5, 753 },
			["Biggestegoeu|shekzeer"] = { 18, 8, -33, 700 },
			["Yhwatch|shekzeer"] = { 18, 8, -17, 699 },
			["Kream|shekzeer"] = { 6, 15, 48, 562 },
			["Madaurmada|shekzeer"] = { 13, 7, 65, 708 },
			["Qwanya|shekzeer"] = { 14, 5, 171, 789 },
			["Frannkytv|shekzeer"] = { 7, 11, -29, 708 },
			["Brazqrx|shekzeer"] = { 8, 8, -22, 873 },
			["Bozzclqwnx|shekzeer"] = { 8, 5, 30, 756 },
			["Challedge|garalon"] = { 6, 7, 18, 729 },
			["Elimia|garalon"] = { 6, 7, 18, 726 },
			["Icantrap|shekzeer"] = { 2, 11, -43, 798 },
			["Вялыйхант|flamegor"] = { 5, 7, -22, 810 },
			["Heyblinkin|shekzeer"] = { 5, 5, 32, 874 },
			["Abdiwallahi|shekzeer"] = { 2, 7, -9, 528 },
			["Cõmbustz|shekzeer"] = { 4, 5, -3, 817 },
			["Conservé|shekzeer"] = { 4, 5, 8, 748 },
			["Deepshelter|shekzeer"] = { 7, 2, 65, 708 },
			["Lilrooster|shekzeer"] = { 2, 7, -23, 649 },
			["Rainbowrider|shekzeer"] = { 4, 5, -12, 816 },
			["Zabir|everlook"] = { 4, 5, -2, 747 },
			["Лилрой|flamegor"] = { 7, 2, 45, 762 },
			["Azrin|shekzeer"] = { 5, 2, 74, 954 },
			["Seera|shekzeer"] = { 3, 4, -1, 964 },
			["Angrycubanx|shekzeer"] = { 5, 1, 39, 1269 },
			["Antitektonik|auberdine"] = { 3, 2, 17, 708 },
			["Gitrdone|shekzeer"] = { 2, 3, -19, 774 },
			["Rainbowrïder|shekzeer"] = { 2, 3, -19, 774 },
			["Marlk|shekzeer"] = { 4, 0, 33, 919 },
			["Tenex|norushen"] = { 0, 4, -15, 834 },
			["Twarlx|shekzeer"] = { 2, 2, -12, 680 },
			["Cavitas|everlook"] = { 3, 0, 15, 666 },
			["Cherryontop|shekzeer"] = { 3, 0, 29, 528 },
			["Derxibro|shekzeer"] = { 3, 0, 3, 1156 },
			["Idontflinch|garalon"] = { 3, 0, 3, 1068 },
			["Jeffkaplan|shekzeer"] = { 3, 0, 68, 692 },
			["Luxzys|shekzeer"] = { 3, 0, 23, 681 },
			["Tastemydmg|shekzeer"] = { 0, 3, -3, 1142 },
			["Tyralíon|shekzeer"] = { 0, 3, -3, 1142 },
			["Xuen|everlook"] = { 3, 0, 15, 667 },
			["Цианидвектор|flamegor"] = { 1, 2, -4, 994 },
			["Commitment|shekzeer"] = { 1, 1, -8, 766 },
			["Enjoybro|shekzeer"] = { 0, 2, -20, 1398 },
			["Filmar|shekzeer"] = { 0, 2, 0, 888 },
			["Ginftw|shekzeer"] = { 2, 0, 27, 789 },
			["Rainbôwrider|shekzeer"] = { 1, 1, 5, 754 },
			["Semiazas|shekzeer"] = { 1, 1, 1, 708 },
			["Sumtinrother|shekzeer"] = { 1, 1, 5, 753 },
			["Gangshift|shekzeer"] = { 0, 1, 0, 528 },
			["Titangel|shekzeer"] = { 0, 1, -11, 708 },
		},
		[2] = {
			["Atamal|shekzeer"] = { 11, 1, 42, 1047 },
			["Golmash|shekzeer"] = { 11, 1, 85, 888 },
			["Melatonin|everlook"] = { 11, 1, 29, 1051 },
			["Ceendare|auberdine"] = { 2, 7, 192, 1107 },
			["Bulba|auberdine"] = { 1, 7, 96, 1107 },
			["Tamr|auberdine"] = { 1, 7, 96, 1107 },
			["Lazzinka|norushen"] = { 0, 5, 0, 888 },
			["Рыкай|flamegor"] = { 0, 5, -54, 1068 },
			["Hekpo|norushen"] = { 0, 3, 0, 1104 },
			["Deathlullaby|gehennas"] = { 0, 2, 0, 1104 },
			["Exhale|hoptallus"] = { 0, 1, 0, 18 },
			["Frannkytv|shekzeer"] = { 1, 0, 96, 888 },
			["Icantrap|shekzeer"] = { 1, 0, 96, 1059 },
			["Inhale|hoptallus"] = { 0, 1, 0, 1044 },
			["Sangore|auberdine"] = { 1, 0, 96, 1190 },
			["Screwella|firemaw"] = { 0, 1, 0, 888 },
		},
	},
}

