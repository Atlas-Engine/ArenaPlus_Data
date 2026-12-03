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
	built = 1796259629,
	builtText = "2026-12-02 08:00 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Kream|shekzeer"] = { 0, 4, 0, 15 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Froheostern|shekzeer"] = { 6, 2, 19, 107 },
			["Heyblinkin|shekzeer"] = { 3, 5, 21, 66 },
			["Kream|shekzeer"] = { 2, 6, 14, 15 },
			["Xpa|everlook"] = { 3, 5, -14, 65 },
			["Markò|shekzeer"] = { 6, 1, 125, 107 },
			["Sugarbear|shekzeer"] = { 6, 1, 93, 107 },
			["Ryuuman|shekzeer"] = { 2, 3, 10, 107 },
			["Abdiwallahi|shekzeer"] = { 1, 3, -16, 107 },
			["Прокнула|flamegor"] = { 0, 4, 0, 107 },
			["Commitment|shekzeer"] = { 0, 3, -10, 116 },
			["Karnex|shekzeer"] = { 2, 0, 12, 107 },
			["Tilirao|mirage-raceway"] = { 0, 2, -4, 107 },
			["Вполпинка|flamegor"] = { 0, 2, -24, 107 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Прокнула|flamegor"] = { 1, 20, 22, 107 },
			["Шаманнутая|flamegor"] = { 1, 20, 23, 287 },
			["Brazqrx|shekzeer"] = { 8, 8, -43, 198 },
			["Marlk|shekzeer"] = { 7, 7, -11, 192 },
			["Huanita|shekzeer"] = { 5, 5, -12, 287 },
			["Ithildrin|mirage-raceway"] = { 6, 4, -1, 287 },
			["Tackiella|shekzeer"] = { 5, 5, -12, 287 },
			["Abdiwallahi|shekzeer"] = { 4, 5, 6, 107 },
			["Enjoybro|shekzeer"] = { 5, 3, 35, 291 },
			["Froheostern|shekzeer"] = { 6, 2, 19, 107 },
			["Grumpyolbaby|shekzeer"] = { 6, 2, 28, 287 },
			["Heyblinkin|shekzeer"] = { 3, 5, 21, 66 },
			["Kream|shekzeer"] = { 2, 6, 14, 15 },
			["Sugarbear|shekzeer"] = { 6, 2, 93, 107 },
			["Xpa|everlook"] = { 3, 5, -14, 65 },
			["Markò|shekzeer"] = { 6, 1, 125, 107 },
			["Sofear|everlook"] = { 4, 3, -1, 336 },
			["Bakomba|shekzeer"] = { 5, 1, 20, 319 },
			["Flárín|shekzeer"] = { 5, 1, 29, 318 },
			["Ryuuman|shekzeer"] = { 2, 3, 10, 107 },
			["Cuckmycoocon|shekzeer"] = { 2, 2, 15, 306 },
			["Triplepizza|shekzeer"] = { 2, 2, 8, 305 },
			["Zok|shekzeer"] = { 3, 1, 14, 339 },
			["Commitment|shekzeer"] = { 0, 3, -10, 116 },
			["Mwaniel|auberdine"] = { 0, 3, -12, 243 },
			["Rainbôwrider|shekzeer"] = { 2, 1, 22, 208 },
			["Sumtinrother|shekzeer"] = { 2, 1, 22, 207 },
			["Triplecheese|shekzeer"] = { 1, 2, 6, 277 },
			["Wasabî|auberdine"] = { 0, 3, -12, 243 },
			["Karnex|shekzeer"] = { 2, 0, 12, 107 },
			["Srtwhippa|everlook"] = { 2, 0, 16, 239 },
			["ßlinkd|shekzeer"] = { 1, 1, -6, 329 },
			["Tilirao|mirage-raceway"] = { 0, 2, -4, 107 },
			["Vrct|shekzeer"] = { 2, 0, 5, 198 },
			["Вполпинка|flamegor"] = { 0, 2, -24, 107 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Прокнула|flamegor"] = { 1, 20, 22, 107 },
			["Шаманнутая|flamegor"] = { 1, 20, 23, 287 },
			["Brazqrx|shekzeer"] = { 8, 8, -43, 198 },
			["Ithildrin|mirage-raceway"] = { 10, 4, 19, 287 },
			["Marlk|shekzeer"] = { 7, 7, -11, 192 },
			["Froheostern|shekzeer"] = { 9, 2, 30, 107 },
			["Sugarbear|shekzeer"] = { 9, 2, 138, 107 },
			["Huanita|shekzeer"] = { 5, 5, -12, 287 },
			["Tackiella|shekzeer"] = { 5, 5, -12, 287 },
			["Abdiwallahi|shekzeer"] = { 4, 5, 6, 107 },
			["Enjoybro|shekzeer"] = { 5, 3, 35, 291 },
			["Grumpyolbaby|shekzeer"] = { 6, 2, 28, 287 },
			["Heyblinkin|shekzeer"] = { 3, 5, 21, 66 },
			["Kream|shekzeer"] = { 2, 6, 14, 15 },
			["Rodnichek|shekzeer"] = { 6, 2, 50, 387 },
			["Xpa|everlook"] = { 3, 5, -14, 65 },
			["Markò|shekzeer"] = { 6, 1, 125, 107 },
			["Sofear|everlook"] = { 4, 3, -1, 336 },
			["Bakomba|shekzeer"] = { 5, 1, 20, 319 },
			["Flárín|shekzeer"] = { 5, 1, 29, 318 },
			["Ryuuman|shekzeer"] = { 2, 3, 10, 107 },
			["Cuckmycoocon|shekzeer"] = { 2, 2, 15, 306 },
			["Triplepizza|shekzeer"] = { 2, 2, 8, 305 },
			["Zok|shekzeer"] = { 3, 1, 14, 339 },
			["Commitment|shekzeer"] = { 0, 3, -10, 116 },
			["Mwaniel|auberdine"] = { 0, 3, -12, 243 },
			["Rainbôwrider|shekzeer"] = { 2, 1, 22, 208 },
			["Sumtinrother|shekzeer"] = { 2, 1, 22, 207 },
			["Triplecheese|shekzeer"] = { 1, 2, 6, 277 },
			["Wasabî|auberdine"] = { 0, 3, -12, 243 },
			["Karnex|shekzeer"] = { 2, 0, 12, 107 },
			["Srtwhippa|everlook"] = { 2, 0, 16, 239 },
			["ßlinkd|shekzeer"] = { 1, 1, -6, 329 },
			["Tilirao|mirage-raceway"] = { 0, 2, -4, 107 },
			["Vrct|shekzeer"] = { 2, 0, 5, 198 },
			["Вполпинка|flamegor"] = { 0, 2, -24, 107 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Прокнула|flamegor"] = { 1, 20, 22, 107 },
			["Шаманнутая|flamegor"] = { 1, 20, 23, 287 },
			["Ithildrin|mirage-raceway"] = { 12, 7, 17, 287 },
			["Brazqrx|shekzeer"] = { 8, 8, -43, 198 },
			["Marlk|shekzeer"] = { 7, 7, -11, 192 },
			["Grumpyolbaby|shekzeer"] = { 10, 3, 47, 287 },
			["Froheostern|shekzeer"] = { 9, 2, 30, 107 },
			["Sugarbear|shekzeer"] = { 9, 2, 138, 107 },
			["Huanita|shekzeer"] = { 5, 5, -12, 287 },
			["Kream|shekzeer"] = { 3, 7, 21, 15 },
			["Tackiella|shekzeer"] = { 5, 5, -12, 287 },
			["Abdiwallahi|shekzeer"] = { 4, 5, 6, 107 },
			["Enjoybro|shekzeer"] = { 5, 3, 35, 291 },
			["Heyblinkin|shekzeer"] = { 3, 5, 21, 66 },
			["Rodnichek|shekzeer"] = { 6, 2, 50, 387 },
			["Xpa|everlook"] = { 3, 5, -14, 65 },
			["Markò|shekzeer"] = { 6, 1, 125, 107 },
			["Savexx|shekzeer"] = { 3, 4, -24, 1437 },
			["Sofear|everlook"] = { 4, 3, -1, 336 },
			["Bakomba|shekzeer"] = { 5, 1, 20, 319 },
			["Flárín|shekzeer"] = { 5, 1, 29, 318 },
			["Hopedieslast|shekzeer"] = { 4, 1, 30, 1367 },
			["Ryuuman|shekzeer"] = { 2, 3, 10, 107 },
			["Cuckmycoocon|shekzeer"] = { 2, 2, 15, 306 },
			["Tilirao|mirage-raceway"] = { 0, 4, -7, 107 },
			["Triplepizza|shekzeer"] = { 2, 2, 8, 305 },
			["Zok|shekzeer"] = { 3, 1, 14, 339 },
			["Commitment|shekzeer"] = { 0, 3, -10, 116 },
			["Mwaniel|auberdine"] = { 0, 3, -12, 243 },
			["Rainbôwrider|shekzeer"] = { 2, 1, 22, 208 },
			["Sumtinrother|shekzeer"] = { 2, 1, 22, 207 },
			["Triplecheese|shekzeer"] = { 1, 2, 6, 277 },
			["Wasabî|auberdine"] = { 0, 3, -12, 243 },
			["Karnex|shekzeer"] = { 2, 0, 12, 107 },
			["Srtwhippa|everlook"] = { 2, 0, 16, 239 },
			["ßlinkd|shekzeer"] = { 1, 1, -6, 329 },
			["Vrct|shekzeer"] = { 2, 0, 5, 198 },
			["Вполпинка|flamegor"] = { 0, 2, -24, 107 },
		},
	},
}

