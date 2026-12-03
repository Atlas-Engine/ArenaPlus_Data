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
	built = 1796306448,
	builtText = "2026-12-03 09:00 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Grumpyolbaby|shekzeer"] = { 2, 0, 8, 708 },
			["Hopedieslast|shekzeer"] = { 2, 0, 10, 708 },
			["Ryuuman|shekzeer"] = { 0, 2, 0, 708 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Прокнула|flamegor"] = { 1, 20, 22, 888 },
			["Шаманнутая|flamegor"] = { 1, 20, 23, 1068 },
			["Brazqrx|shekzeer"] = { 8, 8, -43, 978 },
			["Ithildrin|mirage-raceway"] = { 10, 4, 19, 1068 },
			["Marlk|shekzeer"] = { 7, 7, -11, 973 },
			["Froheostern|shekzeer"] = { 9, 2, 30, 888 },
			["Sugarbear|shekzeer"] = { 9, 2, 138, 888 },
			["Grumpyolbaby|shekzeer"] = { 8, 2, 36, 708 },
			["Huanita|shekzeer"] = { 5, 5, -12, 1067 },
			["Tackiella|shekzeer"] = { 5, 5, -12, 1067 },
			["Abdiwallahi|shekzeer"] = { 4, 5, 6, 888 },
			["Enjoybro|shekzeer"] = { 5, 3, 35, 1071 },
			["Heyblinkin|shekzeer"] = { 3, 5, 21, 846 },
			["Kream|shekzeer"] = { 2, 6, 14, 795 },
			["Rodnichek|shekzeer"] = { 6, 2, 50, 1167 },
			["Xpa|everlook"] = { 3, 5, -14, 845 },
			["Markò|shekzeer"] = { 6, 1, 125, 888 },
			["Ryuuman|shekzeer"] = { 2, 5, 10, 708 },
			["Sofear|everlook"] = { 4, 3, -1, 1117 },
			["Bakomba|shekzeer"] = { 5, 1, 20, 1100 },
			["Flárín|shekzeer"] = { 5, 1, 29, 1099 },
			["Cuckmycoocon|shekzeer"] = { 2, 2, 15, 1086 },
			["Triplepizza|shekzeer"] = { 2, 2, 8, 1086 },
			["Zok|shekzeer"] = { 3, 1, 14, 1119 },
			["Commitment|shekzeer"] = { 0, 3, -10, 896 },
			["Mwaniel|auberdine"] = { 0, 3, -12, 1023 },
			["Rainbôwrider|shekzeer"] = { 2, 1, 22, 988 },
			["Sumtinrother|shekzeer"] = { 2, 1, 22, 988 },
			["Triplecheese|shekzeer"] = { 1, 2, 6, 1057 },
			["Wasabî|auberdine"] = { 0, 3, -12, 1023 },
			["Hopedieslast|shekzeer"] = { 2, 0, 10, 708 },
			["Karnex|shekzeer"] = { 2, 0, 12, 888 },
			["Srtwhippa|everlook"] = { 2, 0, 16, 1019 },
			["ßlinkd|shekzeer"] = { 1, 1, -6, 1110 },
			["Tilirao|mirage-raceway"] = { 0, 2, -4, 888 },
			["Vrct|shekzeer"] = { 2, 0, 5, 979 },
			["Вполпинка|flamegor"] = { 0, 2, -24, 888 },
		},
	},
}

