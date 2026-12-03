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
	built = 1796266839,
	builtText = "2026-12-02 10:00 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Grumpyolbaby|shekzeer"] = { 2, 0, 8, 48 },
			["Hopedieslast|shekzeer"] = { 2, 0, 10, 48 },
			["Ryuuman|shekzeer"] = { 0, 2, 0, 48 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Kream|shekzeer"] = { 0, 4, 0, 135 },
			["Grumpyolbaby|shekzeer"] = { 2, 0, 8, 48 },
			["Hopedieslast|shekzeer"] = { 2, 0, 10, 48 },
			["Ryuuman|shekzeer"] = { 0, 2, 0, 48 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Brazqrx|shekzeer"] = { 6, 6, -26, 318 },
			["Marlk|shekzeer"] = { 6, 6, -6, 312 },
			["Froheostern|shekzeer"] = { 6, 2, 19, 228 },
			["Heyblinkin|shekzeer"] = { 3, 5, 21, 186 },
			["Kream|shekzeer"] = { 2, 6, 14, 135 },
			["Sugarbear|shekzeer"] = { 6, 2, 93, 228 },
			["Xpa|everlook"] = { 3, 5, -14, 185 },
			["Markò|shekzeer"] = { 6, 1, 125, 228 },
			["Ryuuman|shekzeer"] = { 2, 5, 10, 48 },
			["Abdiwallahi|shekzeer"] = { 1, 3, -16, 228 },
			["Прокнула|flamegor"] = { 0, 4, 0, 228 },
			["Commitment|shekzeer"] = { 0, 3, -10, 236 },
			["Rainbôwrider|shekzeer"] = { 2, 1, 22, 328 },
			["Sumtinrother|shekzeer"] = { 2, 1, 22, 328 },
			["Grumpyolbaby|shekzeer"] = { 2, 0, 8, 48 },
			["Hopedieslast|shekzeer"] = { 2, 0, 10, 48 },
			["Karnex|shekzeer"] = { 2, 0, 12, 228 },
			["Srtwhippa|everlook"] = { 2, 0, 16, 359 },
			["Tilirao|mirage-raceway"] = { 0, 2, -4, 228 },
			["Vrct|shekzeer"] = { 2, 0, 5, 319 },
			["Вполпинка|flamegor"] = { 0, 2, -24, 228 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Прокнула|flamegor"] = { 1, 20, 22, 228 },
			["Шаманнутая|flamegor"] = { 1, 20, 23, 408 },
			["Brazqrx|shekzeer"] = { 8, 8, -43, 318 },
			["Ithildrin|mirage-raceway"] = { 10, 4, 19, 408 },
			["Marlk|shekzeer"] = { 7, 7, -11, 312 },
			["Froheostern|shekzeer"] = { 9, 2, 30, 228 },
			["Sugarbear|shekzeer"] = { 9, 2, 138, 228 },
			["Grumpyolbaby|shekzeer"] = { 8, 2, 36, 48 },
			["Huanita|shekzeer"] = { 5, 5, -12, 407 },
			["Tackiella|shekzeer"] = { 5, 5, -12, 407 },
			["Abdiwallahi|shekzeer"] = { 4, 5, 6, 228 },
			["Enjoybro|shekzeer"] = { 5, 3, 35, 411 },
			["Heyblinkin|shekzeer"] = { 3, 5, 21, 186 },
			["Kream|shekzeer"] = { 2, 6, 14, 135 },
			["Rodnichek|shekzeer"] = { 6, 2, 50, 507 },
			["Xpa|everlook"] = { 3, 5, -14, 185 },
			["Markò|shekzeer"] = { 6, 1, 125, 228 },
			["Ryuuman|shekzeer"] = { 2, 5, 10, 48 },
			["Sofear|everlook"] = { 4, 3, -1, 456 },
			["Bakomba|shekzeer"] = { 5, 1, 20, 440 },
			["Flárín|shekzeer"] = { 5, 1, 29, 439 },
			["Cuckmycoocon|shekzeer"] = { 2, 2, 15, 426 },
			["Triplepizza|shekzeer"] = { 2, 2, 8, 426 },
			["Zok|shekzeer"] = { 3, 1, 14, 459 },
			["Commitment|shekzeer"] = { 0, 3, -10, 236 },
			["Mwaniel|auberdine"] = { 0, 3, -12, 363 },
			["Rainbôwrider|shekzeer"] = { 2, 1, 22, 328 },
			["Sumtinrother|shekzeer"] = { 2, 1, 22, 328 },
			["Triplecheese|shekzeer"] = { 1, 2, 6, 397 },
			["Wasabî|auberdine"] = { 0, 3, -12, 363 },
			["Hopedieslast|shekzeer"] = { 2, 0, 10, 48 },
			["Karnex|shekzeer"] = { 2, 0, 12, 228 },
			["Srtwhippa|everlook"] = { 2, 0, 16, 359 },
			["ßlinkd|shekzeer"] = { 1, 1, -6, 449 },
			["Tilirao|mirage-raceway"] = { 0, 2, -4, 228 },
			["Vrct|shekzeer"] = { 2, 0, 5, 319 },
			["Вполпинка|flamegor"] = { 0, 2, -24, 228 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Прокнула|flamegor"] = { 1, 20, 22, 228 },
			["Шаманнутая|flamegor"] = { 1, 20, 23, 408 },
			["Brazqrx|shekzeer"] = { 8, 8, -43, 318 },
			["Ithildrin|mirage-raceway"] = { 10, 4, 19, 408 },
			["Marlk|shekzeer"] = { 7, 7, -11, 312 },
			["Froheostern|shekzeer"] = { 9, 2, 30, 228 },
			["Sugarbear|shekzeer"] = { 9, 2, 138, 228 },
			["Grumpyolbaby|shekzeer"] = { 8, 2, 36, 48 },
			["Huanita|shekzeer"] = { 5, 5, -12, 407 },
			["Tackiella|shekzeer"] = { 5, 5, -12, 407 },
			["Abdiwallahi|shekzeer"] = { 4, 5, 6, 228 },
			["Enjoybro|shekzeer"] = { 5, 3, 35, 411 },
			["Heyblinkin|shekzeer"] = { 3, 5, 21, 186 },
			["Kream|shekzeer"] = { 2, 6, 14, 135 },
			["Rodnichek|shekzeer"] = { 6, 2, 50, 507 },
			["Xpa|everlook"] = { 3, 5, -14, 185 },
			["Markò|shekzeer"] = { 6, 1, 125, 228 },
			["Ryuuman|shekzeer"] = { 2, 5, 10, 48 },
			["Sofear|everlook"] = { 4, 3, -1, 456 },
			["Bakomba|shekzeer"] = { 5, 1, 20, 440 },
			["Flárín|shekzeer"] = { 5, 1, 29, 439 },
			["Cuckmycoocon|shekzeer"] = { 2, 2, 15, 426 },
			["Triplepizza|shekzeer"] = { 2, 2, 8, 426 },
			["Zok|shekzeer"] = { 3, 1, 14, 459 },
			["Commitment|shekzeer"] = { 0, 3, -10, 236 },
			["Mwaniel|auberdine"] = { 0, 3, -12, 363 },
			["Rainbôwrider|shekzeer"] = { 2, 1, 22, 328 },
			["Sumtinrother|shekzeer"] = { 2, 1, 22, 328 },
			["Triplecheese|shekzeer"] = { 1, 2, 6, 397 },
			["Wasabî|auberdine"] = { 0, 3, -12, 363 },
			["Hopedieslast|shekzeer"] = { 2, 0, 10, 48 },
			["Karnex|shekzeer"] = { 2, 0, 12, 228 },
			["Srtwhippa|everlook"] = { 2, 0, 16, 359 },
			["ßlinkd|shekzeer"] = { 1, 1, -6, 449 },
			["Tilirao|mirage-raceway"] = { 0, 2, -4, 228 },
			["Vrct|shekzeer"] = { 2, 0, 5, 319 },
			["Вполпинка|flamegor"] = { 0, 2, -24, 228 },
		},
	},
}

