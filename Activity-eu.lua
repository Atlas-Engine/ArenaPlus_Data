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
	built = 1796270437,
	builtText = "2026-12-02 11:00 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Grumpyolbaby|shekzeer"] = { 2, 0, 8, 108 },
			["Hopedieslast|shekzeer"] = { 2, 0, 10, 108 },
			["Ryuuman|shekzeer"] = { 0, 2, 0, 108 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Froheostern|shekzeer"] = { 6, 2, 19, 288 },
			["Heyblinkin|shekzeer"] = { 3, 5, 21, 246 },
			["Kream|shekzeer"] = { 2, 6, 14, 195 },
			["Xpa|everlook"] = { 3, 5, -14, 245 },
			["Markò|shekzeer"] = { 6, 1, 125, 288 },
			["Ryuuman|shekzeer"] = { 2, 5, 10, 108 },
			["Sugarbear|shekzeer"] = { 6, 1, 93, 288 },
			["Abdiwallahi|shekzeer"] = { 1, 3, -16, 288 },
			["Прокнула|flamegor"] = { 0, 4, 0, 288 },
			["Commitment|shekzeer"] = { 0, 3, -10, 296 },
			["Grumpyolbaby|shekzeer"] = { 2, 0, 8, 108 },
			["Hopedieslast|shekzeer"] = { 2, 0, 10, 108 },
			["Karnex|shekzeer"] = { 2, 0, 12, 288 },
			["Tilirao|mirage-raceway"] = { 0, 2, -4, 288 },
			["Вполпинка|flamegor"] = { 0, 2, -24, 288 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Прокнула|flamegor"] = { 1, 20, 22, 288 },
			["Шаманнутая|flamegor"] = { 1, 20, 23, 468 },
			["Brazqrx|shekzeer"] = { 8, 8, -43, 378 },
			["Ithildrin|mirage-raceway"] = { 10, 4, 19, 468 },
			["Marlk|shekzeer"] = { 7, 7, -11, 372 },
			["Froheostern|shekzeer"] = { 9, 2, 30, 288 },
			["Sugarbear|shekzeer"] = { 9, 2, 138, 288 },
			["Grumpyolbaby|shekzeer"] = { 8, 2, 36, 108 },
			["Huanita|shekzeer"] = { 5, 5, -12, 467 },
			["Tackiella|shekzeer"] = { 5, 5, -12, 467 },
			["Abdiwallahi|shekzeer"] = { 4, 5, 6, 288 },
			["Enjoybro|shekzeer"] = { 5, 3, 35, 471 },
			["Heyblinkin|shekzeer"] = { 3, 5, 21, 246 },
			["Kream|shekzeer"] = { 2, 6, 14, 195 },
			["Rodnichek|shekzeer"] = { 6, 2, 50, 567 },
			["Xpa|everlook"] = { 3, 5, -14, 245 },
			["Markò|shekzeer"] = { 6, 1, 125, 288 },
			["Ryuuman|shekzeer"] = { 2, 5, 10, 108 },
			["Sofear|everlook"] = { 4, 3, -1, 516 },
			["Bakomba|shekzeer"] = { 5, 1, 20, 499 },
			["Flárín|shekzeer"] = { 5, 1, 29, 499 },
			["Cuckmycoocon|shekzeer"] = { 2, 2, 15, 486 },
			["Triplepizza|shekzeer"] = { 2, 2, 8, 486 },
			["Zok|shekzeer"] = { 3, 1, 14, 519 },
			["Commitment|shekzeer"] = { 0, 3, -10, 296 },
			["Mwaniel|auberdine"] = { 0, 3, -12, 423 },
			["Rainbôwrider|shekzeer"] = { 2, 1, 22, 388 },
			["Sumtinrother|shekzeer"] = { 2, 1, 22, 388 },
			["Triplecheese|shekzeer"] = { 1, 2, 6, 457 },
			["Wasabî|auberdine"] = { 0, 3, -12, 423 },
			["Hopedieslast|shekzeer"] = { 2, 0, 10, 108 },
			["Karnex|shekzeer"] = { 2, 0, 12, 288 },
			["Srtwhippa|everlook"] = { 2, 0, 16, 419 },
			["ßlinkd|shekzeer"] = { 1, 1, -6, 509 },
			["Tilirao|mirage-raceway"] = { 0, 2, -4, 288 },
			["Vrct|shekzeer"] = { 2, 0, 5, 379 },
			["Вполпинка|flamegor"] = { 0, 2, -24, 288 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Прокнула|flamegor"] = { 1, 20, 22, 288 },
			["Шаманнутая|flamegor"] = { 1, 20, 23, 468 },
			["Brazqrx|shekzeer"] = { 8, 8, -43, 378 },
			["Ithildrin|mirage-raceway"] = { 10, 4, 19, 468 },
			["Marlk|shekzeer"] = { 7, 7, -11, 372 },
			["Froheostern|shekzeer"] = { 9, 2, 30, 288 },
			["Sugarbear|shekzeer"] = { 9, 2, 138, 288 },
			["Grumpyolbaby|shekzeer"] = { 8, 2, 36, 108 },
			["Huanita|shekzeer"] = { 5, 5, -12, 467 },
			["Tackiella|shekzeer"] = { 5, 5, -12, 467 },
			["Abdiwallahi|shekzeer"] = { 4, 5, 6, 288 },
			["Enjoybro|shekzeer"] = { 5, 3, 35, 471 },
			["Heyblinkin|shekzeer"] = { 3, 5, 21, 246 },
			["Kream|shekzeer"] = { 2, 6, 14, 195 },
			["Rodnichek|shekzeer"] = { 6, 2, 50, 567 },
			["Xpa|everlook"] = { 3, 5, -14, 245 },
			["Markò|shekzeer"] = { 6, 1, 125, 288 },
			["Ryuuman|shekzeer"] = { 2, 5, 10, 108 },
			["Sofear|everlook"] = { 4, 3, -1, 516 },
			["Bakomba|shekzeer"] = { 5, 1, 20, 499 },
			["Flárín|shekzeer"] = { 5, 1, 29, 499 },
			["Cuckmycoocon|shekzeer"] = { 2, 2, 15, 486 },
			["Triplepizza|shekzeer"] = { 2, 2, 8, 486 },
			["Zok|shekzeer"] = { 3, 1, 14, 519 },
			["Commitment|shekzeer"] = { 0, 3, -10, 296 },
			["Mwaniel|auberdine"] = { 0, 3, -12, 423 },
			["Rainbôwrider|shekzeer"] = { 2, 1, 22, 388 },
			["Sumtinrother|shekzeer"] = { 2, 1, 22, 388 },
			["Triplecheese|shekzeer"] = { 1, 2, 6, 457 },
			["Wasabî|auberdine"] = { 0, 3, -12, 423 },
			["Hopedieslast|shekzeer"] = { 2, 0, 10, 108 },
			["Karnex|shekzeer"] = { 2, 0, 12, 288 },
			["Srtwhippa|everlook"] = { 2, 0, 16, 419 },
			["ßlinkd|shekzeer"] = { 1, 1, -6, 509 },
			["Tilirao|mirage-raceway"] = { 0, 2, -4, 288 },
			["Vrct|shekzeer"] = { 2, 0, 5, 379 },
			["Вполпинка|flamegor"] = { 0, 2, -24, 288 },
		},
	},
}

