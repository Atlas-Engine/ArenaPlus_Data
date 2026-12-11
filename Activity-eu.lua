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
	built = 1796972424,
	builtText = "2026-12-11 02:00 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Biggestegoeu|shekzeer"] = { 7, 6, -35, 341 },
			["Yhwatch|shekzeer"] = { 7, 6, -18, 340 },
			["Gavno|shekzeer"] = { 8, 4, -7, 338 },
			["ßonnießlue|shekzeer"] = { 4, 4, -25, 342 },
			["Dersdog|shekzeer"] = { 1, 0, 8, 287 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Frannkytv|shekzeer"] = { 16, 24, 73, 367 },
			["Betix|shekzeer"] = { 14, 18, 96, 389 },
			["Biggestegoeu|shekzeer"] = { 16, 11, -63, 341 },
			["Yhwatch|shekzeer"] = { 16, 11, -30, 340 },
			["ßonnießlue|shekzeer"] = { 16, 9, -9, 342 },
			["Momeny|norushen"] = { 7, 12, 38, 431 },
			["Zerback|norushen"] = { 7, 12, 23, 431 },
			["Savexx|shekzeer"] = { 8, 8, 0, 418 },
			["Brazqrx|shekzeer"] = { 7, 8, 9, 548 },
			["Gavno|shekzeer"] = { 11, 4, 4, 338 },
			["Derxibro|shekzeer"] = { 5, 5, 2, 535 },
			["Jakamaestro|shekzeer"] = { 5, 5, -37, 500 },
			["Karnex|shekzeer"] = { 5, 5, -4, 467 },
			["Sírpressheal|auberdine"] = { 5, 5, 12, 445 },
			["Froheostern|shekzeer"] = { 5, 3, 2, 677 },
			["Sugarbear|shekzeer"] = { 5, 3, 60, 676 },
			["Вялыйпаладин|flamegor"] = { 0, 8, -40, 583 },
			["Angrycubanx|shekzeer"] = { 5, 2, 9, 568 },
			["Qwanya|shekzeer"] = { 5, 2, 18, 543 },
			["Thepríest|mirage-raceway"] = { 4, 3, -7, 615 },
			["Ÿûÿûÿûÿûÿûÿû|shekzeer"] = { 4, 3, 69, 615 },
			["Icantrap|shekzeer"] = { 3, 1, 34, 499 },
			["Izzyb|shekzeer"] = { 1, 3, 20, 578 },
			["Kream|shekzeer"] = { 3, 1, 35, 467 },
			["Seera|shekzeer"] = { 2, 2, 5, 688 },
			["Bakomba|shekzeer"] = { 3, 0, 22, 717 },
			["Flárin|shekzeer"] = { 3, 0, 21, 708 },
			["Jeffkaplan|shekzeer"] = { 3, 0, 61, 467 },
			["Luxzys|shekzeer"] = { 3, 0, 18, 467 },
			["Thugzilla|shekzeer"] = { 1, 2, 10, 558 },
			["Yezze|shekzeer"] = { 2, 0, 13, 713 },
			["Dersdog|shekzeer"] = { 1, 0, 8, 287 },
			["Filmar|shekzeer"] = { 0, 1, 0, 467 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Frannkytv|shekzeer"] = { 16, 26, 58, 367 },
			["Betix|shekzeer"] = { 14, 18, 96, 389 },
			["Biggestegoeu|shekzeer"] = { 16, 11, -63, 341 },
			["Yhwatch|shekzeer"] = { 16, 11, -30, 340 },
			["ßonnießlue|shekzeer"] = { 16, 9, -9, 342 },
			["Momeny|norushen"] = { 7, 12, 38, 431 },
			["Zerback|norushen"] = { 7, 12, 23, 431 },
			["Brazqrx|shekzeer"] = { 8, 10, 4, 548 },
			["Savexx|shekzeer"] = { 8, 8, 0, 418 },
			["Gavno|shekzeer"] = { 11, 4, 4, 338 },
			["Angrycubanx|shekzeer"] = { 8, 3, 1, 568 },
			["Qwanya|shekzeer"] = { 8, 3, 14, 543 },
			["Derxibro|shekzeer"] = { 5, 5, 2, 535 },
			["Jakamaestro|shekzeer"] = { 5, 5, -37, 500 },
			["Karnex|shekzeer"] = { 5, 5, -4, 467 },
			["Sírpressheal|auberdine"] = { 5, 5, 12, 445 },
			["Froheostern|shekzeer"] = { 5, 3, 2, 677 },
			["Sugarbear|shekzeer"] = { 5, 3, 60, 676 },
			["Вялыйпаладин|flamegor"] = { 0, 8, -40, 583 },
			["Thepríest|mirage-raceway"] = { 4, 3, -7, 615 },
			["Ÿûÿûÿûÿûÿûÿû|shekzeer"] = { 4, 3, 69, 615 },
			["Crazyskill|shekzeer"] = { 1, 3, 7, 816 },
			["Icantrap|shekzeer"] = { 3, 1, 34, 499 },
			["Izzyb|shekzeer"] = { 1, 3, 20, 578 },
			["Kream|shekzeer"] = { 3, 1, 35, 467 },
			["Seera|shekzeer"] = { 2, 2, 5, 688 },
			["Цианидвектор|flamegor"] = { 1, 3, 9, 816 },
			["Bakomba|shekzeer"] = { 3, 0, 22, 717 },
			["Flárin|shekzeer"] = { 3, 0, 21, 708 },
			["Hapless|everlook"] = { 2, 1, 11, 755 },
			["Jeffkaplan|shekzeer"] = { 3, 0, 61, 467 },
			["Luxzys|shekzeer"] = { 3, 0, 18, 467 },
			["Marlk|shekzeer"] = { 1, 2, -3, 742 },
			["Thugzilla|shekzeer"] = { 1, 2, 10, 558 },
			["Ivonsa|garalon"] = { 0, 2, -25, 755 },
			["Yezze|shekzeer"] = { 2, 0, 13, 713 },
			["Bradorn|shekzeer"] = { 1, 0, 16, 923 },
			["Cavernicola|garalon"] = { 1, 0, 11, 926 },
			["Dersdog|shekzeer"] = { 1, 0, 8, 287 },
			["Filmar|shekzeer"] = { 0, 1, 0, 467 },
			["Sangore|auberdine"] = { 0, 1, -6, 937 },
		},
	},
}

