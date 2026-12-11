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
	built = 1796965227,
	builtText = "2026-12-11 12:00 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Dersdog|shekzeer"] = { 1, 0, 8, 167 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Frannkytv|shekzeer"] = { 15, 19, 81, 247 },
			["Betix|shekzeer"] = { 13, 15, 95, 269 },
			["Biggestegoeu|shekzeer"] = { 16, 11, -63, 221 },
			["Yhwatch|shekzeer"] = { 16, 11, -30, 220 },
			["ßonnießlue|shekzeer"] = { 16, 9, -9, 222 },
			["Momeny|norushen"] = { 7, 12, 38, 311 },
			["Zerback|norushen"] = { 7, 12, 23, 311 },
			["Savexx|shekzeer"] = { 8, 8, 0, 298 },
			["Gavno|shekzeer"] = { 11, 4, 4, 218 },
			["Karnex|shekzeer"] = { 5, 5, -4, 347 },
			["Kream|shekzeer"] = { 3, 1, 35, 347 },
			["Jeffkaplan|shekzeer"] = { 3, 0, 61, 347 },
			["Luxzys|shekzeer"] = { 3, 0, 18, 347 },
			["Sírpressheal|auberdine"] = { 1, 2, -6, 325 },
			["Dersdog|shekzeer"] = { 1, 0, 8, 167 },
			["Filmar|shekzeer"] = { 0, 1, 0, 347 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Frannkytv|shekzeer"] = { 16, 26, 58, 247 },
			["Betix|shekzeer"] = { 14, 18, 96, 269 },
			["Biggestegoeu|shekzeer"] = { 16, 11, -63, 221 },
			["Yhwatch|shekzeer"] = { 16, 11, -30, 220 },
			["ßonnießlue|shekzeer"] = { 16, 9, -9, 222 },
			["Momeny|norushen"] = { 7, 12, 38, 311 },
			["Zerback|norushen"] = { 7, 12, 23, 311 },
			["Brazqrx|shekzeer"] = { 8, 10, 4, 428 },
			["Savexx|shekzeer"] = { 8, 8, 0, 298 },
			["Gavno|shekzeer"] = { 11, 4, 4, 218 },
			["Angrycubanx|shekzeer"] = { 8, 3, 1, 448 },
			["Qwanya|shekzeer"] = { 8, 3, 14, 423 },
			["Derxibro|shekzeer"] = { 5, 5, 2, 415 },
			["Jakamaestro|shekzeer"] = { 5, 5, -37, 380 },
			["Karnex|shekzeer"] = { 5, 5, -4, 347 },
			["Sírpressheal|auberdine"] = { 5, 5, 12, 325 },
			["Froheostern|shekzeer"] = { 5, 3, 2, 557 },
			["Sugarbear|shekzeer"] = { 5, 3, 60, 556 },
			["Вялыйпаладин|flamegor"] = { 0, 8, -40, 463 },
			["Thepríest|mirage-raceway"] = { 4, 3, -7, 495 },
			["Ÿûÿûÿûÿûÿûÿû|shekzeer"] = { 4, 3, 69, 495 },
			["Crazyskill|shekzeer"] = { 1, 3, 7, 696 },
			["Icantrap|shekzeer"] = { 3, 1, 34, 379 },
			["Izzyb|shekzeer"] = { 1, 3, 20, 458 },
			["Kream|shekzeer"] = { 3, 1, 35, 347 },
			["Seera|shekzeer"] = { 2, 2, 5, 568 },
			["Цианидвектор|flamegor"] = { 1, 3, 9, 696 },
			["Bakomba|shekzeer"] = { 3, 0, 22, 597 },
			["Flárin|shekzeer"] = { 3, 0, 21, 588 },
			["Hapless|everlook"] = { 2, 1, 11, 635 },
			["Jeffkaplan|shekzeer"] = { 3, 0, 61, 347 },
			["Luxzys|shekzeer"] = { 3, 0, 18, 347 },
			["Marlk|shekzeer"] = { 1, 2, -3, 622 },
			["Thugzilla|shekzeer"] = { 1, 2, 10, 438 },
			["Ivonsa|garalon"] = { 0, 2, -25, 635 },
			["Yezze|shekzeer"] = { 2, 0, 13, 594 },
			["Dersdog|shekzeer"] = { 1, 0, 8, 167 },
			["Filmar|shekzeer"] = { 0, 1, 0, 347 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Frannkytv|shekzeer"] = { 16, 26, 58, 247 },
			["Betix|shekzeer"] = { 14, 18, 96, 269 },
			["Biggestegoeu|shekzeer"] = { 16, 11, -63, 221 },
			["Yhwatch|shekzeer"] = { 16, 11, -30, 220 },
			["ßonnießlue|shekzeer"] = { 16, 9, -9, 222 },
			["Momeny|norushen"] = { 7, 12, 38, 311 },
			["Zerback|norushen"] = { 7, 12, 23, 311 },
			["Brazqrx|shekzeer"] = { 8, 10, 4, 428 },
			["Savexx|shekzeer"] = { 8, 8, 0, 298 },
			["Gavno|shekzeer"] = { 11, 4, 4, 218 },
			["Angrycubanx|shekzeer"] = { 8, 3, 1, 448 },
			["Qwanya|shekzeer"] = { 8, 3, 14, 423 },
			["Derxibro|shekzeer"] = { 5, 5, 2, 415 },
			["Jakamaestro|shekzeer"] = { 5, 5, -37, 380 },
			["Karnex|shekzeer"] = { 5, 5, -4, 347 },
			["Sírpressheal|auberdine"] = { 5, 5, 12, 325 },
			["Froheostern|shekzeer"] = { 5, 3, 2, 557 },
			["Sugarbear|shekzeer"] = { 5, 3, 60, 556 },
			["Вялыйпаладин|flamegor"] = { 0, 8, -40, 463 },
			["Thepríest|mirage-raceway"] = { 4, 3, -7, 495 },
			["Ÿûÿûÿûÿûÿûÿû|shekzeer"] = { 4, 3, 69, 495 },
			["Crazyskill|shekzeer"] = { 1, 3, 7, 696 },
			["Icantrap|shekzeer"] = { 3, 1, 34, 379 },
			["Izzyb|shekzeer"] = { 1, 3, 20, 458 },
			["Kream|shekzeer"] = { 3, 1, 35, 347 },
			["Seera|shekzeer"] = { 2, 2, 5, 568 },
			["Цианидвектор|flamegor"] = { 1, 3, 9, 696 },
			["Bakomba|shekzeer"] = { 3, 0, 22, 597 },
			["Flárin|shekzeer"] = { 3, 0, 21, 588 },
			["Hapless|everlook"] = { 2, 1, 11, 635 },
			["Jeffkaplan|shekzeer"] = { 3, 0, 61, 347 },
			["Luxzys|shekzeer"] = { 3, 0, 18, 347 },
			["Marlk|shekzeer"] = { 1, 2, -3, 622 },
			["Thugzilla|shekzeer"] = { 1, 2, 10, 438 },
			["Ivonsa|garalon"] = { 0, 2, -25, 635 },
			["Yezze|shekzeer"] = { 2, 0, 13, 594 },
			["Bradorn|shekzeer"] = { 1, 0, 16, 803 },
			["Cavernicola|garalon"] = { 1, 0, 11, 806 },
			["Dersdog|shekzeer"] = { 1, 0, 8, 167 },
			["Filmar|shekzeer"] = { 0, 1, 0, 347 },
			["Sangore|auberdine"] = { 0, 1, -6, 817 },
		},
	},
}

