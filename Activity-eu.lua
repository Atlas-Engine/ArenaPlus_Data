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
	built = 1796940022,
	builtText = "2026-12-10 05:00 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Brazqrx|shekzeer"] = { 7, 7, 15, 8 },
			["Вялыйпаладин|flamegor"] = { 0, 8, -40, 43 },
			["Angrycubanx|shekzeer"] = { 5, 2, 9, 28 },
			["Qwanya|shekzeer"] = { 5, 2, 18, 3 },
			["Izzyb|shekzeer"] = { 1, 3, 20, 38 },
			["Thugzilla|shekzeer"] = { 1, 2, 10, 18 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Brazqrx|shekzeer"] = { 7, 8, 9, 8 },
			["Froheostern|shekzeer"] = { 5, 3, 2, 137 },
			["Sugarbear|shekzeer"] = { 5, 3, 60, 136 },
			["Вялыйпаладин|flamegor"] = { 0, 8, -40, 43 },
			["Angrycubanx|shekzeer"] = { 5, 2, 9, 28 },
			["Qwanya|shekzeer"] = { 5, 2, 18, 3 },
			["Sírpressheal|auberdine"] = { 4, 3, 18, 156 },
			["Thepríest|mirage-raceway"] = { 4, 3, -7, 75 },
			["Ÿûÿûÿûÿûÿûÿû|shekzeer"] = { 4, 3, 69, 75 },
			["Frannkytv|shekzeer"] = { 1, 5, -8, 107 },
			["Betix|shekzeer"] = { 1, 3, 1, 160 },
			["Izzyb|shekzeer"] = { 1, 3, 20, 38 },
			["Seera|shekzeer"] = { 2, 2, 5, 148 },
			["Bakomba|shekzeer"] = { 3, 0, 22, 176 },
			["Flárin|shekzeer"] = { 3, 0, 21, 168 },
			["Thugzilla|shekzeer"] = { 1, 2, 10, 18 },
			["Yezze|shekzeer"] = { 2, 0, 13, 173 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Brazqrx|shekzeer"] = { 8, 10, 4, 8 },
			["Angrycubanx|shekzeer"] = { 8, 3, 1, 28 },
			["Qwanya|shekzeer"] = { 8, 3, 14, 3 },
			["Frannkytv|shekzeer"] = { 1, 7, -23, 107 },
			["Froheostern|shekzeer"] = { 5, 3, 2, 137 },
			["Sugarbear|shekzeer"] = { 5, 3, 60, 136 },
			["Вялыйпаладин|flamegor"] = { 0, 8, -40, 43 },
			["Sírpressheal|auberdine"] = { 4, 3, 18, 156 },
			["Thepríest|mirage-raceway"] = { 4, 3, -7, 75 },
			["Ÿûÿûÿûÿûÿûÿû|shekzeer"] = { 4, 3, 69, 75 },
			["Betix|shekzeer"] = { 1, 3, 1, 160 },
			["Crazyskill|shekzeer"] = { 1, 3, 7, 276 },
			["Izzyb|shekzeer"] = { 1, 3, 20, 38 },
			["Seera|shekzeer"] = { 2, 2, 5, 148 },
			["Цианидвектор|flamegor"] = { 1, 3, 9, 276 },
			["Bakomba|shekzeer"] = { 3, 0, 22, 176 },
			["Flárin|shekzeer"] = { 3, 0, 21, 168 },
			["Hapless|everlook"] = { 2, 1, 11, 215 },
			["Marlk|shekzeer"] = { 1, 2, -3, 202 },
			["Thugzilla|shekzeer"] = { 1, 2, 10, 18 },
			["Ivonsa|garalon"] = { 0, 2, -25, 215 },
			["Yezze|shekzeer"] = { 2, 0, 13, 173 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Brazqrx|shekzeer"] = { 8, 10, 4, 8 },
			["Angrycubanx|shekzeer"] = { 8, 3, 1, 28 },
			["Qwanya|shekzeer"] = { 8, 3, 14, 3 },
			["Frannkytv|shekzeer"] = { 1, 7, -23, 107 },
			["Froheostern|shekzeer"] = { 5, 3, 2, 137 },
			["Sugarbear|shekzeer"] = { 5, 3, 60, 136 },
			["Вялыйпаладин|flamegor"] = { 0, 8, -40, 43 },
			["Sírpressheal|auberdine"] = { 4, 3, 18, 156 },
			["Thepríest|mirage-raceway"] = { 4, 3, -7, 75 },
			["Ÿûÿûÿûÿûÿûÿû|shekzeer"] = { 4, 3, 69, 75 },
			["Betix|shekzeer"] = { 1, 3, 1, 160 },
			["Crazyskill|shekzeer"] = { 1, 3, 7, 276 },
			["Izzyb|shekzeer"] = { 1, 3, 20, 38 },
			["Seera|shekzeer"] = { 2, 2, 5, 148 },
			["Цианидвектор|flamegor"] = { 1, 3, 9, 276 },
			["Bakomba|shekzeer"] = { 3, 0, 22, 176 },
			["Flárin|shekzeer"] = { 3, 0, 21, 168 },
			["Hapless|everlook"] = { 2, 1, 11, 215 },
			["Marlk|shekzeer"] = { 1, 2, -3, 202 },
			["Thugzilla|shekzeer"] = { 1, 2, 10, 18 },
			["Ivonsa|garalon"] = { 0, 2, -25, 215 },
			["Yezze|shekzeer"] = { 2, 0, 13, 173 },
			["Bradorn|shekzeer"] = { 1, 0, 16, 383 },
			["Cavernicola|garalon"] = { 1, 0, 11, 385 },
			["Sangore|auberdine"] = { 0, 1, -6, 397 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Frannkytv|shekzeer"] = { 4, 19, -41, 107 },
			["Savexx|shekzeer"] = { 10, 12, 12, 1187 },
			["Jakamaestro|shekzeer"] = { 15, 5, -18, 1269 },
			["Betix|shekzeer"] = { 4, 14, 4, 160 },
			["Brazqrx|shekzeer"] = { 8, 10, 4, 8 },
			["ßonnießlue|shekzeer"] = { 12, 1, 43, 1278 },
			["Angrycubanx|shekzeer"] = { 8, 3, 1, 28 },
			["Ayvara|shekzeer"] = { 5, 6, -18, 1424 },
			["Mythrugun|shekzeer"] = { 5, 6, -18, 1424 },
			["Qwanya|shekzeer"] = { 8, 3, 14, 3 },
			["Lilrooster|shekzeer"] = { 2, 7, -39, 1324 },
			["Froheostern|shekzeer"] = { 5, 3, 2, 137 },
			["Sugarbear|shekzeer"] = { 5, 3, 60, 136 },
			["Вялыйпаладин|flamegor"] = { 0, 8, -40, 43 },
			["Gitrdone|shekzeer"] = { 3, 4, 3, 1434 },
			["Sírpressheal|auberdine"] = { 4, 3, 18, 156 },
			["Thepríest|mirage-raceway"] = { 4, 3, -7, 75 },
			["Ÿûÿûÿûÿûÿûÿû|shekzeer"] = { 4, 3, 69, 75 },
			["Hitofzaza|shekzeer"] = { 4, 2, 24, 1436 },
			["Rainbowrïder|shekzeer"] = { 3, 2, 20, 1434 },
			["Crazyskill|shekzeer"] = { 1, 3, 7, 276 },
			["Izzyb|shekzeer"] = { 1, 3, 20, 38 },
			["Seera|shekzeer"] = { 2, 2, 5, 148 },
			["Цианидвектор|flamegor"] = { 1, 3, 9, 276 },
			["Bakomba|shekzeer"] = { 3, 0, 22, 176 },
			["Flárin|shekzeer"] = { 3, 0, 21, 168 },
			["Hapless|everlook"] = { 2, 1, 11, 215 },
			["Marlk|shekzeer"] = { 1, 2, -3, 202 },
			["Thugzilla|shekzeer"] = { 1, 2, 10, 18 },
			["Ivonsa|garalon"] = { 0, 2, -25, 215 },
			["Yezze|shekzeer"] = { 2, 0, 13, 173 },
			["Bradorn|shekzeer"] = { 1, 0, 16, 383 },
			["Cavernicola|garalon"] = { 1, 0, 11, 385 },
			["Ineo|shekzeer"] = { 0, 1, -2, 1367 },
			["Sangore|auberdine"] = { 0, 1, -6, 397 },
		},
	},
}

