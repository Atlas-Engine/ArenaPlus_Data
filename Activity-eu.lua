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
	built = 1796983227,
	builtText = "2026-12-11 05:00 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Frannkytv|shekzeer"] = { 15, 19, 81, 547 },
			["Betix|shekzeer"] = { 13, 15, 95, 569 },
			["Biggestegoeu|shekzeer"] = { 16, 11, -63, 521 },
			["Yhwatch|shekzeer"] = { 16, 11, -30, 520 },
			["ßonnießlue|shekzeer"] = { 16, 9, -9, 522 },
			["Momeny|norushen"] = { 7, 12, 38, 611 },
			["Zerback|norushen"] = { 7, 12, 23, 611 },
			["Savexx|shekzeer"] = { 8, 8, 0, 598 },
			["Gavno|shekzeer"] = { 11, 4, 4, 518 },
			["Derxibro|shekzeer"] = { 5, 5, 2, 715 },
			["Jakamaestro|shekzeer"] = { 5, 5, -37, 680 },
			["Karnex|shekzeer"] = { 5, 5, -4, 647 },
			["Icantrap|shekzeer"] = { 3, 1, 34, 679 },
			["Kream|shekzeer"] = { 3, 1, 35, 647 },
			["Jeffkaplan|shekzeer"] = { 3, 0, 61, 647 },
			["Luxzys|shekzeer"] = { 3, 0, 18, 647 },
			["Sírpressheal|auberdine"] = { 1, 2, -6, 625 },
			["Dersdog|shekzeer"] = { 1, 0, 8, 467 },
			["Filmar|shekzeer"] = { 0, 1, 0, 647 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Frannkytv|shekzeer"] = { 16, 26, 58, 547 },
			["Betix|shekzeer"] = { 14, 18, 96, 569 },
			["Biggestegoeu|shekzeer"] = { 16, 11, -63, 521 },
			["Yhwatch|shekzeer"] = { 16, 11, -30, 520 },
			["ßonnießlue|shekzeer"] = { 16, 9, -9, 522 },
			["Momeny|norushen"] = { 7, 12, 38, 611 },
			["Zerback|norushen"] = { 7, 12, 23, 611 },
			["Brazqrx|shekzeer"] = { 8, 10, 4, 728 },
			["Savexx|shekzeer"] = { 8, 8, 0, 598 },
			["Gavno|shekzeer"] = { 11, 4, 4, 518 },
			["Angrycubanx|shekzeer"] = { 8, 3, 1, 748 },
			["Qwanya|shekzeer"] = { 8, 3, 14, 723 },
			["Derxibro|shekzeer"] = { 5, 5, 2, 715 },
			["Jakamaestro|shekzeer"] = { 5, 5, -37, 680 },
			["Karnex|shekzeer"] = { 5, 5, -4, 647 },
			["Sírpressheal|auberdine"] = { 5, 5, 12, 625 },
			["Froheostern|shekzeer"] = { 5, 3, 2, 857 },
			["Sugarbear|shekzeer"] = { 5, 3, 60, 856 },
			["Вялыйпаладин|flamegor"] = { 0, 8, -40, 763 },
			["Thepríest|mirage-raceway"] = { 4, 3, -7, 795 },
			["Ÿûÿûÿûÿûÿûÿû|shekzeer"] = { 4, 3, 69, 795 },
			["Crazyskill|shekzeer"] = { 1, 3, 7, 996 },
			["Icantrap|shekzeer"] = { 3, 1, 34, 679 },
			["Izzyb|shekzeer"] = { 1, 3, 20, 758 },
			["Kream|shekzeer"] = { 3, 1, 35, 647 },
			["Seera|shekzeer"] = { 2, 2, 5, 868 },
			["Цианидвектор|flamegor"] = { 1, 3, 9, 996 },
			["Bakomba|shekzeer"] = { 3, 0, 22, 897 },
			["Flárin|shekzeer"] = { 3, 0, 21, 888 },
			["Hapless|everlook"] = { 2, 1, 11, 935 },
			["Jeffkaplan|shekzeer"] = { 3, 0, 61, 647 },
			["Luxzys|shekzeer"] = { 3, 0, 18, 647 },
			["Marlk|shekzeer"] = { 1, 2, -3, 922 },
			["Thugzilla|shekzeer"] = { 1, 2, 10, 738 },
			["Ivonsa|garalon"] = { 0, 2, -25, 935 },
			["Yezze|shekzeer"] = { 2, 0, 13, 894 },
			["Bradorn|shekzeer"] = { 1, 0, 16, 1103 },
			["Cavernicola|garalon"] = { 1, 0, 11, 1106 },
			["Dersdog|shekzeer"] = { 1, 0, 8, 467 },
			["Filmar|shekzeer"] = { 0, 1, 0, 647 },
			["Sangore|auberdine"] = { 0, 1, -6, 1117 },
		},
	},
}

