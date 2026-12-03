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
	built = 1796263241,
	builtText = "2026-12-02 09:00 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Froheostern|shekzeer"] = { 6, 2, 19, 168 },
			["Heyblinkin|shekzeer"] = { 3, 5, 21, 126 },
			["Kream|shekzeer"] = { 2, 6, 14, 75 },
			["Xpa|everlook"] = { 3, 5, -14, 125 },
			["Markò|shekzeer"] = { 6, 1, 125, 168 },
			["Sugarbear|shekzeer"] = { 6, 1, 93, 168 },
			["Ryuuman|shekzeer"] = { 2, 3, 10, 168 },
			["Abdiwallahi|shekzeer"] = { 1, 3, -16, 168 },
			["Прокнула|flamegor"] = { 0, 4, 0, 168 },
			["Commitment|shekzeer"] = { 0, 3, -10, 176 },
			["Karnex|shekzeer"] = { 2, 0, 12, 168 },
			["Tilirao|mirage-raceway"] = { 0, 2, -4, 168 },
			["Вполпинка|flamegor"] = { 0, 2, -24, 168 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Прокнула|flamegor"] = { 1, 20, 22, 168 },
			["Шаманнутая|flamegor"] = { 1, 20, 23, 348 },
			["Brazqrx|shekzeer"] = { 7, 7, -36, 258 },
			["Marlk|shekzeer"] = { 7, 7, -11, 252 },
			["Huanita|shekzeer"] = { 5, 5, -12, 347 },
			["Ithildrin|mirage-raceway"] = { 6, 4, -1, 348 },
			["Tackiella|shekzeer"] = { 5, 5, -12, 347 },
			["Abdiwallahi|shekzeer"] = { 4, 5, 6, 168 },
			["Froheostern|shekzeer"] = { 6, 2, 19, 168 },
			["Grumpyolbaby|shekzeer"] = { 6, 2, 28, 348 },
			["Heyblinkin|shekzeer"] = { 3, 5, 21, 126 },
			["Kream|shekzeer"] = { 2, 6, 14, 75 },
			["Sugarbear|shekzeer"] = { 6, 2, 93, 168 },
			["Xpa|everlook"] = { 3, 5, -14, 125 },
			["Markò|shekzeer"] = { 6, 1, 125, 168 },
			["Ryuuman|shekzeer"] = { 2, 3, 10, 168 },
			["Commitment|shekzeer"] = { 0, 3, -10, 176 },
			["Mwaniel|auberdine"] = { 0, 3, -12, 303 },
			["Rainbôwrider|shekzeer"] = { 2, 1, 22, 268 },
			["Sumtinrother|shekzeer"] = { 2, 1, 22, 268 },
			["Triplecheese|shekzeer"] = { 1, 2, 6, 337 },
			["Wasabî|auberdine"] = { 0, 3, -12, 303 },
			["Karnex|shekzeer"] = { 2, 0, 12, 168 },
			["Srtwhippa|everlook"] = { 2, 0, 16, 299 },
			["Tilirao|mirage-raceway"] = { 0, 2, -4, 168 },
			["Vrct|shekzeer"] = { 2, 0, 5, 259 },
			["Вполпинка|flamegor"] = { 0, 2, -24, 168 },
			["Enjoybro|shekzeer"] = { 1, 0, 16, 351 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Прокнула|flamegor"] = { 1, 20, 22, 168 },
			["Шаманнутая|flamegor"] = { 1, 20, 23, 348 },
			["Brazqrx|shekzeer"] = { 8, 8, -43, 258 },
			["Ithildrin|mirage-raceway"] = { 10, 4, 19, 348 },
			["Marlk|shekzeer"] = { 7, 7, -11, 252 },
			["Froheostern|shekzeer"] = { 9, 2, 30, 168 },
			["Sugarbear|shekzeer"] = { 9, 2, 138, 168 },
			["Huanita|shekzeer"] = { 5, 5, -12, 347 },
			["Tackiella|shekzeer"] = { 5, 5, -12, 347 },
			["Abdiwallahi|shekzeer"] = { 4, 5, 6, 168 },
			["Enjoybro|shekzeer"] = { 5, 3, 35, 351 },
			["Grumpyolbaby|shekzeer"] = { 6, 2, 28, 348 },
			["Heyblinkin|shekzeer"] = { 3, 5, 21, 126 },
			["Kream|shekzeer"] = { 2, 6, 14, 75 },
			["Rodnichek|shekzeer"] = { 6, 2, 50, 447 },
			["Xpa|everlook"] = { 3, 5, -14, 125 },
			["Markò|shekzeer"] = { 6, 1, 125, 168 },
			["Sofear|everlook"] = { 4, 3, -1, 396 },
			["Bakomba|shekzeer"] = { 5, 1, 20, 380 },
			["Flárín|shekzeer"] = { 5, 1, 29, 379 },
			["Ryuuman|shekzeer"] = { 2, 3, 10, 168 },
			["Cuckmycoocon|shekzeer"] = { 2, 2, 15, 366 },
			["Triplepizza|shekzeer"] = { 2, 2, 8, 366 },
			["Zok|shekzeer"] = { 3, 1, 14, 399 },
			["Commitment|shekzeer"] = { 0, 3, -10, 176 },
			["Mwaniel|auberdine"] = { 0, 3, -12, 303 },
			["Rainbôwrider|shekzeer"] = { 2, 1, 22, 268 },
			["Sumtinrother|shekzeer"] = { 2, 1, 22, 268 },
			["Triplecheese|shekzeer"] = { 1, 2, 6, 337 },
			["Wasabî|auberdine"] = { 0, 3, -12, 303 },
			["Karnex|shekzeer"] = { 2, 0, 12, 168 },
			["Srtwhippa|everlook"] = { 2, 0, 16, 299 },
			["ßlinkd|shekzeer"] = { 1, 1, -6, 389 },
			["Tilirao|mirage-raceway"] = { 0, 2, -4, 168 },
			["Vrct|shekzeer"] = { 2, 0, 5, 259 },
			["Вполпинка|flamegor"] = { 0, 2, -24, 168 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Прокнула|flamegor"] = { 1, 20, 22, 168 },
			["Шаманнутая|flamegor"] = { 1, 20, 23, 348 },
			["Ithildrin|mirage-raceway"] = { 12, 7, 17, 348 },
			["Brazqrx|shekzeer"] = { 8, 8, -43, 258 },
			["Marlk|shekzeer"] = { 7, 7, -11, 252 },
			["Grumpyolbaby|shekzeer"] = { 10, 3, 47, 348 },
			["Froheostern|shekzeer"] = { 9, 2, 30, 168 },
			["Sugarbear|shekzeer"] = { 9, 2, 138, 168 },
			["Huanita|shekzeer"] = { 5, 5, -12, 347 },
			["Tackiella|shekzeer"] = { 5, 5, -12, 347 },
			["Abdiwallahi|shekzeer"] = { 4, 5, 6, 168 },
			["Enjoybro|shekzeer"] = { 5, 3, 35, 351 },
			["Heyblinkin|shekzeer"] = { 3, 5, 21, 126 },
			["Kream|shekzeer"] = { 2, 6, 14, 75 },
			["Rodnichek|shekzeer"] = { 6, 2, 50, 447 },
			["Xpa|everlook"] = { 3, 5, -14, 125 },
			["Markò|shekzeer"] = { 6, 1, 125, 168 },
			["Sofear|everlook"] = { 4, 3, -1, 396 },
			["Bakomba|shekzeer"] = { 5, 1, 20, 380 },
			["Flárín|shekzeer"] = { 5, 1, 29, 379 },
			["Hopedieslast|shekzeer"] = { 4, 1, 30, 1428 },
			["Ryuuman|shekzeer"] = { 2, 3, 10, 168 },
			["Cuckmycoocon|shekzeer"] = { 2, 2, 15, 366 },
			["Tilirao|mirage-raceway"] = { 0, 4, -7, 168 },
			["Triplepizza|shekzeer"] = { 2, 2, 8, 366 },
			["Zok|shekzeer"] = { 3, 1, 14, 399 },
			["Commitment|shekzeer"] = { 0, 3, -10, 176 },
			["Mwaniel|auberdine"] = { 0, 3, -12, 303 },
			["Rainbôwrider|shekzeer"] = { 2, 1, 22, 268 },
			["Sumtinrother|shekzeer"] = { 2, 1, 22, 268 },
			["Triplecheese|shekzeer"] = { 1, 2, 6, 337 },
			["Wasabî|auberdine"] = { 0, 3, -12, 303 },
			["Karnex|shekzeer"] = { 2, 0, 12, 168 },
			["Srtwhippa|everlook"] = { 2, 0, 16, 299 },
			["ßlinkd|shekzeer"] = { 1, 1, -6, 389 },
			["Vrct|shekzeer"] = { 2, 0, 5, 259 },
			["Вполпинка|flamegor"] = { 0, 2, -24, 168 },
		},
	},
}

