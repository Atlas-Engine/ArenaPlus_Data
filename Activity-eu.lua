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
	built = 1796954428,
	builtText = "2026-12-10 09:00 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Biggestegoeu|shekzeer"] = { 7, 6, -35, 41 },
			["Yhwatch|shekzeer"] = { 7, 6, -18, 40 },
			["Gavno|shekzeer"] = { 8, 4, -7, 38 },
			["ßonnießlue|shekzeer"] = { 4, 4, -25, 42 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Frannkytv|shekzeer"] = { 15, 19, 81, 67 },
			["Betix|shekzeer"] = { 13, 15, 95, 89 },
			["Biggestegoeu|shekzeer"] = { 16, 11, -63, 41 },
			["Yhwatch|shekzeer"] = { 16, 11, -30, 40 },
			["ßonnießlue|shekzeer"] = { 16, 9, -9, 42 },
			["Momeny|norushen"] = { 7, 12, 38, 131 },
			["Zerback|norushen"] = { 7, 12, 23, 131 },
			["Savexx|shekzeer"] = { 8, 8, 0, 118 },
			["Gavno|shekzeer"] = { 11, 4, 4, 38 },
			["Karnex|shekzeer"] = { 5, 5, -4, 167 },
			["Kream|shekzeer"] = { 3, 1, 35, 167 },
			["Jeffkaplan|shekzeer"] = { 3, 0, 61, 167 },
			["Luxzys|shekzeer"] = { 3, 0, 18, 167 },
			["Sírpressheal|auberdine"] = { 1, 2, -6, 145 },
			["Filmar|shekzeer"] = { 0, 1, 0, 167 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Frannkytv|shekzeer"] = { 15, 21, 75, 67 },
			["Betix|shekzeer"] = { 13, 15, 95, 89 },
			["Biggestegoeu|shekzeer"] = { 16, 11, -63, 41 },
			["Yhwatch|shekzeer"] = { 16, 11, -30, 40 },
			["ßonnießlue|shekzeer"] = { 16, 9, -9, 42 },
			["Momeny|norushen"] = { 7, 12, 38, 131 },
			["Zerback|norushen"] = { 7, 12, 23, 131 },
			["Savexx|shekzeer"] = { 8, 8, 0, 118 },
			["Brazqrx|shekzeer"] = { 7, 8, 9, 248 },
			["Gavno|shekzeer"] = { 11, 4, 4, 38 },
			["Derxibro|shekzeer"] = { 5, 5, 2, 235 },
			["Jakamaestro|shekzeer"] = { 5, 5, -37, 200 },
			["Karnex|shekzeer"] = { 5, 5, -4, 167 },
			["Вялыйпаладин|flamegor"] = { 0, 8, -40, 283 },
			["Angrycubanx|shekzeer"] = { 5, 2, 9, 268 },
			["Qwanya|shekzeer"] = { 5, 2, 18, 244 },
			["Thepríest|mirage-raceway"] = { 4, 3, -7, 315 },
			["Ÿûÿûÿûÿûÿûÿû|shekzeer"] = { 4, 3, 69, 315 },
			["Icantrap|shekzeer"] = { 3, 1, 34, 199 },
			["Izzyb|shekzeer"] = { 1, 3, 20, 278 },
			["Kream|shekzeer"] = { 3, 1, 35, 167 },
			["Jeffkaplan|shekzeer"] = { 3, 0, 61, 167 },
			["Luxzys|shekzeer"] = { 3, 0, 18, 167 },
			["Sírpressheal|auberdine"] = { 1, 2, -6, 145 },
			["Thugzilla|shekzeer"] = { 1, 2, 10, 258 },
			["Filmar|shekzeer"] = { 0, 1, 0, 167 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Frannkytv|shekzeer"] = { 16, 26, 58, 67 },
			["Betix|shekzeer"] = { 14, 18, 96, 89 },
			["Biggestegoeu|shekzeer"] = { 16, 11, -63, 41 },
			["Yhwatch|shekzeer"] = { 16, 11, -30, 40 },
			["ßonnießlue|shekzeer"] = { 16, 9, -9, 42 },
			["Momeny|norushen"] = { 7, 12, 38, 131 },
			["Zerback|norushen"] = { 7, 12, 23, 131 },
			["Brazqrx|shekzeer"] = { 8, 10, 4, 248 },
			["Savexx|shekzeer"] = { 8, 8, 0, 118 },
			["Gavno|shekzeer"] = { 11, 4, 4, 38 },
			["Angrycubanx|shekzeer"] = { 8, 3, 1, 268 },
			["Qwanya|shekzeer"] = { 8, 3, 14, 244 },
			["Derxibro|shekzeer"] = { 5, 5, 2, 235 },
			["Jakamaestro|shekzeer"] = { 5, 5, -37, 200 },
			["Karnex|shekzeer"] = { 5, 5, -4, 167 },
			["Sírpressheal|auberdine"] = { 5, 5, 12, 145 },
			["Froheostern|shekzeer"] = { 5, 3, 2, 377 },
			["Sugarbear|shekzeer"] = { 5, 3, 60, 376 },
			["Вялыйпаладин|flamegor"] = { 0, 8, -40, 283 },
			["Thepríest|mirage-raceway"] = { 4, 3, -7, 315 },
			["Ÿûÿûÿûÿûÿûÿû|shekzeer"] = { 4, 3, 69, 315 },
			["Crazyskill|shekzeer"] = { 1, 3, 7, 516 },
			["Icantrap|shekzeer"] = { 3, 1, 34, 199 },
			["Izzyb|shekzeer"] = { 1, 3, 20, 278 },
			["Kream|shekzeer"] = { 3, 1, 35, 167 },
			["Seera|shekzeer"] = { 2, 2, 5, 388 },
			["Цианидвектор|flamegor"] = { 1, 3, 9, 516 },
			["Bakomba|shekzeer"] = { 3, 0, 22, 417 },
			["Flárin|shekzeer"] = { 3, 0, 21, 408 },
			["Hapless|everlook"] = { 2, 1, 11, 456 },
			["Jeffkaplan|shekzeer"] = { 3, 0, 61, 167 },
			["Luxzys|shekzeer"] = { 3, 0, 18, 167 },
			["Marlk|shekzeer"] = { 1, 2, -3, 442 },
			["Thugzilla|shekzeer"] = { 1, 2, 10, 258 },
			["Ivonsa|garalon"] = { 0, 2, -25, 455 },
			["Yezze|shekzeer"] = { 2, 0, 13, 414 },
			["Bradorn|shekzeer"] = { 1, 0, 16, 623 },
			["Cavernicola|garalon"] = { 1, 0, 11, 626 },
			["Filmar|shekzeer"] = { 0, 1, 0, 167 },
			["Sangore|auberdine"] = { 0, 1, -6, 637 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Frannkytv|shekzeer"] = { 16, 26, 58, 67 },
			["Betix|shekzeer"] = { 14, 18, 96, 89 },
			["Biggestegoeu|shekzeer"] = { 16, 11, -63, 41 },
			["Yhwatch|shekzeer"] = { 16, 11, -30, 40 },
			["ßonnießlue|shekzeer"] = { 16, 9, -9, 42 },
			["Momeny|norushen"] = { 7, 12, 38, 131 },
			["Savexx|shekzeer"] = { 8, 11, -19, 118 },
			["Zerback|norushen"] = { 7, 12, 23, 131 },
			["Brazqrx|shekzeer"] = { 8, 10, 4, 248 },
			["Gavno|shekzeer"] = { 11, 4, 4, 38 },
			["Angrycubanx|shekzeer"] = { 8, 3, 1, 268 },
			["Qwanya|shekzeer"] = { 8, 3, 14, 244 },
			["Derxibro|shekzeer"] = { 5, 5, 2, 235 },
			["Jakamaestro|shekzeer"] = { 5, 5, -37, 200 },
			["Karnex|shekzeer"] = { 5, 5, -4, 167 },
			["Sírpressheal|auberdine"] = { 5, 5, 12, 145 },
			["Froheostern|shekzeer"] = { 5, 3, 2, 377 },
			["Sugarbear|shekzeer"] = { 5, 3, 60, 376 },
			["Вялыйпаладин|flamegor"] = { 0, 8, -40, 283 },
			["Thepríest|mirage-raceway"] = { 4, 3, -7, 315 },
			["Ÿûÿûÿûÿûÿûÿû|shekzeer"] = { 4, 3, 69, 315 },
			["Crazyskill|shekzeer"] = { 1, 3, 7, 516 },
			["Icantrap|shekzeer"] = { 3, 1, 34, 199 },
			["Izzyb|shekzeer"] = { 1, 3, 20, 278 },
			["Kream|shekzeer"] = { 3, 1, 35, 167 },
			["Seera|shekzeer"] = { 2, 2, 5, 388 },
			["Цианидвектор|flamegor"] = { 1, 3, 9, 516 },
			["Bakomba|shekzeer"] = { 3, 0, 22, 417 },
			["Flárin|shekzeer"] = { 3, 0, 21, 408 },
			["Hapless|everlook"] = { 2, 1, 11, 456 },
			["Jeffkaplan|shekzeer"] = { 3, 0, 61, 167 },
			["Luxzys|shekzeer"] = { 3, 0, 18, 167 },
			["Marlk|shekzeer"] = { 1, 2, -3, 442 },
			["Thugzilla|shekzeer"] = { 1, 2, 10, 258 },
			["Ivonsa|garalon"] = { 0, 2, -25, 455 },
			["Yezze|shekzeer"] = { 2, 0, 13, 414 },
			["Bradorn|shekzeer"] = { 1, 0, 16, 623 },
			["Cavernicola|garalon"] = { 1, 0, 11, 626 },
			["Filmar|shekzeer"] = { 0, 1, 0, 167 },
			["Sangore|auberdine"] = { 0, 1, -6, 637 },
		},
	},
}

