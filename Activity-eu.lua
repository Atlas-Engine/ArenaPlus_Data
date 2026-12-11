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
	built = 1796968823,
	builtText = "2026-12-11 01:00 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Biggestegoeu|shekzeer"] = { 7, 6, -35, 281 },
			["Yhwatch|shekzeer"] = { 7, 6, -18, 280 },
			["Gavno|shekzeer"] = { 8, 4, -7, 278 },
			["Betix|shekzeer"] = { 5, 4, 66, 329 },
			["Frannkytv|shekzeer"] = { 5, 4, 56, 307 },
			["ßonnießlue|shekzeer"] = { 4, 4, -25, 282 },
			["Savexx|shekzeer"] = { 0, 2, -24, 358 },
			["Dersdog|shekzeer"] = { 1, 0, 8, 227 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Frannkytv|shekzeer"] = { 16, 26, 58, 307 },
			["Betix|shekzeer"] = { 14, 18, 96, 329 },
			["Biggestegoeu|shekzeer"] = { 16, 11, -63, 281 },
			["Yhwatch|shekzeer"] = { 16, 11, -30, 280 },
			["ßonnießlue|shekzeer"] = { 16, 9, -9, 282 },
			["Momeny|norushen"] = { 7, 12, 38, 371 },
			["Zerback|norushen"] = { 7, 12, 23, 371 },
			["Brazqrx|shekzeer"] = { 8, 10, 4, 488 },
			["Savexx|shekzeer"] = { 8, 8, 0, 358 },
			["Gavno|shekzeer"] = { 11, 4, 4, 278 },
			["Derxibro|shekzeer"] = { 5, 5, 2, 475 },
			["Jakamaestro|shekzeer"] = { 5, 5, -37, 440 },
			["Karnex|shekzeer"] = { 5, 5, -4, 407 },
			["Sírpressheal|auberdine"] = { 5, 5, 12, 385 },
			["Froheostern|shekzeer"] = { 5, 3, 2, 617 },
			["Sugarbear|shekzeer"] = { 5, 3, 60, 616 },
			["Вялыйпаладин|flamegor"] = { 0, 8, -40, 523 },
			["Angrycubanx|shekzeer"] = { 5, 2, 9, 508 },
			["Qwanya|shekzeer"] = { 5, 2, 18, 483 },
			["Thepríest|mirage-raceway"] = { 4, 3, -7, 555 },
			["Ÿûÿûÿûÿûÿûÿû|shekzeer"] = { 4, 3, 69, 555 },
			["Icantrap|shekzeer"] = { 3, 1, 34, 439 },
			["Izzyb|shekzeer"] = { 1, 3, 20, 518 },
			["Kream|shekzeer"] = { 3, 1, 35, 407 },
			["Seera|shekzeer"] = { 2, 2, 5, 628 },
			["Bakomba|shekzeer"] = { 3, 0, 22, 656 },
			["Flárin|shekzeer"] = { 3, 0, 21, 648 },
			["Hapless|everlook"] = { 2, 1, 11, 695 },
			["Jeffkaplan|shekzeer"] = { 3, 0, 61, 407 },
			["Luxzys|shekzeer"] = { 3, 0, 18, 407 },
			["Marlk|shekzeer"] = { 1, 2, -3, 682 },
			["Thugzilla|shekzeer"] = { 1, 2, 10, 498 },
			["Ivonsa|garalon"] = { 0, 2, -25, 695 },
			["Yezze|shekzeer"] = { 2, 0, 13, 653 },
			["Dersdog|shekzeer"] = { 1, 0, 8, 227 },
			["Filmar|shekzeer"] = { 0, 1, 0, 407 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Frannkytv|shekzeer"] = { 16, 26, 58, 307 },
			["Betix|shekzeer"] = { 14, 18, 96, 329 },
			["Biggestegoeu|shekzeer"] = { 16, 11, -63, 281 },
			["Yhwatch|shekzeer"] = { 16, 11, -30, 280 },
			["ßonnießlue|shekzeer"] = { 16, 9, -9, 282 },
			["Momeny|norushen"] = { 7, 12, 38, 371 },
			["Zerback|norushen"] = { 7, 12, 23, 371 },
			["Brazqrx|shekzeer"] = { 8, 10, 4, 488 },
			["Savexx|shekzeer"] = { 8, 8, 0, 358 },
			["Gavno|shekzeer"] = { 11, 4, 4, 278 },
			["Angrycubanx|shekzeer"] = { 8, 3, 1, 508 },
			["Qwanya|shekzeer"] = { 8, 3, 14, 483 },
			["Derxibro|shekzeer"] = { 5, 5, 2, 475 },
			["Jakamaestro|shekzeer"] = { 5, 5, -37, 440 },
			["Karnex|shekzeer"] = { 5, 5, -4, 407 },
			["Sírpressheal|auberdine"] = { 5, 5, 12, 385 },
			["Froheostern|shekzeer"] = { 5, 3, 2, 617 },
			["Sugarbear|shekzeer"] = { 5, 3, 60, 616 },
			["Вялыйпаладин|flamegor"] = { 0, 8, -40, 523 },
			["Thepríest|mirage-raceway"] = { 4, 3, -7, 555 },
			["Ÿûÿûÿûÿûÿûÿû|shekzeer"] = { 4, 3, 69, 555 },
			["Crazyskill|shekzeer"] = { 1, 3, 7, 756 },
			["Icantrap|shekzeer"] = { 3, 1, 34, 439 },
			["Izzyb|shekzeer"] = { 1, 3, 20, 518 },
			["Kream|shekzeer"] = { 3, 1, 35, 407 },
			["Seera|shekzeer"] = { 2, 2, 5, 628 },
			["Цианидвектор|flamegor"] = { 1, 3, 9, 756 },
			["Bakomba|shekzeer"] = { 3, 0, 22, 656 },
			["Flárin|shekzeer"] = { 3, 0, 21, 648 },
			["Hapless|everlook"] = { 2, 1, 11, 695 },
			["Jeffkaplan|shekzeer"] = { 3, 0, 61, 407 },
			["Luxzys|shekzeer"] = { 3, 0, 18, 407 },
			["Marlk|shekzeer"] = { 1, 2, -3, 682 },
			["Thugzilla|shekzeer"] = { 1, 2, 10, 498 },
			["Ivonsa|garalon"] = { 0, 2, -25, 695 },
			["Yezze|shekzeer"] = { 2, 0, 13, 653 },
			["Bradorn|shekzeer"] = { 1, 0, 16, 863 },
			["Cavernicola|garalon"] = { 1, 0, 11, 866 },
			["Dersdog|shekzeer"] = { 1, 0, 8, 227 },
			["Filmar|shekzeer"] = { 0, 1, 0, 407 },
			["Sangore|auberdine"] = { 0, 1, -6, 877 },
		},
	},
}

