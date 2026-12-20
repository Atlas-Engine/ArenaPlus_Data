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
	built = 1797789623,
	builtText = "2026-12-20 01:00 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Premanchan|everlook"] = { 5, 5, 47, 20 },
			["Zabir|everlook"] = { 5, 5, 22, 20 },
			["Jâckywhâcky|shekzeer"] = { 4, 0, 11, 59 },
			["Rodnichek|shekzeer"] = { 1, 1, 7, 46 },
			["Vezir|shekzeer"] = { 1, 0, 11, 46 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Premanchan|everlook"] = { 5, 5, 47, 20 },
			["Zabir|everlook"] = { 5, 5, 22, 20 },
			["Jâckywhâcky|shekzeer"] = { 4, 0, 11, 59 },
			["Albatrowss|shekzeer"] = { 1, 2, -33, 92 },
			["Rodnichek|shekzeer"] = { 2, 1, 21, 46 },
			["Alesant|shekzeer"] = { 2, 0, 40, 90 },
			["Набрудершафт|flamegor"] = { 0, 2, 0, 123 },
			["Conservé|shekzeer"] = { 1, 0, 18, 107 },
			["Fünfgizelp|everlook"] = { 1, 0, 22, 90 },
			["Kream|shekzeer"] = { 1, 0, 12, 64 },
			["Ludiwig|shekzeer"] = { 0, 1, -3, 81 },
			["Luluberg|shekzeer"] = { 0, 1, -3, 81 },
			["Vezir|shekzeer"] = { 1, 0, 11, 46 },
			["Чикинеса|flamegor"] = { 0, 1, 0, 129 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Premanchan|everlook"] = { 5, 5, 47, 20 },
			["Zabir|everlook"] = { 5, 5, 22, 20 },
			["Alesant|shekzeer"] = { 5, 0, 65, 90 },
			["Fünfgizelp|everlook"] = { 3, 1, 45, 90 },
			["Jâckywhâcky|shekzeer"] = { 4, 0, 11, 59 },
			["Albatrowss|shekzeer"] = { 1, 2, -33, 92 },
			["Rodnichek|shekzeer"] = { 2, 1, 21, 46 },
			["Набрудершафт|flamegor"] = { 0, 2, 0, 123 },
			["Conservé|shekzeer"] = { 1, 0, 18, 107 },
			["Kream|shekzeer"] = { 1, 0, 12, 64 },
			["Ludiwig|shekzeer"] = { 0, 1, -3, 81 },
			["Luluberg|shekzeer"] = { 0, 1, -3, 81 },
			["Vezir|shekzeer"] = { 1, 0, 11, 46 },
			["Чикинеса|flamegor"] = { 0, 1, 0, 129 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Premanchan|everlook"] = { 5, 5, 47, 20 },
			["Zabir|everlook"] = { 5, 5, 22, 20 },
			["Alesant|shekzeer"] = { 5, 0, 65, 90 },
			["Fünfgizelp|everlook"] = { 3, 1, 45, 90 },
			["Jâckywhâcky|shekzeer"] = { 4, 0, 11, 59 },
			["Albatrowss|shekzeer"] = { 1, 2, -33, 92 },
			["Rodnichek|shekzeer"] = { 2, 1, 21, 46 },
			["Набрудершафт|flamegor"] = { 0, 2, 0, 123 },
			["Conservé|shekzeer"] = { 1, 0, 18, 107 },
			["Kream|shekzeer"] = { 1, 0, 12, 64 },
			["Ludiwig|shekzeer"] = { 0, 1, -3, 81 },
			["Luluberg|shekzeer"] = { 0, 1, -3, 81 },
			["Vezir|shekzeer"] = { 1, 0, 11, 46 },
			["Чикинеса|flamegor"] = { 0, 1, 0, 129 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Lilrooster|shekzeer"] = { 14, 9, 14, 1126 },
			["Santanå|shekzeer"] = { 14, 9, 310, 1126 },
			["Karnex|shekzeer"] = { 5, 8, -43, 946 },
			["Mythrugun|garalon"] = { 2, 9, -66, 1126 },
			["Tsukuyommi|garalon"] = { 2, 9, -66, 1127 },
			["Premanchan|everlook"] = { 5, 5, 47, 20 },
			["Zabir|everlook"] = { 5, 5, 22, 20 },
			["Alesant|shekzeer"] = { 6, 3, 42, 90 },
			["Keyoo|shekzeer"] = { 4, 3, 10, 1117 },
			["Derxibro|shekzeer"] = { 1, 5, -36, 1320 },
			["Injurieux|shekzeer"] = { 1, 5, -23, 1299 },
			["Cavitas|everlook"] = { 4, 0, 14, 1158 },
			["Fünfgizelp|everlook"] = { 3, 1, 45, 90 },
			["Jâckywhâcky|shekzeer"] = { 4, 0, 11, 59 },
			["Maestrø|shekzeer"] = { 4, 0, 28, 1344 },
			["Savexx|shekzeer"] = { 3, 1, 34, 1091 },
			["Sofear|everlook"] = { 3, 1, 34, 1124 },
			["ßonnießlue|shekzeer"] = { 4, 0, 25, 1346 },
			["Xuen|everlook"] = { 4, 0, 16, 1158 },
			["Albatrowss|shekzeer"] = { 1, 2, -33, 92 },
			["Rodnichek|shekzeer"] = { 2, 1, 21, 46 },
			["Tilirao|mirage-raceway"] = { 0, 3, 0, 1126 },
			["Clméns|auberdine"] = { 0, 2, -15, 1192 },
			["Frannkytv|shekzeer"] = { 2, 0, 17, 1257 },
			["Hc|shekzeer"] = { 2, 0, 18, 1264 },
			["Josax|mirage-raceway"] = { 0, 2, -21, 1186 },
			["Набрудершафт|flamegor"] = { 0, 2, 0, 123 },
			["Conservé|shekzeer"] = { 1, 0, 18, 107 },
			["Demachaux|everlook"] = { 0, 1, -6, 1126 },
			["Kream|shekzeer"] = { 1, 0, 12, 64 },
			["Ludiwig|shekzeer"] = { 0, 1, -3, 81 },
			["Luluberg|shekzeer"] = { 0, 1, -3, 81 },
			["Vezir|shekzeer"] = { 1, 0, 11, 46 },
			["Чикинеса|flamegor"] = { 0, 1, 0, 129 },
		},
	},
}

