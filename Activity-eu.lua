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
	built = 1796277644,
	builtText = "2026-12-03 01:00 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Kream|shekzeer"] = { 0, 4, 0, 315 },
			["Grumpyolbaby|shekzeer"] = { 2, 0, 8, 228 },
			["Hopedieslast|shekzeer"] = { 2, 0, 10, 228 },
			["Ryuuman|shekzeer"] = { 0, 2, 0, 228 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Прокнула|flamegor"] = { 1, 20, 22, 408 },
			["Шаманнутая|flamegor"] = { 1, 20, 23, 588 },
			["Brazqrx|shekzeer"] = { 8, 8, -43, 498 },
			["Marlk|shekzeer"] = { 7, 7, -11, 493 },
			["Grumpyolbaby|shekzeer"] = { 8, 2, 36, 228 },
			["Huanita|shekzeer"] = { 5, 5, -12, 587 },
			["Ithildrin|mirage-raceway"] = { 6, 4, -1, 588 },
			["Tackiella|shekzeer"] = { 5, 5, -12, 587 },
			["Abdiwallahi|shekzeer"] = { 4, 5, 6, 408 },
			["Enjoybro|shekzeer"] = { 5, 3, 35, 591 },
			["Froheostern|shekzeer"] = { 6, 2, 19, 408 },
			["Heyblinkin|shekzeer"] = { 3, 5, 21, 366 },
			["Kream|shekzeer"] = { 2, 6, 14, 315 },
			["Rodnichek|shekzeer"] = { 6, 2, 50, 687 },
			["Sugarbear|shekzeer"] = { 6, 2, 93, 408 },
			["Xpa|everlook"] = { 3, 5, -14, 365 },
			["Markò|shekzeer"] = { 6, 1, 125, 408 },
			["Ryuuman|shekzeer"] = { 2, 5, 10, 228 },
			["Sofear|everlook"] = { 4, 3, -1, 636 },
			["Bakomba|shekzeer"] = { 5, 1, 20, 620 },
			["Flárín|shekzeer"] = { 5, 1, 29, 619 },
			["Cuckmycoocon|shekzeer"] = { 2, 2, 15, 606 },
			["Triplepizza|shekzeer"] = { 2, 2, 8, 606 },
			["Zok|shekzeer"] = { 3, 1, 14, 639 },
			["Commitment|shekzeer"] = { 0, 3, -10, 416 },
			["Mwaniel|auberdine"] = { 0, 3, -12, 543 },
			["Rainbôwrider|shekzeer"] = { 2, 1, 22, 508 },
			["Sumtinrother|shekzeer"] = { 2, 1, 22, 508 },
			["Triplecheese|shekzeer"] = { 1, 2, 6, 577 },
			["Wasabî|auberdine"] = { 0, 3, -12, 543 },
			["Hopedieslast|shekzeer"] = { 2, 0, 10, 228 },
			["Karnex|shekzeer"] = { 2, 0, 12, 408 },
			["Srtwhippa|everlook"] = { 2, 0, 16, 539 },
			["ßlinkd|shekzeer"] = { 1, 1, -6, 629 },
			["Tilirao|mirage-raceway"] = { 0, 2, -4, 408 },
			["Vrct|shekzeer"] = { 2, 0, 5, 499 },
			["Вполпинка|flamegor"] = { 0, 2, -24, 408 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Прокнула|flamegor"] = { 1, 20, 22, 408 },
			["Шаманнутая|flamegor"] = { 1, 20, 23, 588 },
			["Brazqrx|shekzeer"] = { 8, 8, -43, 498 },
			["Ithildrin|mirage-raceway"] = { 10, 4, 19, 588 },
			["Marlk|shekzeer"] = { 7, 7, -11, 493 },
			["Froheostern|shekzeer"] = { 9, 2, 30, 408 },
			["Sugarbear|shekzeer"] = { 9, 2, 138, 408 },
			["Grumpyolbaby|shekzeer"] = { 8, 2, 36, 228 },
			["Huanita|shekzeer"] = { 5, 5, -12, 587 },
			["Tackiella|shekzeer"] = { 5, 5, -12, 587 },
			["Abdiwallahi|shekzeer"] = { 4, 5, 6, 408 },
			["Enjoybro|shekzeer"] = { 5, 3, 35, 591 },
			["Heyblinkin|shekzeer"] = { 3, 5, 21, 366 },
			["Kream|shekzeer"] = { 2, 6, 14, 315 },
			["Rodnichek|shekzeer"] = { 6, 2, 50, 687 },
			["Xpa|everlook"] = { 3, 5, -14, 365 },
			["Markò|shekzeer"] = { 6, 1, 125, 408 },
			["Ryuuman|shekzeer"] = { 2, 5, 10, 228 },
			["Sofear|everlook"] = { 4, 3, -1, 636 },
			["Bakomba|shekzeer"] = { 5, 1, 20, 620 },
			["Flárín|shekzeer"] = { 5, 1, 29, 619 },
			["Cuckmycoocon|shekzeer"] = { 2, 2, 15, 606 },
			["Triplepizza|shekzeer"] = { 2, 2, 8, 606 },
			["Zok|shekzeer"] = { 3, 1, 14, 639 },
			["Commitment|shekzeer"] = { 0, 3, -10, 416 },
			["Mwaniel|auberdine"] = { 0, 3, -12, 543 },
			["Rainbôwrider|shekzeer"] = { 2, 1, 22, 508 },
			["Sumtinrother|shekzeer"] = { 2, 1, 22, 508 },
			["Triplecheese|shekzeer"] = { 1, 2, 6, 577 },
			["Wasabî|auberdine"] = { 0, 3, -12, 543 },
			["Hopedieslast|shekzeer"] = { 2, 0, 10, 228 },
			["Karnex|shekzeer"] = { 2, 0, 12, 408 },
			["Srtwhippa|everlook"] = { 2, 0, 16, 539 },
			["ßlinkd|shekzeer"] = { 1, 1, -6, 629 },
			["Tilirao|mirage-raceway"] = { 0, 2, -4, 408 },
			["Vrct|shekzeer"] = { 2, 0, 5, 499 },
			["Вполпинка|flamegor"] = { 0, 2, -24, 408 },
		},
	},
}

