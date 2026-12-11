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
	built = 1796958025,
	builtText = "2026-12-10 10:00 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Dersdog|shekzeer"] = { 1, 0, 8, 47 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Biggestegoeu|shekzeer"] = { 7, 6, -35, 101 },
			["Yhwatch|shekzeer"] = { 7, 6, -18, 100 },
			["Gavno|shekzeer"] = { 8, 4, -7, 98 },
			["Betix|shekzeer"] = { 5, 4, 66, 149 },
			["Frannkytv|shekzeer"] = { 5, 4, 56, 127 },
			["ßonnießlue|shekzeer"] = { 4, 4, -25, 102 },
			["Savexx|shekzeer"] = { 0, 2, -24, 178 },
			["Dersdog|shekzeer"] = { 1, 0, 8, 47 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Frannkytv|shekzeer"] = { 15, 19, 81, 127 },
			["Betix|shekzeer"] = { 13, 15, 95, 149 },
			["Biggestegoeu|shekzeer"] = { 16, 11, -63, 101 },
			["Yhwatch|shekzeer"] = { 16, 11, -30, 100 },
			["ßonnießlue|shekzeer"] = { 16, 9, -9, 102 },
			["Momeny|norushen"] = { 7, 12, 38, 191 },
			["Zerback|norushen"] = { 7, 12, 23, 191 },
			["Savexx|shekzeer"] = { 8, 8, 0, 178 },
			["Gavno|shekzeer"] = { 11, 4, 4, 98 },
			["Brazqrx|shekzeer"] = { 7, 7, 15, 308 },
			["Derxibro|shekzeer"] = { 5, 5, 2, 295 },
			["Jakamaestro|shekzeer"] = { 5, 5, -37, 260 },
			["Karnex|shekzeer"] = { 5, 5, -4, 227 },
			["Вялыйпаладин|flamegor"] = { 0, 8, -40, 343 },
			["Angrycubanx|shekzeer"] = { 5, 2, 9, 328 },
			["Qwanya|shekzeer"] = { 5, 2, 18, 303 },
			["Icantrap|shekzeer"] = { 3, 1, 34, 259 },
			["Izzyb|shekzeer"] = { 1, 3, 20, 338 },
			["Kream|shekzeer"] = { 3, 1, 35, 227 },
			["Jeffkaplan|shekzeer"] = { 3, 0, 61, 227 },
			["Luxzys|shekzeer"] = { 3, 0, 18, 227 },
			["Sírpressheal|auberdine"] = { 1, 2, -6, 205 },
			["Thugzilla|shekzeer"] = { 1, 2, 10, 318 },
			["Dersdog|shekzeer"] = { 1, 0, 8, 47 },
			["Filmar|shekzeer"] = { 0, 1, 0, 227 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Frannkytv|shekzeer"] = { 16, 26, 58, 127 },
			["Betix|shekzeer"] = { 14, 18, 96, 149 },
			["Biggestegoeu|shekzeer"] = { 16, 11, -63, 101 },
			["Yhwatch|shekzeer"] = { 16, 11, -30, 100 },
			["ßonnießlue|shekzeer"] = { 16, 9, -9, 102 },
			["Momeny|norushen"] = { 7, 12, 38, 191 },
			["Zerback|norushen"] = { 7, 12, 23, 191 },
			["Brazqrx|shekzeer"] = { 8, 10, 4, 308 },
			["Savexx|shekzeer"] = { 8, 8, 0, 178 },
			["Gavno|shekzeer"] = { 11, 4, 4, 98 },
			["Angrycubanx|shekzeer"] = { 8, 3, 1, 328 },
			["Qwanya|shekzeer"] = { 8, 3, 14, 303 },
			["Derxibro|shekzeer"] = { 5, 5, 2, 295 },
			["Jakamaestro|shekzeer"] = { 5, 5, -37, 260 },
			["Karnex|shekzeer"] = { 5, 5, -4, 227 },
			["Sírpressheal|auberdine"] = { 5, 5, 12, 205 },
			["Froheostern|shekzeer"] = { 5, 3, 2, 437 },
			["Sugarbear|shekzeer"] = { 5, 3, 60, 436 },
			["Вялыйпаладин|flamegor"] = { 0, 8, -40, 343 },
			["Thepríest|mirage-raceway"] = { 4, 3, -7, 375 },
			["Ÿûÿûÿûÿûÿûÿû|shekzeer"] = { 4, 3, 69, 375 },
			["Crazyskill|shekzeer"] = { 1, 3, 7, 576 },
			["Icantrap|shekzeer"] = { 3, 1, 34, 259 },
			["Izzyb|shekzeer"] = { 1, 3, 20, 338 },
			["Kream|shekzeer"] = { 3, 1, 35, 227 },
			["Seera|shekzeer"] = { 2, 2, 5, 448 },
			["Цианидвектор|flamegor"] = { 1, 3, 9, 576 },
			["Bakomba|shekzeer"] = { 3, 0, 22, 477 },
			["Flárin|shekzeer"] = { 3, 0, 21, 468 },
			["Hapless|everlook"] = { 2, 1, 11, 515 },
			["Jeffkaplan|shekzeer"] = { 3, 0, 61, 227 },
			["Luxzys|shekzeer"] = { 3, 0, 18, 227 },
			["Marlk|shekzeer"] = { 1, 2, -3, 502 },
			["Thugzilla|shekzeer"] = { 1, 2, 10, 318 },
			["Ivonsa|garalon"] = { 0, 2, -25, 515 },
			["Yezze|shekzeer"] = { 2, 0, 13, 473 },
			["Bradorn|shekzeer"] = { 1, 0, 16, 683 },
			["Cavernicola|garalon"] = { 1, 0, 11, 686 },
			["Dersdog|shekzeer"] = { 1, 0, 8, 47 },
			["Filmar|shekzeer"] = { 0, 1, 0, 227 },
			["Sangore|auberdine"] = { 0, 1, -6, 697 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Frannkytv|shekzeer"] = { 16, 26, 58, 127 },
			["Betix|shekzeer"] = { 14, 18, 96, 149 },
			["Biggestegoeu|shekzeer"] = { 16, 11, -63, 101 },
			["Yhwatch|shekzeer"] = { 16, 11, -30, 100 },
			["ßonnießlue|shekzeer"] = { 16, 9, -9, 102 },
			["Momeny|norushen"] = { 7, 12, 38, 191 },
			["Zerback|norushen"] = { 7, 12, 23, 191 },
			["Brazqrx|shekzeer"] = { 8, 10, 4, 308 },
			["Savexx|shekzeer"] = { 8, 8, 0, 178 },
			["Gavno|shekzeer"] = { 11, 4, 4, 98 },
			["Angrycubanx|shekzeer"] = { 8, 3, 1, 328 },
			["Qwanya|shekzeer"] = { 8, 3, 14, 303 },
			["Derxibro|shekzeer"] = { 5, 5, 2, 295 },
			["Jakamaestro|shekzeer"] = { 5, 5, -37, 260 },
			["Karnex|shekzeer"] = { 5, 5, -4, 227 },
			["Sírpressheal|auberdine"] = { 5, 5, 12, 205 },
			["Froheostern|shekzeer"] = { 5, 3, 2, 437 },
			["Sugarbear|shekzeer"] = { 5, 3, 60, 436 },
			["Вялыйпаладин|flamegor"] = { 0, 8, -40, 343 },
			["Thepríest|mirage-raceway"] = { 4, 3, -7, 375 },
			["Ÿûÿûÿûÿûÿûÿû|shekzeer"] = { 4, 3, 69, 375 },
			["Crazyskill|shekzeer"] = { 1, 3, 7, 576 },
			["Icantrap|shekzeer"] = { 3, 1, 34, 259 },
			["Izzyb|shekzeer"] = { 1, 3, 20, 338 },
			["Kream|shekzeer"] = { 3, 1, 35, 227 },
			["Seera|shekzeer"] = { 2, 2, 5, 448 },
			["Цианидвектор|flamegor"] = { 1, 3, 9, 576 },
			["Bakomba|shekzeer"] = { 3, 0, 22, 477 },
			["Flárin|shekzeer"] = { 3, 0, 21, 468 },
			["Hapless|everlook"] = { 2, 1, 11, 515 },
			["Jeffkaplan|shekzeer"] = { 3, 0, 61, 227 },
			["Luxzys|shekzeer"] = { 3, 0, 18, 227 },
			["Marlk|shekzeer"] = { 1, 2, -3, 502 },
			["Thugzilla|shekzeer"] = { 1, 2, 10, 318 },
			["Ivonsa|garalon"] = { 0, 2, -25, 515 },
			["Yezze|shekzeer"] = { 2, 0, 13, 473 },
			["Bradorn|shekzeer"] = { 1, 0, 16, 683 },
			["Cavernicola|garalon"] = { 1, 0, 11, 686 },
			["Dersdog|shekzeer"] = { 1, 0, 8, 47 },
			["Filmar|shekzeer"] = { 0, 1, 0, 227 },
			["Sangore|auberdine"] = { 0, 1, -6, 697 },
		},
	},
}

