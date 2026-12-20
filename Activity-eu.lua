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
	built = 1797793221,
	builtText = "2026-12-20 02:00 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Vezir|shekzeer"] = { 3, 12, -43, 5 },
			["Rodnichek|shekzeer"] = { 3, 11, 9, 15 },
			["Alesant|shekzeer"] = { 4, 2, 34, 36 },
			["Fünfgizelp|everlook"] = { 4, 2, 72, 35 },
			["Srtx|shekzeer"] = { 4, 0, 21, 30 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Rodnichek|shekzeer"] = { 5, 12, 30, 15 },
			["Vezir|shekzeer"] = { 4, 12, -32, 5 },
			["Premanchan|everlook"] = { 5, 5, 47, 80 },
			["Zabir|everlook"] = { 5, 5, 22, 80 },
			["Alesant|shekzeer"] = { 6, 2, 74, 36 },
			["Fünfgizelp|everlook"] = { 5, 2, 94, 35 },
			["Jâckywhâcky|shekzeer"] = { 4, 0, 11, 119 },
			["Srtx|shekzeer"] = { 4, 0, 21, 30 },
			["Albatrowss|shekzeer"] = { 1, 2, -33, 152 },
			["Conservé|shekzeer"] = { 1, 0, 18, 167 },
			["Kream|shekzeer"] = { 1, 0, 12, 124 },
			["Ludiwig|shekzeer"] = { 0, 1, -3, 141 },
			["Luluberg|shekzeer"] = { 0, 1, -3, 141 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Rodnichek|shekzeer"] = { 5, 12, 30, 15 },
			["Vezir|shekzeer"] = { 4, 12, -32, 5 },
			["Alesant|shekzeer"] = { 9, 2, 99, 36 },
			["Fünfgizelp|everlook"] = { 7, 3, 117, 35 },
			["Premanchan|everlook"] = { 5, 5, 47, 80 },
			["Zabir|everlook"] = { 5, 5, 22, 80 },
			["Jâckywhâcky|shekzeer"] = { 4, 0, 11, 119 },
			["Srtx|shekzeer"] = { 4, 0, 21, 30 },
			["Albatrowss|shekzeer"] = { 1, 2, -33, 152 },
			["Набрудершафт|flamegor"] = { 0, 2, 0, 183 },
			["Conservé|shekzeer"] = { 1, 0, 18, 167 },
			["Kream|shekzeer"] = { 1, 0, 12, 124 },
			["Ludiwig|shekzeer"] = { 0, 1, -3, 141 },
			["Luluberg|shekzeer"] = { 0, 1, -3, 141 },
			["Чикинеса|flamegor"] = { 0, 1, 0, 189 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Rodnichek|shekzeer"] = { 5, 12, 30, 15 },
			["Vezir|shekzeer"] = { 4, 12, -32, 5 },
			["Alesant|shekzeer"] = { 9, 2, 99, 36 },
			["Fünfgizelp|everlook"] = { 7, 3, 117, 35 },
			["Premanchan|everlook"] = { 5, 5, 47, 80 },
			["Zabir|everlook"] = { 5, 5, 22, 80 },
			["Jâckywhâcky|shekzeer"] = { 4, 0, 11, 119 },
			["Srtx|shekzeer"] = { 4, 0, 21, 30 },
			["Albatrowss|shekzeer"] = { 1, 2, -33, 152 },
			["Набрудершафт|flamegor"] = { 0, 2, 0, 183 },
			["Conservé|shekzeer"] = { 1, 0, 18, 167 },
			["Kream|shekzeer"] = { 1, 0, 12, 124 },
			["Ludiwig|shekzeer"] = { 0, 1, -3, 141 },
			["Luluberg|shekzeer"] = { 0, 1, -3, 141 },
			["Чикинеса|flamegor"] = { 0, 1, 0, 189 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Lilrooster|shekzeer"] = { 14, 9, 14, 1186 },
			["Santanå|shekzeer"] = { 14, 9, 310, 1186 },
			["Rodnichek|shekzeer"] = { 5, 12, 30, 15 },
			["Vezir|shekzeer"] = { 4, 12, -32, 5 },
			["Alesant|shekzeer"] = { 10, 5, 76, 36 },
			["Karnex|shekzeer"] = { 5, 8, -43, 1006 },
			["Mythrugun|garalon"] = { 2, 9, -66, 1186 },
			["Tsukuyommi|garalon"] = { 2, 9, -66, 1187 },
			["Fünfgizelp|everlook"] = { 7, 3, 117, 35 },
			["Premanchan|everlook"] = { 5, 5, 47, 80 },
			["Zabir|everlook"] = { 5, 5, 22, 80 },
			["Keyoo|shekzeer"] = { 4, 3, 10, 1177 },
			["Derxibro|shekzeer"] = { 1, 5, -36, 1380 },
			["Injurieux|shekzeer"] = { 1, 5, -23, 1359 },
			["Cavitas|everlook"] = { 4, 0, 14, 1218 },
			["Jâckywhâcky|shekzeer"] = { 4, 0, 11, 119 },
			["Maestrø|shekzeer"] = { 4, 0, 28, 1404 },
			["Savexx|shekzeer"] = { 3, 1, 34, 1151 },
			["Sofear|everlook"] = { 3, 1, 34, 1184 },
			["Srtx|shekzeer"] = { 4, 0, 21, 30 },
			["ßonnießlue|shekzeer"] = { 4, 0, 25, 1406 },
			["Xuen|everlook"] = { 4, 0, 16, 1218 },
			["Albatrowss|shekzeer"] = { 1, 2, -33, 152 },
			["Tilirao|mirage-raceway"] = { 0, 3, 0, 1186 },
			["Clméns|auberdine"] = { 0, 2, -15, 1252 },
			["Frannkytv|shekzeer"] = { 2, 0, 17, 1317 },
			["Hc|shekzeer"] = { 2, 0, 18, 1324 },
			["Josax|mirage-raceway"] = { 0, 2, -21, 1246 },
			["Набрудершафт|flamegor"] = { 0, 2, 0, 183 },
			["Conservé|shekzeer"] = { 1, 0, 18, 167 },
			["Demachaux|everlook"] = { 0, 1, -6, 1186 },
			["Kream|shekzeer"] = { 1, 0, 12, 124 },
			["Ludiwig|shekzeer"] = { 0, 1, -3, 141 },
			["Luluberg|shekzeer"] = { 0, 1, -3, 141 },
			["Чикинеса|flamegor"] = { 0, 1, 0, 189 },
		},
	},
}

