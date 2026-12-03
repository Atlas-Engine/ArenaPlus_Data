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
	built = 1796281229,
	builtText = "2026-12-03 02:00 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Grumpyolbaby|shekzeer"] = { 2, 0, 8, 287 },
			["Hopedieslast|shekzeer"] = { 2, 0, 10, 287 },
			["Ryuuman|shekzeer"] = { 0, 2, 0, 287 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Прокнула|flamegor"] = { 1, 20, 22, 467 },
			["Шаманнутая|flamegor"] = { 1, 20, 23, 647 },
			["Brazqrx|shekzeer"] = { 8, 8, -43, 558 },
			["Marlk|shekzeer"] = { 7, 7, -11, 552 },
			["Grumpyolbaby|shekzeer"] = { 8, 2, 36, 287 },
			["Huanita|shekzeer"] = { 5, 5, -12, 647 },
			["Ithildrin|mirage-raceway"] = { 6, 4, -1, 647 },
			["Tackiella|shekzeer"] = { 5, 5, -12, 647 },
			["Abdiwallahi|shekzeer"] = { 4, 5, 6, 467 },
			["Enjoybro|shekzeer"] = { 5, 3, 35, 651 },
			["Froheostern|shekzeer"] = { 6, 2, 19, 467 },
			["Heyblinkin|shekzeer"] = { 3, 5, 21, 426 },
			["Kream|shekzeer"] = { 2, 6, 14, 375 },
			["Sugarbear|shekzeer"] = { 6, 2, 93, 467 },
			["Xpa|everlook"] = { 3, 5, -14, 425 },
			["Markò|shekzeer"] = { 6, 1, 125, 467 },
			["Ryuuman|shekzeer"] = { 2, 5, 10, 287 },
			["Sofear|everlook"] = { 4, 3, -1, 696 },
			["Bakomba|shekzeer"] = { 5, 1, 20, 679 },
			["Flárín|shekzeer"] = { 5, 1, 29, 678 },
			["Cuckmycoocon|shekzeer"] = { 2, 2, 15, 666 },
			["Triplepizza|shekzeer"] = { 2, 2, 8, 665 },
			["Zok|shekzeer"] = { 3, 1, 14, 699 },
			["Commitment|shekzeer"] = { 0, 3, -10, 476 },
			["Mwaniel|auberdine"] = { 0, 3, -12, 603 },
			["Rainbôwrider|shekzeer"] = { 2, 1, 22, 568 },
			["Sumtinrother|shekzeer"] = { 2, 1, 22, 567 },
			["Triplecheese|shekzeer"] = { 1, 2, 6, 637 },
			["Wasabî|auberdine"] = { 0, 3, -12, 603 },
			["Hopedieslast|shekzeer"] = { 2, 0, 10, 287 },
			["Karnex|shekzeer"] = { 2, 0, 12, 467 },
			["Srtwhippa|everlook"] = { 2, 0, 16, 599 },
			["ßlinkd|shekzeer"] = { 1, 1, -6, 689 },
			["Tilirao|mirage-raceway"] = { 0, 2, -4, 467 },
			["Vrct|shekzeer"] = { 2, 0, 5, 558 },
			["Вполпинка|flamegor"] = { 0, 2, -24, 467 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Прокнула|flamegor"] = { 1, 20, 22, 467 },
			["Шаманнутая|flamegor"] = { 1, 20, 23, 647 },
			["Brazqrx|shekzeer"] = { 8, 8, -43, 558 },
			["Ithildrin|mirage-raceway"] = { 10, 4, 19, 647 },
			["Marlk|shekzeer"] = { 7, 7, -11, 552 },
			["Froheostern|shekzeer"] = { 9, 2, 30, 467 },
			["Sugarbear|shekzeer"] = { 9, 2, 138, 467 },
			["Grumpyolbaby|shekzeer"] = { 8, 2, 36, 287 },
			["Huanita|shekzeer"] = { 5, 5, -12, 647 },
			["Tackiella|shekzeer"] = { 5, 5, -12, 647 },
			["Abdiwallahi|shekzeer"] = { 4, 5, 6, 467 },
			["Enjoybro|shekzeer"] = { 5, 3, 35, 651 },
			["Heyblinkin|shekzeer"] = { 3, 5, 21, 426 },
			["Kream|shekzeer"] = { 2, 6, 14, 375 },
			["Rodnichek|shekzeer"] = { 6, 2, 50, 747 },
			["Xpa|everlook"] = { 3, 5, -14, 425 },
			["Markò|shekzeer"] = { 6, 1, 125, 467 },
			["Ryuuman|shekzeer"] = { 2, 5, 10, 287 },
			["Sofear|everlook"] = { 4, 3, -1, 696 },
			["Bakomba|shekzeer"] = { 5, 1, 20, 679 },
			["Flárín|shekzeer"] = { 5, 1, 29, 678 },
			["Cuckmycoocon|shekzeer"] = { 2, 2, 15, 666 },
			["Triplepizza|shekzeer"] = { 2, 2, 8, 665 },
			["Zok|shekzeer"] = { 3, 1, 14, 699 },
			["Commitment|shekzeer"] = { 0, 3, -10, 476 },
			["Mwaniel|auberdine"] = { 0, 3, -12, 603 },
			["Rainbôwrider|shekzeer"] = { 2, 1, 22, 568 },
			["Sumtinrother|shekzeer"] = { 2, 1, 22, 567 },
			["Triplecheese|shekzeer"] = { 1, 2, 6, 637 },
			["Wasabî|auberdine"] = { 0, 3, -12, 603 },
			["Hopedieslast|shekzeer"] = { 2, 0, 10, 287 },
			["Karnex|shekzeer"] = { 2, 0, 12, 467 },
			["Srtwhippa|everlook"] = { 2, 0, 16, 599 },
			["ßlinkd|shekzeer"] = { 1, 1, -6, 689 },
			["Tilirao|mirage-raceway"] = { 0, 2, -4, 467 },
			["Vrct|shekzeer"] = { 2, 0, 5, 558 },
			["Вполпинка|flamegor"] = { 0, 2, -24, 467 },
		},
	},
}

