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
	built = 1796310027,
	builtText = "2026-12-03 10:00 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
	},
	[12] = {  -- the last 12 hour(s)
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Прокнула|flamegor"] = { 1, 20, 22, 947 },
			["Шаманнутая|flamegor"] = { 1, 20, 23, 1127 },
			["Brazqrx|shekzeer"] = { 8, 8, -43, 1038 },
			["Ithildrin|mirage-raceway"] = { 10, 4, 19, 1127 },
			["Marlk|shekzeer"] = { 7, 7, -11, 1032 },
			["Froheostern|shekzeer"] = { 9, 2, 30, 947 },
			["Sugarbear|shekzeer"] = { 9, 2, 138, 947 },
			["Grumpyolbaby|shekzeer"] = { 8, 2, 36, 767 },
			["Huanita|shekzeer"] = { 5, 5, -12, 1127 },
			["Tackiella|shekzeer"] = { 5, 5, -12, 1127 },
			["Abdiwallahi|shekzeer"] = { 4, 5, 6, 947 },
			["Enjoybro|shekzeer"] = { 5, 3, 35, 1131 },
			["Heyblinkin|shekzeer"] = { 3, 5, 21, 906 },
			["Kream|shekzeer"] = { 2, 6, 14, 855 },
			["Rodnichek|shekzeer"] = { 6, 2, 50, 1227 },
			["Xpa|everlook"] = { 3, 5, -14, 905 },
			["Markò|shekzeer"] = { 6, 1, 125, 947 },
			["Ryuuman|shekzeer"] = { 2, 5, 10, 767 },
			["Sofear|everlook"] = { 4, 3, -1, 1176 },
			["Bakomba|shekzeer"] = { 5, 1, 20, 1159 },
			["Flárín|shekzeer"] = { 5, 1, 29, 1158 },
			["Cuckmycoocon|shekzeer"] = { 2, 2, 15, 1146 },
			["Triplepizza|shekzeer"] = { 2, 2, 8, 1145 },
			["Zok|shekzeer"] = { 3, 1, 14, 1179 },
			["Commitment|shekzeer"] = { 0, 3, -10, 956 },
			["Mwaniel|auberdine"] = { 0, 3, -12, 1083 },
			["Rainbôwrider|shekzeer"] = { 2, 1, 22, 1048 },
			["Sumtinrother|shekzeer"] = { 2, 1, 22, 1047 },
			["Triplecheese|shekzeer"] = { 1, 2, 6, 1117 },
			["Wasabî|auberdine"] = { 0, 3, -12, 1083 },
			["Hopedieslast|shekzeer"] = { 2, 0, 10, 767 },
			["Karnex|shekzeer"] = { 2, 0, 12, 947 },
			["Srtwhippa|everlook"] = { 2, 0, 16, 1079 },
			["ßlinkd|shekzeer"] = { 1, 1, -6, 1169 },
			["Tilirao|mirage-raceway"] = { 0, 2, -4, 947 },
			["Vrct|shekzeer"] = { 2, 0, 5, 1038 },
			["Вполпинка|flamegor"] = { 0, 2, -24, 947 },
		},
	},
}

