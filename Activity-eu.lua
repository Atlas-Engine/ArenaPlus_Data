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
	built = 1796284826,
	builtText = "2026-12-03 03:00 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Grumpyolbaby|shekzeer"] = { 2, 0, 8, 347 },
			["Hopedieslast|shekzeer"] = { 2, 0, 10, 347 },
			["Ryuuman|shekzeer"] = { 0, 2, 0, 347 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Прокнула|flamegor"] = { 1, 20, 22, 527 },
			["Шаманнутая|flamegor"] = { 1, 20, 23, 707 },
			["Brazqrx|shekzeer"] = { 7, 7, -36, 618 },
			["Marlk|shekzeer"] = { 7, 7, -11, 612 },
			["Grumpyolbaby|shekzeer"] = { 8, 2, 36, 347 },
			["Huanita|shekzeer"] = { 5, 5, -12, 707 },
			["Ithildrin|mirage-raceway"] = { 6, 4, -1, 707 },
			["Tackiella|shekzeer"] = { 5, 5, -12, 707 },
			["Abdiwallahi|shekzeer"] = { 4, 5, 6, 527 },
			["Froheostern|shekzeer"] = { 6, 2, 19, 527 },
			["Heyblinkin|shekzeer"] = { 3, 5, 21, 486 },
			["Kream|shekzeer"] = { 2, 6, 14, 435 },
			["Sugarbear|shekzeer"] = { 6, 2, 93, 527 },
			["Xpa|everlook"] = { 3, 5, -14, 485 },
			["Markò|shekzeer"] = { 6, 1, 125, 527 },
			["Ryuuman|shekzeer"] = { 2, 5, 10, 347 },
			["Commitment|shekzeer"] = { 0, 3, -10, 536 },
			["Mwaniel|auberdine"] = { 0, 3, -12, 663 },
			["Rainbôwrider|shekzeer"] = { 2, 1, 22, 628 },
			["Sumtinrother|shekzeer"] = { 2, 1, 22, 627 },
			["Triplecheese|shekzeer"] = { 1, 2, 6, 697 },
			["Wasabî|auberdine"] = { 0, 3, -12, 663 },
			["Hopedieslast|shekzeer"] = { 2, 0, 10, 347 },
			["Karnex|shekzeer"] = { 2, 0, 12, 527 },
			["Srtwhippa|everlook"] = { 2, 0, 16, 659 },
			["Tilirao|mirage-raceway"] = { 0, 2, -4, 527 },
			["Vrct|shekzeer"] = { 2, 0, 5, 618 },
			["Вполпинка|flamegor"] = { 0, 2, -24, 527 },
			["Enjoybro|shekzeer"] = { 1, 0, 16, 711 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Прокнула|flamegor"] = { 1, 20, 22, 527 },
			["Шаманнутая|flamegor"] = { 1, 20, 23, 707 },
			["Brazqrx|shekzeer"] = { 8, 8, -43, 618 },
			["Ithildrin|mirage-raceway"] = { 10, 4, 19, 707 },
			["Marlk|shekzeer"] = { 7, 7, -11, 612 },
			["Froheostern|shekzeer"] = { 9, 2, 30, 527 },
			["Sugarbear|shekzeer"] = { 9, 2, 138, 527 },
			["Grumpyolbaby|shekzeer"] = { 8, 2, 36, 347 },
			["Huanita|shekzeer"] = { 5, 5, -12, 707 },
			["Tackiella|shekzeer"] = { 5, 5, -12, 707 },
			["Abdiwallahi|shekzeer"] = { 4, 5, 6, 527 },
			["Enjoybro|shekzeer"] = { 5, 3, 35, 711 },
			["Heyblinkin|shekzeer"] = { 3, 5, 21, 486 },
			["Kream|shekzeer"] = { 2, 6, 14, 435 },
			["Rodnichek|shekzeer"] = { 6, 2, 50, 807 },
			["Xpa|everlook"] = { 3, 5, -14, 485 },
			["Markò|shekzeer"] = { 6, 1, 125, 527 },
			["Ryuuman|shekzeer"] = { 2, 5, 10, 347 },
			["Sofear|everlook"] = { 4, 3, -1, 756 },
			["Bakomba|shekzeer"] = { 5, 1, 20, 739 },
			["Flárín|shekzeer"] = { 5, 1, 29, 738 },
			["Cuckmycoocon|shekzeer"] = { 2, 2, 15, 726 },
			["Triplepizza|shekzeer"] = { 2, 2, 8, 725 },
			["Zok|shekzeer"] = { 3, 1, 14, 759 },
			["Commitment|shekzeer"] = { 0, 3, -10, 536 },
			["Mwaniel|auberdine"] = { 0, 3, -12, 663 },
			["Rainbôwrider|shekzeer"] = { 2, 1, 22, 628 },
			["Sumtinrother|shekzeer"] = { 2, 1, 22, 627 },
			["Triplecheese|shekzeer"] = { 1, 2, 6, 697 },
			["Wasabî|auberdine"] = { 0, 3, -12, 663 },
			["Hopedieslast|shekzeer"] = { 2, 0, 10, 347 },
			["Karnex|shekzeer"] = { 2, 0, 12, 527 },
			["Srtwhippa|everlook"] = { 2, 0, 16, 659 },
			["ßlinkd|shekzeer"] = { 1, 1, -6, 749 },
			["Tilirao|mirage-raceway"] = { 0, 2, -4, 527 },
			["Vrct|shekzeer"] = { 2, 0, 5, 618 },
			["Вполпинка|flamegor"] = { 0, 2, -24, 527 },
		},
	},
}

