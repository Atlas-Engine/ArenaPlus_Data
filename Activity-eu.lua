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
	built = 1796299223,
	builtText = "2026-12-03 07:00 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Kream|shekzeer"] = { 0, 4, 0, 675 },
			["Grumpyolbaby|shekzeer"] = { 2, 0, 8, 587 },
			["Hopedieslast|shekzeer"] = { 2, 0, 10, 587 },
			["Ryuuman|shekzeer"] = { 0, 2, 0, 587 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Прокнула|flamegor"] = { 1, 20, 22, 767 },
			["Шаманнутая|flamegor"] = { 1, 20, 23, 947 },
			["Brazqrx|shekzeer"] = { 8, 8, -43, 858 },
			["Ithildrin|mirage-raceway"] = { 10, 4, 19, 947 },
			["Marlk|shekzeer"] = { 7, 7, -11, 852 },
			["Froheostern|shekzeer"] = { 9, 2, 30, 767 },
			["Sugarbear|shekzeer"] = { 9, 2, 138, 767 },
			["Grumpyolbaby|shekzeer"] = { 8, 2, 36, 587 },
			["Huanita|shekzeer"] = { 5, 5, -12, 947 },
			["Tackiella|shekzeer"] = { 5, 5, -12, 947 },
			["Abdiwallahi|shekzeer"] = { 4, 5, 6, 767 },
			["Enjoybro|shekzeer"] = { 5, 3, 35, 950 },
			["Heyblinkin|shekzeer"] = { 3, 5, 21, 726 },
			["Kream|shekzeer"] = { 2, 6, 14, 675 },
			["Rodnichek|shekzeer"] = { 6, 2, 50, 1047 },
			["Xpa|everlook"] = { 3, 5, -14, 725 },
			["Markò|shekzeer"] = { 6, 1, 125, 767 },
			["Ryuuman|shekzeer"] = { 2, 5, 10, 587 },
			["Sofear|everlook"] = { 4, 3, -1, 996 },
			["Bakomba|shekzeer"] = { 5, 1, 20, 979 },
			["Flárín|shekzeer"] = { 5, 1, 29, 978 },
			["Cuckmycoocon|shekzeer"] = { 2, 2, 15, 966 },
			["Triplepizza|shekzeer"] = { 2, 2, 8, 965 },
			["Zok|shekzeer"] = { 3, 1, 14, 999 },
			["Commitment|shekzeer"] = { 0, 3, -10, 776 },
			["Mwaniel|auberdine"] = { 0, 3, -12, 903 },
			["Rainbôwrider|shekzeer"] = { 2, 1, 22, 868 },
			["Sumtinrother|shekzeer"] = { 2, 1, 22, 867 },
			["Triplecheese|shekzeer"] = { 1, 2, 6, 937 },
			["Wasabî|auberdine"] = { 0, 3, -12, 903 },
			["Hopedieslast|shekzeer"] = { 2, 0, 10, 587 },
			["Karnex|shekzeer"] = { 2, 0, 12, 767 },
			["Srtwhippa|everlook"] = { 2, 0, 16, 899 },
			["ßlinkd|shekzeer"] = { 1, 1, -6, 989 },
			["Tilirao|mirage-raceway"] = { 0, 2, -4, 767 },
			["Vrct|shekzeer"] = { 2, 0, 5, 858 },
			["Вполпинка|flamegor"] = { 0, 2, -24, 767 },
		},
	},
}

