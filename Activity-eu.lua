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
	built = 1796979624,
	builtText = "2026-12-11 04:00 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Frannkytv|shekzeer"] = { 15, 19, 81, 487 },
			["Betix|shekzeer"] = { 13, 15, 95, 509 },
			["Biggestegoeu|shekzeer"] = { 16, 11, -63, 461 },
			["Yhwatch|shekzeer"] = { 16, 11, -30, 460 },
			["ßonnießlue|shekzeer"] = { 16, 9, -9, 462 },
			["Momeny|norushen"] = { 7, 12, 38, 551 },
			["Zerback|norushen"] = { 7, 12, 23, 551 },
			["Savexx|shekzeer"] = { 8, 8, 0, 538 },
			["Gavno|shekzeer"] = { 11, 4, 4, 458 },
			["Brazqrx|shekzeer"] = { 7, 7, 15, 668 },
			["Derxibro|shekzeer"] = { 5, 5, 2, 655 },
			["Jakamaestro|shekzeer"] = { 5, 5, -37, 620 },
			["Karnex|shekzeer"] = { 5, 5, -4, 587 },
			["Вялыйпаладин|flamegor"] = { 0, 8, -40, 703 },
			["Angrycubanx|shekzeer"] = { 5, 2, 9, 688 },
			["Qwanya|shekzeer"] = { 5, 2, 18, 663 },
			["Icantrap|shekzeer"] = { 3, 1, 34, 619 },
			["Izzyb|shekzeer"] = { 1, 3, 20, 698 },
			["Kream|shekzeer"] = { 3, 1, 35, 587 },
			["Jeffkaplan|shekzeer"] = { 3, 0, 61, 587 },
			["Luxzys|shekzeer"] = { 3, 0, 18, 587 },
			["Sírpressheal|auberdine"] = { 1, 2, -6, 565 },
			["Thugzilla|shekzeer"] = { 1, 2, 10, 678 },
			["Dersdog|shekzeer"] = { 1, 0, 8, 407 },
			["Filmar|shekzeer"] = { 0, 1, 0, 587 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Frannkytv|shekzeer"] = { 16, 26, 58, 487 },
			["Betix|shekzeer"] = { 14, 18, 96, 509 },
			["Biggestegoeu|shekzeer"] = { 16, 11, -63, 461 },
			["Yhwatch|shekzeer"] = { 16, 11, -30, 460 },
			["ßonnießlue|shekzeer"] = { 16, 9, -9, 462 },
			["Momeny|norushen"] = { 7, 12, 38, 551 },
			["Zerback|norushen"] = { 7, 12, 23, 551 },
			["Brazqrx|shekzeer"] = { 8, 10, 4, 668 },
			["Savexx|shekzeer"] = { 8, 8, 0, 538 },
			["Gavno|shekzeer"] = { 11, 4, 4, 458 },
			["Angrycubanx|shekzeer"] = { 8, 3, 1, 688 },
			["Qwanya|shekzeer"] = { 8, 3, 14, 663 },
			["Derxibro|shekzeer"] = { 5, 5, 2, 655 },
			["Jakamaestro|shekzeer"] = { 5, 5, -37, 620 },
			["Karnex|shekzeer"] = { 5, 5, -4, 587 },
			["Sírpressheal|auberdine"] = { 5, 5, 12, 565 },
			["Froheostern|shekzeer"] = { 5, 3, 2, 797 },
			["Sugarbear|shekzeer"] = { 5, 3, 60, 796 },
			["Вялыйпаладин|flamegor"] = { 0, 8, -40, 703 },
			["Thepríest|mirage-raceway"] = { 4, 3, -7, 735 },
			["Ÿûÿûÿûÿûÿûÿû|shekzeer"] = { 4, 3, 69, 735 },
			["Crazyskill|shekzeer"] = { 1, 3, 7, 936 },
			["Icantrap|shekzeer"] = { 3, 1, 34, 619 },
			["Izzyb|shekzeer"] = { 1, 3, 20, 698 },
			["Kream|shekzeer"] = { 3, 1, 35, 587 },
			["Seera|shekzeer"] = { 2, 2, 5, 808 },
			["Цианидвектор|flamegor"] = { 1, 3, 9, 936 },
			["Bakomba|shekzeer"] = { 3, 0, 22, 837 },
			["Flárin|shekzeer"] = { 3, 0, 21, 828 },
			["Hapless|everlook"] = { 2, 1, 11, 875 },
			["Jeffkaplan|shekzeer"] = { 3, 0, 61, 587 },
			["Luxzys|shekzeer"] = { 3, 0, 18, 587 },
			["Marlk|shekzeer"] = { 1, 2, -3, 862 },
			["Thugzilla|shekzeer"] = { 1, 2, 10, 678 },
			["Ivonsa|garalon"] = { 0, 2, -25, 875 },
			["Yezze|shekzeer"] = { 2, 0, 13, 833 },
			["Bradorn|shekzeer"] = { 1, 0, 16, 1043 },
			["Cavernicola|garalon"] = { 1, 0, 11, 1046 },
			["Dersdog|shekzeer"] = { 1, 0, 8, 407 },
			["Filmar|shekzeer"] = { 0, 1, 0, 587 },
			["Sangore|auberdine"] = { 0, 1, -6, 1057 },
		},
	},
}

