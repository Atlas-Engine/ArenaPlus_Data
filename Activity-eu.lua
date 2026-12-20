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
	built = 1797796825,
	builtText = "2026-12-20 03:00 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Rodnichek|shekzeer"] = { 4, 12, 16, 75 },
			["Vezir|shekzeer"] = { 4, 12, -32, 65 },
			["Premanchan|everlook"] = { 5, 5, 47, 140 },
			["Zabir|everlook"] = { 5, 5, 22, 140 },
			["Alesant|shekzeer"] = { 4, 2, 34, 96 },
			["Fünfgizelp|everlook"] = { 4, 2, 72, 95 },
			["Jâckywhâcky|shekzeer"] = { 4, 0, 11, 179 },
			["Srtx|shekzeer"] = { 4, 0, 21, 90 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Rodnichek|shekzeer"] = { 5, 12, 30, 75 },
			["Vezir|shekzeer"] = { 4, 12, -32, 65 },
			["Alesant|shekzeer"] = { 9, 2, 99, 96 },
			["Fünfgizelp|everlook"] = { 7, 3, 117, 95 },
			["Premanchan|everlook"] = { 5, 5, 47, 140 },
			["Zabir|everlook"] = { 5, 5, 22, 140 },
			["Jâckywhâcky|shekzeer"] = { 4, 0, 11, 179 },
			["Srtx|shekzeer"] = { 4, 0, 21, 90 },
			["Albatrowss|shekzeer"] = { 1, 2, -33, 212 },
			["Набрудершафт|flamegor"] = { 0, 2, 0, 243 },
			["Conservé|shekzeer"] = { 1, 0, 18, 227 },
			["Kream|shekzeer"] = { 1, 0, 12, 184 },
			["Ludiwig|shekzeer"] = { 0, 1, -3, 201 },
			["Luluberg|shekzeer"] = { 0, 1, -3, 201 },
			["Чикинеса|flamegor"] = { 0, 1, 0, 249 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Rodnichek|shekzeer"] = { 5, 12, 30, 75 },
			["Vezir|shekzeer"] = { 4, 12, -32, 65 },
			["Alesant|shekzeer"] = { 9, 2, 99, 96 },
			["Fünfgizelp|everlook"] = { 7, 3, 117, 95 },
			["Premanchan|everlook"] = { 5, 5, 47, 140 },
			["Zabir|everlook"] = { 5, 5, 22, 140 },
			["Jâckywhâcky|shekzeer"] = { 4, 0, 11, 179 },
			["Srtx|shekzeer"] = { 4, 0, 21, 90 },
			["Albatrowss|shekzeer"] = { 1, 2, -33, 212 },
			["Набрудершафт|flamegor"] = { 0, 2, 0, 243 },
			["Conservé|shekzeer"] = { 1, 0, 18, 227 },
			["Kream|shekzeer"] = { 1, 0, 12, 184 },
			["Ludiwig|shekzeer"] = { 0, 1, -3, 201 },
			["Luluberg|shekzeer"] = { 0, 1, -3, 201 },
			["Чикинеса|flamegor"] = { 0, 1, 0, 249 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Lilrooster|shekzeer"] = { 14, 9, 14, 1246 },
			["Santanå|shekzeer"] = { 14, 9, 310, 1246 },
			["Rodnichek|shekzeer"] = { 5, 12, 30, 75 },
			["Vezir|shekzeer"] = { 4, 12, -32, 65 },
			["Alesant|shekzeer"] = { 10, 5, 76, 96 },
			["Karnex|shekzeer"] = { 5, 8, -43, 1066 },
			["Mythrugun|garalon"] = { 2, 9, -66, 1246 },
			["Tsukuyommi|garalon"] = { 2, 9, -66, 1247 },
			["Fünfgizelp|everlook"] = { 7, 3, 117, 95 },
			["Premanchan|everlook"] = { 5, 5, 47, 140 },
			["Zabir|everlook"] = { 5, 5, 22, 140 },
			["Keyoo|shekzeer"] = { 4, 3, 10, 1237 },
			["Injurieux|shekzeer"] = { 1, 5, -23, 1419 },
			["Cavitas|everlook"] = { 4, 0, 14, 1278 },
			["Jâckywhâcky|shekzeer"] = { 4, 0, 11, 179 },
			["Savexx|shekzeer"] = { 3, 1, 34, 1211 },
			["Sofear|everlook"] = { 3, 1, 34, 1244 },
			["Srtx|shekzeer"] = { 4, 0, 21, 90 },
			["Xuen|everlook"] = { 4, 0, 16, 1278 },
			["Albatrowss|shekzeer"] = { 1, 2, -33, 212 },
			["Tilirao|mirage-raceway"] = { 0, 3, 0, 1246 },
			["Clméns|auberdine"] = { 0, 2, -15, 1312 },
			["Frannkytv|shekzeer"] = { 2, 0, 17, 1378 },
			["Hc|shekzeer"] = { 2, 0, 18, 1384 },
			["Josax|mirage-raceway"] = { 0, 2, -21, 1306 },
			["Набрудершафт|flamegor"] = { 0, 2, 0, 243 },
			["Conservé|shekzeer"] = { 1, 0, 18, 227 },
			["Demachaux|everlook"] = { 0, 1, -6, 1246 },
			["Kream|shekzeer"] = { 1, 0, 12, 184 },
			["Ludiwig|shekzeer"] = { 0, 1, -3, 201 },
			["Luluberg|shekzeer"] = { 0, 1, -3, 201 },
			["Чикинеса|flamegor"] = { 0, 1, 0, 249 },
		},
	},
}

