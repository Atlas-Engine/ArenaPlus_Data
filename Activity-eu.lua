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
	built = 1796288430,
	builtText = "2026-12-03 04:00 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Brazqrx|shekzeer"] = { 6, 6, -26, 678 },
			["Marlk|shekzeer"] = { 6, 6, -6, 672 },
			["Froheostern|shekzeer"] = { 6, 2, 19, 588 },
			["Heyblinkin|shekzeer"] = { 3, 5, 21, 546 },
			["Kream|shekzeer"] = { 2, 6, 14, 495 },
			["Sugarbear|shekzeer"] = { 6, 2, 93, 588 },
			["Xpa|everlook"] = { 3, 5, -14, 545 },
			["Markò|shekzeer"] = { 6, 1, 125, 588 },
			["Ryuuman|shekzeer"] = { 2, 5, 10, 408 },
			["Abdiwallahi|shekzeer"] = { 1, 3, -16, 588 },
			["Прокнула|flamegor"] = { 0, 4, 0, 588 },
			["Commitment|shekzeer"] = { 0, 3, -10, 596 },
			["Rainbôwrider|shekzeer"] = { 2, 1, 22, 688 },
			["Sumtinrother|shekzeer"] = { 2, 1, 22, 687 },
			["Grumpyolbaby|shekzeer"] = { 2, 0, 8, 408 },
			["Hopedieslast|shekzeer"] = { 2, 0, 10, 408 },
			["Karnex|shekzeer"] = { 2, 0, 12, 588 },
			["Srtwhippa|everlook"] = { 2, 0, 16, 719 },
			["Tilirao|mirage-raceway"] = { 0, 2, -4, 588 },
			["Vrct|shekzeer"] = { 2, 0, 5, 678 },
			["Вполпинка|flamegor"] = { 0, 2, -24, 588 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Прокнула|flamegor"] = { 1, 20, 22, 588 },
			["Шаманнутая|flamegor"] = { 1, 20, 23, 768 },
			["Brazqrx|shekzeer"] = { 8, 8, -43, 678 },
			["Ithildrin|mirage-raceway"] = { 10, 4, 19, 768 },
			["Marlk|shekzeer"] = { 7, 7, -11, 672 },
			["Froheostern|shekzeer"] = { 9, 2, 30, 588 },
			["Sugarbear|shekzeer"] = { 9, 2, 138, 588 },
			["Grumpyolbaby|shekzeer"] = { 8, 2, 36, 408 },
			["Huanita|shekzeer"] = { 5, 5, -12, 767 },
			["Tackiella|shekzeer"] = { 5, 5, -12, 767 },
			["Abdiwallahi|shekzeer"] = { 4, 5, 6, 588 },
			["Enjoybro|shekzeer"] = { 5, 3, 35, 771 },
			["Heyblinkin|shekzeer"] = { 3, 5, 21, 546 },
			["Kream|shekzeer"] = { 2, 6, 14, 495 },
			["Rodnichek|shekzeer"] = { 6, 2, 50, 867 },
			["Xpa|everlook"] = { 3, 5, -14, 545 },
			["Markò|shekzeer"] = { 6, 1, 125, 588 },
			["Ryuuman|shekzeer"] = { 2, 5, 10, 408 },
			["Sofear|everlook"] = { 4, 3, -1, 816 },
			["Bakomba|shekzeer"] = { 5, 1, 20, 799 },
			["Flárín|shekzeer"] = { 5, 1, 29, 798 },
			["Cuckmycoocon|shekzeer"] = { 2, 2, 15, 786 },
			["Triplepizza|shekzeer"] = { 2, 2, 8, 785 },
			["Zok|shekzeer"] = { 3, 1, 14, 819 },
			["Commitment|shekzeer"] = { 0, 3, -10, 596 },
			["Mwaniel|auberdine"] = { 0, 3, -12, 723 },
			["Rainbôwrider|shekzeer"] = { 2, 1, 22, 688 },
			["Sumtinrother|shekzeer"] = { 2, 1, 22, 687 },
			["Triplecheese|shekzeer"] = { 1, 2, 6, 757 },
			["Wasabî|auberdine"] = { 0, 3, -12, 723 },
			["Hopedieslast|shekzeer"] = { 2, 0, 10, 408 },
			["Karnex|shekzeer"] = { 2, 0, 12, 588 },
			["Srtwhippa|everlook"] = { 2, 0, 16, 719 },
			["ßlinkd|shekzeer"] = { 1, 1, -6, 809 },
			["Tilirao|mirage-raceway"] = { 0, 2, -4, 588 },
			["Vrct|shekzeer"] = { 2, 0, 5, 678 },
			["Вполпинка|flamegor"] = { 0, 2, -24, 588 },
		},
	},
}

