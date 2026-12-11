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
	built = 1796976025,
	builtText = "2026-12-11 03:00 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Dersdog|shekzeer"] = { 1, 0, 8, 347 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Frannkytv|shekzeer"] = { 15, 21, 75, 427 },
			["Betix|shekzeer"] = { 13, 15, 95, 449 },
			["Biggestegoeu|shekzeer"] = { 16, 11, -63, 401 },
			["Yhwatch|shekzeer"] = { 16, 11, -30, 400 },
			["ßonnießlue|shekzeer"] = { 16, 9, -9, 402 },
			["Momeny|norushen"] = { 7, 12, 38, 491 },
			["Zerback|norushen"] = { 7, 12, 23, 491 },
			["Savexx|shekzeer"] = { 8, 8, 0, 478 },
			["Brazqrx|shekzeer"] = { 7, 8, 9, 608 },
			["Gavno|shekzeer"] = { 11, 4, 4, 398 },
			["Derxibro|shekzeer"] = { 5, 5, 2, 595 },
			["Jakamaestro|shekzeer"] = { 5, 5, -37, 560 },
			["Karnex|shekzeer"] = { 5, 5, -4, 527 },
			["Вялыйпаладин|flamegor"] = { 0, 8, -40, 643 },
			["Angrycubanx|shekzeer"] = { 5, 2, 9, 628 },
			["Qwanya|shekzeer"] = { 5, 2, 18, 603 },
			["Thepríest|mirage-raceway"] = { 4, 3, -7, 675 },
			["Ÿûÿûÿûÿûÿûÿû|shekzeer"] = { 4, 3, 69, 675 },
			["Icantrap|shekzeer"] = { 3, 1, 34, 559 },
			["Izzyb|shekzeer"] = { 1, 3, 20, 638 },
			["Kream|shekzeer"] = { 3, 1, 35, 527 },
			["Jeffkaplan|shekzeer"] = { 3, 0, 61, 527 },
			["Luxzys|shekzeer"] = { 3, 0, 18, 527 },
			["Sírpressheal|auberdine"] = { 1, 2, -6, 505 },
			["Thugzilla|shekzeer"] = { 1, 2, 10, 618 },
			["Dersdog|shekzeer"] = { 1, 0, 8, 347 },
			["Filmar|shekzeer"] = { 0, 1, 0, 527 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Frannkytv|shekzeer"] = { 16, 26, 58, 427 },
			["Betix|shekzeer"] = { 14, 18, 96, 449 },
			["Biggestegoeu|shekzeer"] = { 16, 11, -63, 401 },
			["Yhwatch|shekzeer"] = { 16, 11, -30, 400 },
			["ßonnießlue|shekzeer"] = { 16, 9, -9, 402 },
			["Momeny|norushen"] = { 7, 12, 38, 491 },
			["Zerback|norushen"] = { 7, 12, 23, 491 },
			["Brazqrx|shekzeer"] = { 8, 10, 4, 608 },
			["Savexx|shekzeer"] = { 8, 8, 0, 478 },
			["Gavno|shekzeer"] = { 11, 4, 4, 398 },
			["Angrycubanx|shekzeer"] = { 8, 3, 1, 628 },
			["Qwanya|shekzeer"] = { 8, 3, 14, 603 },
			["Derxibro|shekzeer"] = { 5, 5, 2, 595 },
			["Jakamaestro|shekzeer"] = { 5, 5, -37, 560 },
			["Karnex|shekzeer"] = { 5, 5, -4, 527 },
			["Sírpressheal|auberdine"] = { 5, 5, 12, 505 },
			["Froheostern|shekzeer"] = { 5, 3, 2, 737 },
			["Sugarbear|shekzeer"] = { 5, 3, 60, 736 },
			["Вялыйпаладин|flamegor"] = { 0, 8, -40, 643 },
			["Thepríest|mirage-raceway"] = { 4, 3, -7, 675 },
			["Ÿûÿûÿûÿûÿûÿû|shekzeer"] = { 4, 3, 69, 675 },
			["Crazyskill|shekzeer"] = { 1, 3, 7, 876 },
			["Icantrap|shekzeer"] = { 3, 1, 34, 559 },
			["Izzyb|shekzeer"] = { 1, 3, 20, 638 },
			["Kream|shekzeer"] = { 3, 1, 35, 527 },
			["Seera|shekzeer"] = { 2, 2, 5, 748 },
			["Цианидвектор|flamegor"] = { 1, 3, 9, 876 },
			["Bakomba|shekzeer"] = { 3, 0, 22, 777 },
			["Flárin|shekzeer"] = { 3, 0, 21, 768 },
			["Hapless|everlook"] = { 2, 1, 11, 815 },
			["Jeffkaplan|shekzeer"] = { 3, 0, 61, 527 },
			["Luxzys|shekzeer"] = { 3, 0, 18, 527 },
			["Marlk|shekzeer"] = { 1, 2, -3, 802 },
			["Thugzilla|shekzeer"] = { 1, 2, 10, 618 },
			["Ivonsa|garalon"] = { 0, 2, -25, 815 },
			["Yezze|shekzeer"] = { 2, 0, 13, 773 },
			["Bradorn|shekzeer"] = { 1, 0, 16, 983 },
			["Cavernicola|garalon"] = { 1, 0, 11, 986 },
			["Dersdog|shekzeer"] = { 1, 0, 8, 347 },
			["Filmar|shekzeer"] = { 0, 1, 0, 527 },
			["Sangore|auberdine"] = { 0, 1, -6, 997 },
		},
	},
}

