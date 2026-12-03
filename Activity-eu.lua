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
	built = 1796295631,
	builtText = "2026-12-03 06:00 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Froheostern|shekzeer"] = { 6, 2, 19, 708 },
			["Heyblinkin|shekzeer"] = { 3, 5, 21, 666 },
			["Kream|shekzeer"] = { 2, 6, 14, 615 },
			["Xpa|everlook"] = { 3, 5, -14, 665 },
			["Markò|shekzeer"] = { 6, 1, 125, 708 },
			["Ryuuman|shekzeer"] = { 2, 5, 10, 528 },
			["Sugarbear|shekzeer"] = { 6, 1, 93, 708 },
			["Abdiwallahi|shekzeer"] = { 1, 3, -16, 708 },
			["Прокнула|flamegor"] = { 0, 4, 0, 708 },
			["Commitment|shekzeer"] = { 0, 3, -10, 716 },
			["Grumpyolbaby|shekzeer"] = { 2, 0, 8, 528 },
			["Hopedieslast|shekzeer"] = { 2, 0, 10, 528 },
			["Karnex|shekzeer"] = { 2, 0, 12, 708 },
			["Tilirao|mirage-raceway"] = { 0, 2, -4, 708 },
			["Вполпинка|flamegor"] = { 0, 2, -24, 708 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Прокнула|flamegor"] = { 1, 20, 22, 708 },
			["Шаманнутая|flamegor"] = { 1, 20, 23, 888 },
			["Brazqrx|shekzeer"] = { 8, 8, -43, 798 },
			["Ithildrin|mirage-raceway"] = { 10, 4, 19, 888 },
			["Marlk|shekzeer"] = { 7, 7, -11, 792 },
			["Froheostern|shekzeer"] = { 9, 2, 30, 708 },
			["Sugarbear|shekzeer"] = { 9, 2, 138, 708 },
			["Grumpyolbaby|shekzeer"] = { 8, 2, 36, 528 },
			["Huanita|shekzeer"] = { 5, 5, -12, 887 },
			["Tackiella|shekzeer"] = { 5, 5, -12, 887 },
			["Abdiwallahi|shekzeer"] = { 4, 5, 6, 708 },
			["Enjoybro|shekzeer"] = { 5, 3, 35, 891 },
			["Heyblinkin|shekzeer"] = { 3, 5, 21, 666 },
			["Kream|shekzeer"] = { 2, 6, 14, 615 },
			["Rodnichek|shekzeer"] = { 6, 2, 50, 987 },
			["Xpa|everlook"] = { 3, 5, -14, 665 },
			["Markò|shekzeer"] = { 6, 1, 125, 708 },
			["Ryuuman|shekzeer"] = { 2, 5, 10, 528 },
			["Sofear|everlook"] = { 4, 3, -1, 936 },
			["Bakomba|shekzeer"] = { 5, 1, 20, 919 },
			["Flárín|shekzeer"] = { 5, 1, 29, 918 },
			["Cuckmycoocon|shekzeer"] = { 2, 2, 15, 906 },
			["Triplepizza|shekzeer"] = { 2, 2, 8, 905 },
			["Zok|shekzeer"] = { 3, 1, 14, 939 },
			["Commitment|shekzeer"] = { 0, 3, -10, 716 },
			["Mwaniel|auberdine"] = { 0, 3, -12, 843 },
			["Rainbôwrider|shekzeer"] = { 2, 1, 22, 808 },
			["Sumtinrother|shekzeer"] = { 2, 1, 22, 807 },
			["Triplecheese|shekzeer"] = { 1, 2, 6, 877 },
			["Wasabî|auberdine"] = { 0, 3, -12, 843 },
			["Hopedieslast|shekzeer"] = { 2, 0, 10, 528 },
			["Karnex|shekzeer"] = { 2, 0, 12, 708 },
			["Srtwhippa|everlook"] = { 2, 0, 16, 839 },
			["ßlinkd|shekzeer"] = { 1, 1, -6, 929 },
			["Tilirao|mirage-raceway"] = { 0, 2, -4, 708 },
			["Vrct|shekzeer"] = { 2, 0, 5, 798 },
			["Вполпинка|flamegor"] = { 0, 2, -24, 708 },
		},
	},
}

