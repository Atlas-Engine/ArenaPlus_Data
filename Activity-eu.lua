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
	built = 1796961624,
	builtText = "2026-12-10 11:00 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Biggestegoeu|shekzeer"] = { 7, 6, -35, 161 },
			["Yhwatch|shekzeer"] = { 7, 6, -18, 160 },
			["Gavno|shekzeer"] = { 8, 4, -7, 158 },
			["ßonnießlue|shekzeer"] = { 4, 4, -25, 162 },
			["Dersdog|shekzeer"] = { 1, 0, 8, 107 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Frannkytv|shekzeer"] = { 15, 19, 81, 187 },
			["Betix|shekzeer"] = { 13, 15, 95, 209 },
			["Biggestegoeu|shekzeer"] = { 16, 11, -63, 161 },
			["Yhwatch|shekzeer"] = { 16, 11, -30, 160 },
			["ßonnießlue|shekzeer"] = { 16, 9, -9, 162 },
			["Momeny|norushen"] = { 7, 12, 38, 251 },
			["Zerback|norushen"] = { 7, 12, 23, 251 },
			["Savexx|shekzeer"] = { 8, 8, 0, 238 },
			["Gavno|shekzeer"] = { 11, 4, 4, 158 },
			["Derxibro|shekzeer"] = { 5, 5, 2, 355 },
			["Jakamaestro|shekzeer"] = { 5, 5, -37, 320 },
			["Karnex|shekzeer"] = { 5, 5, -4, 287 },
			["Icantrap|shekzeer"] = { 3, 1, 34, 319 },
			["Kream|shekzeer"] = { 3, 1, 35, 287 },
			["Jeffkaplan|shekzeer"] = { 3, 0, 61, 287 },
			["Luxzys|shekzeer"] = { 3, 0, 18, 287 },
			["Sírpressheal|auberdine"] = { 1, 2, -6, 265 },
			["Dersdog|shekzeer"] = { 1, 0, 8, 107 },
			["Filmar|shekzeer"] = { 0, 1, 0, 287 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Frannkytv|shekzeer"] = { 16, 26, 58, 187 },
			["Betix|shekzeer"] = { 14, 18, 96, 209 },
			["Biggestegoeu|shekzeer"] = { 16, 11, -63, 161 },
			["Yhwatch|shekzeer"] = { 16, 11, -30, 160 },
			["ßonnießlue|shekzeer"] = { 16, 9, -9, 162 },
			["Momeny|norushen"] = { 7, 12, 38, 251 },
			["Zerback|norushen"] = { 7, 12, 23, 251 },
			["Brazqrx|shekzeer"] = { 8, 10, 4, 368 },
			["Savexx|shekzeer"] = { 8, 8, 0, 238 },
			["Gavno|shekzeer"] = { 11, 4, 4, 158 },
			["Angrycubanx|shekzeer"] = { 8, 3, 1, 388 },
			["Qwanya|shekzeer"] = { 8, 3, 14, 363 },
			["Derxibro|shekzeer"] = { 5, 5, 2, 355 },
			["Jakamaestro|shekzeer"] = { 5, 5, -37, 320 },
			["Karnex|shekzeer"] = { 5, 5, -4, 287 },
			["Sírpressheal|auberdine"] = { 5, 5, 12, 265 },
			["Froheostern|shekzeer"] = { 5, 3, 2, 497 },
			["Sugarbear|shekzeer"] = { 5, 3, 60, 496 },
			["Вялыйпаладин|flamegor"] = { 0, 8, -40, 403 },
			["Thepríest|mirage-raceway"] = { 4, 3, -7, 435 },
			["Ÿûÿûÿûÿûÿûÿû|shekzeer"] = { 4, 3, 69, 435 },
			["Crazyskill|shekzeer"] = { 1, 3, 7, 636 },
			["Icantrap|shekzeer"] = { 3, 1, 34, 319 },
			["Izzyb|shekzeer"] = { 1, 3, 20, 398 },
			["Kream|shekzeer"] = { 3, 1, 35, 287 },
			["Seera|shekzeer"] = { 2, 2, 5, 508 },
			["Цианидвектор|flamegor"] = { 1, 3, 9, 636 },
			["Bakomba|shekzeer"] = { 3, 0, 22, 537 },
			["Flárin|shekzeer"] = { 3, 0, 21, 528 },
			["Hapless|everlook"] = { 2, 1, 11, 575 },
			["Jeffkaplan|shekzeer"] = { 3, 0, 61, 287 },
			["Luxzys|shekzeer"] = { 3, 0, 18, 287 },
			["Marlk|shekzeer"] = { 1, 2, -3, 562 },
			["Thugzilla|shekzeer"] = { 1, 2, 10, 378 },
			["Ivonsa|garalon"] = { 0, 2, -25, 575 },
			["Yezze|shekzeer"] = { 2, 0, 13, 533 },
			["Dersdog|shekzeer"] = { 1, 0, 8, 107 },
			["Filmar|shekzeer"] = { 0, 1, 0, 287 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Frannkytv|shekzeer"] = { 16, 26, 58, 187 },
			["Betix|shekzeer"] = { 14, 18, 96, 209 },
			["Biggestegoeu|shekzeer"] = { 16, 11, -63, 161 },
			["Yhwatch|shekzeer"] = { 16, 11, -30, 160 },
			["ßonnießlue|shekzeer"] = { 16, 9, -9, 162 },
			["Momeny|norushen"] = { 7, 12, 38, 251 },
			["Zerback|norushen"] = { 7, 12, 23, 251 },
			["Brazqrx|shekzeer"] = { 8, 10, 4, 368 },
			["Savexx|shekzeer"] = { 8, 8, 0, 238 },
			["Gavno|shekzeer"] = { 11, 4, 4, 158 },
			["Angrycubanx|shekzeer"] = { 8, 3, 1, 388 },
			["Qwanya|shekzeer"] = { 8, 3, 14, 363 },
			["Derxibro|shekzeer"] = { 5, 5, 2, 355 },
			["Jakamaestro|shekzeer"] = { 5, 5, -37, 320 },
			["Karnex|shekzeer"] = { 5, 5, -4, 287 },
			["Sírpressheal|auberdine"] = { 5, 5, 12, 265 },
			["Froheostern|shekzeer"] = { 5, 3, 2, 497 },
			["Sugarbear|shekzeer"] = { 5, 3, 60, 496 },
			["Вялыйпаладин|flamegor"] = { 0, 8, -40, 403 },
			["Thepríest|mirage-raceway"] = { 4, 3, -7, 435 },
			["Ÿûÿûÿûÿûÿûÿû|shekzeer"] = { 4, 3, 69, 435 },
			["Crazyskill|shekzeer"] = { 1, 3, 7, 636 },
			["Icantrap|shekzeer"] = { 3, 1, 34, 319 },
			["Izzyb|shekzeer"] = { 1, 3, 20, 398 },
			["Kream|shekzeer"] = { 3, 1, 35, 287 },
			["Seera|shekzeer"] = { 2, 2, 5, 508 },
			["Цианидвектор|flamegor"] = { 1, 3, 9, 636 },
			["Bakomba|shekzeer"] = { 3, 0, 22, 537 },
			["Flárin|shekzeer"] = { 3, 0, 21, 528 },
			["Hapless|everlook"] = { 2, 1, 11, 575 },
			["Jeffkaplan|shekzeer"] = { 3, 0, 61, 287 },
			["Luxzys|shekzeer"] = { 3, 0, 18, 287 },
			["Marlk|shekzeer"] = { 1, 2, -3, 562 },
			["Thugzilla|shekzeer"] = { 1, 2, 10, 378 },
			["Ivonsa|garalon"] = { 0, 2, -25, 575 },
			["Yezze|shekzeer"] = { 2, 0, 13, 533 },
			["Bradorn|shekzeer"] = { 1, 0, 16, 743 },
			["Cavernicola|garalon"] = { 1, 0, 11, 746 },
			["Dersdog|shekzeer"] = { 1, 0, 8, 107 },
			["Filmar|shekzeer"] = { 0, 1, 0, 287 },
			["Sangore|auberdine"] = { 0, 1, -6, 757 },
		},
	},
}

