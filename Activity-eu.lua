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
	built = 1796274046,
	builtText = "2026-12-03 12:00 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Grumpyolbaby|shekzeer"] = { 2, 0, 8, 168 },
			["Hopedieslast|shekzeer"] = { 2, 0, 10, 168 },
			["Ryuuman|shekzeer"] = { 0, 2, 0, 168 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Froheostern|shekzeer"] = { 6, 2, 19, 348 },
			["Heyblinkin|shekzeer"] = { 3, 5, 21, 306 },
			["Kream|shekzeer"] = { 2, 6, 14, 255 },
			["Xpa|everlook"] = { 3, 5, -14, 305 },
			["Markò|shekzeer"] = { 6, 1, 125, 348 },
			["Ryuuman|shekzeer"] = { 2, 5, 10, 168 },
			["Sugarbear|shekzeer"] = { 6, 1, 93, 348 },
			["Abdiwallahi|shekzeer"] = { 1, 3, -16, 348 },
			["Прокнула|flamegor"] = { 0, 4, 0, 348 },
			["Commitment|shekzeer"] = { 0, 3, -10, 356 },
			["Grumpyolbaby|shekzeer"] = { 2, 0, 8, 168 },
			["Hopedieslast|shekzeer"] = { 2, 0, 10, 168 },
			["Karnex|shekzeer"] = { 2, 0, 12, 348 },
			["Tilirao|mirage-raceway"] = { 0, 2, -4, 348 },
			["Вполпинка|flamegor"] = { 0, 2, -24, 348 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Прокнула|flamegor"] = { 1, 20, 22, 348 },
			["Шаманнутая|flamegor"] = { 1, 20, 23, 528 },
			["Brazqrx|shekzeer"] = { 8, 8, -43, 438 },
			["Ithildrin|mirage-raceway"] = { 10, 4, 19, 528 },
			["Marlk|shekzeer"] = { 7, 7, -11, 433 },
			["Froheostern|shekzeer"] = { 9, 2, 30, 348 },
			["Sugarbear|shekzeer"] = { 9, 2, 138, 348 },
			["Grumpyolbaby|shekzeer"] = { 8, 2, 36, 168 },
			["Huanita|shekzeer"] = { 5, 5, -12, 527 },
			["Tackiella|shekzeer"] = { 5, 5, -12, 527 },
			["Abdiwallahi|shekzeer"] = { 4, 5, 6, 348 },
			["Enjoybro|shekzeer"] = { 5, 3, 35, 531 },
			["Heyblinkin|shekzeer"] = { 3, 5, 21, 306 },
			["Kream|shekzeer"] = { 2, 6, 14, 255 },
			["Rodnichek|shekzeer"] = { 6, 2, 50, 627 },
			["Xpa|everlook"] = { 3, 5, -14, 305 },
			["Markò|shekzeer"] = { 6, 1, 125, 348 },
			["Ryuuman|shekzeer"] = { 2, 5, 10, 168 },
			["Sofear|everlook"] = { 4, 3, -1, 576 },
			["Bakomba|shekzeer"] = { 5, 1, 20, 560 },
			["Flárín|shekzeer"] = { 5, 1, 29, 559 },
			["Cuckmycoocon|shekzeer"] = { 2, 2, 15, 546 },
			["Triplepizza|shekzeer"] = { 2, 2, 8, 546 },
			["Zok|shekzeer"] = { 3, 1, 14, 579 },
			["Commitment|shekzeer"] = { 0, 3, -10, 356 },
			["Mwaniel|auberdine"] = { 0, 3, -12, 483 },
			["Rainbôwrider|shekzeer"] = { 2, 1, 22, 448 },
			["Sumtinrother|shekzeer"] = { 2, 1, 22, 448 },
			["Triplecheese|shekzeer"] = { 1, 2, 6, 517 },
			["Wasabî|auberdine"] = { 0, 3, -12, 483 },
			["Hopedieslast|shekzeer"] = { 2, 0, 10, 168 },
			["Karnex|shekzeer"] = { 2, 0, 12, 348 },
			["Srtwhippa|everlook"] = { 2, 0, 16, 479 },
			["ßlinkd|shekzeer"] = { 1, 1, -6, 569 },
			["Tilirao|mirage-raceway"] = { 0, 2, -4, 348 },
			["Vrct|shekzeer"] = { 2, 0, 5, 439 },
			["Вполпинка|flamegor"] = { 0, 2, -24, 348 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Прокнула|flamegor"] = { 1, 20, 22, 348 },
			["Шаманнутая|flamegor"] = { 1, 20, 23, 528 },
			["Brazqrx|shekzeer"] = { 8, 8, -43, 438 },
			["Ithildrin|mirage-raceway"] = { 10, 4, 19, 528 },
			["Marlk|shekzeer"] = { 7, 7, -11, 433 },
			["Froheostern|shekzeer"] = { 9, 2, 30, 348 },
			["Sugarbear|shekzeer"] = { 9, 2, 138, 348 },
			["Grumpyolbaby|shekzeer"] = { 8, 2, 36, 168 },
			["Huanita|shekzeer"] = { 5, 5, -12, 527 },
			["Tackiella|shekzeer"] = { 5, 5, -12, 527 },
			["Abdiwallahi|shekzeer"] = { 4, 5, 6, 348 },
			["Enjoybro|shekzeer"] = { 5, 3, 35, 531 },
			["Heyblinkin|shekzeer"] = { 3, 5, 21, 306 },
			["Kream|shekzeer"] = { 2, 6, 14, 255 },
			["Rodnichek|shekzeer"] = { 6, 2, 50, 627 },
			["Xpa|everlook"] = { 3, 5, -14, 305 },
			["Markò|shekzeer"] = { 6, 1, 125, 348 },
			["Ryuuman|shekzeer"] = { 2, 5, 10, 168 },
			["Sofear|everlook"] = { 4, 3, -1, 576 },
			["Bakomba|shekzeer"] = { 5, 1, 20, 560 },
			["Flárín|shekzeer"] = { 5, 1, 29, 559 },
			["Cuckmycoocon|shekzeer"] = { 2, 2, 15, 546 },
			["Triplepizza|shekzeer"] = { 2, 2, 8, 546 },
			["Zok|shekzeer"] = { 3, 1, 14, 579 },
			["Commitment|shekzeer"] = { 0, 3, -10, 356 },
			["Mwaniel|auberdine"] = { 0, 3, -12, 483 },
			["Rainbôwrider|shekzeer"] = { 2, 1, 22, 448 },
			["Sumtinrother|shekzeer"] = { 2, 1, 22, 448 },
			["Triplecheese|shekzeer"] = { 1, 2, 6, 517 },
			["Wasabî|auberdine"] = { 0, 3, -12, 483 },
			["Hopedieslast|shekzeer"] = { 2, 0, 10, 168 },
			["Karnex|shekzeer"] = { 2, 0, 12, 348 },
			["Srtwhippa|everlook"] = { 2, 0, 16, 479 },
			["ßlinkd|shekzeer"] = { 1, 1, -6, 569 },
			["Tilirao|mirage-raceway"] = { 0, 2, -4, 348 },
			["Vrct|shekzeer"] = { 2, 0, 5, 439 },
			["Вполпинка|flamegor"] = { 0, 2, -24, 348 },
		},
	},
}

