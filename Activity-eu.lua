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
	built = 1796932830,
	builtText = "2026-12-10 03:00 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Froheostern|shekzeer"] = { 5, 3, 2, 17 },
			["Sugarbear|shekzeer"] = { 5, 3, 60, 16 },
			["Sírpressheal|auberdine"] = { 4, 3, 18, 36 },
			["Betix|shekzeer"] = { 1, 3, 1, 40 },
			["Frannkytv|shekzeer"] = { 1, 3, -2, 11 },
			["Seera|shekzeer"] = { 2, 2, 5, 29 },
			["Bakomba|shekzeer"] = { 3, 0, 22, 57 },
			["Flárin|shekzeer"] = { 3, 0, 21, 48 },
			["Yezze|shekzeer"] = { 2, 0, 13, 54 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Froheostern|shekzeer"] = { 5, 3, 2, 17 },
			["Sugarbear|shekzeer"] = { 5, 3, 60, 16 },
			["Sírpressheal|auberdine"] = { 4, 3, 18, 36 },
			["Frannkytv|shekzeer"] = { 1, 5, -17, 11 },
			["Angrycubanx|shekzeer"] = { 3, 1, -8, 146 },
			["Betix|shekzeer"] = { 1, 3, 1, 40 },
			["Crazyskill|shekzeer"] = { 1, 3, 7, 156 },
			["Qwanya|shekzeer"] = { 3, 1, -4, 146 },
			["Seera|shekzeer"] = { 2, 2, 5, 29 },
			["Цианидвектор|flamegor"] = { 1, 3, 9, 156 },
			["Bakomba|shekzeer"] = { 3, 0, 22, 57 },
			["Brazqrx|shekzeer"] = { 1, 2, -5, 82 },
			["Flárin|shekzeer"] = { 3, 0, 21, 48 },
			["Hapless|everlook"] = { 2, 1, 11, 96 },
			["Marlk|shekzeer"] = { 1, 2, -3, 82 },
			["Ivonsa|garalon"] = { 0, 2, -25, 95 },
			["Yezze|shekzeer"] = { 2, 0, 13, 54 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Froheostern|shekzeer"] = { 5, 3, 2, 17 },
			["Sugarbear|shekzeer"] = { 5, 3, 60, 16 },
			["Sírpressheal|auberdine"] = { 4, 3, 18, 36 },
			["Frannkytv|shekzeer"] = { 1, 5, -17, 11 },
			["Angrycubanx|shekzeer"] = { 3, 1, -8, 146 },
			["Betix|shekzeer"] = { 1, 3, 1, 40 },
			["Crazyskill|shekzeer"] = { 1, 3, 7, 156 },
			["Qwanya|shekzeer"] = { 3, 1, -4, 146 },
			["Seera|shekzeer"] = { 2, 2, 5, 29 },
			["Цианидвектор|flamegor"] = { 1, 3, 9, 156 },
			["Bakomba|shekzeer"] = { 3, 0, 22, 57 },
			["Brazqrx|shekzeer"] = { 1, 2, -5, 82 },
			["Flárin|shekzeer"] = { 3, 0, 21, 48 },
			["Hapless|everlook"] = { 2, 1, 11, 96 },
			["Marlk|shekzeer"] = { 1, 2, -3, 82 },
			["Ivonsa|garalon"] = { 0, 2, -25, 95 },
			["Yezze|shekzeer"] = { 2, 0, 13, 54 },
			["Bradorn|shekzeer"] = { 1, 0, 16, 263 },
			["Cavernicola|garalon"] = { 1, 0, 11, 266 },
			["Sangore|auberdine"] = { 0, 1, -6, 277 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Froheostern|shekzeer"] = { 5, 3, 2, 17 },
			["Sugarbear|shekzeer"] = { 5, 3, 60, 16 },
			["Sírpressheal|auberdine"] = { 4, 3, 18, 36 },
			["Frannkytv|shekzeer"] = { 1, 5, -17, 11 },
			["Angrycubanx|shekzeer"] = { 3, 1, -8, 146 },
			["Betix|shekzeer"] = { 1, 3, 1, 40 },
			["Crazyskill|shekzeer"] = { 1, 3, 7, 156 },
			["Qwanya|shekzeer"] = { 3, 1, -4, 146 },
			["Seera|shekzeer"] = { 2, 2, 5, 29 },
			["Цианидвектор|flamegor"] = { 1, 3, 9, 156 },
			["Bakomba|shekzeer"] = { 3, 0, 22, 57 },
			["Brazqrx|shekzeer"] = { 1, 2, -5, 82 },
			["Flárin|shekzeer"] = { 3, 0, 21, 48 },
			["Hapless|everlook"] = { 2, 1, 11, 96 },
			["Marlk|shekzeer"] = { 1, 2, -3, 82 },
			["Ivonsa|garalon"] = { 0, 2, -25, 95 },
			["Yezze|shekzeer"] = { 2, 0, 13, 54 },
			["Bradorn|shekzeer"] = { 1, 0, 16, 263 },
			["Cavernicola|garalon"] = { 1, 0, 11, 266 },
			["Sangore|auberdine"] = { 0, 1, -6, 277 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Frannkytv|shekzeer"] = { 8, 25, -24, 11 },
			["Jakamaestro|shekzeer"] = { 17, 7, -32, 1150 },
			["ßonnießlue|shekzeer"] = { 17, 7, 12, 1158 },
			["Savexx|shekzeer"] = { 10, 12, 12, 1068 },
			["Betix|shekzeer"] = { 4, 14, 4, 40 },
			["Bakomba|shekzeer"] = { 13, 1, 78, 57 },
			["Flárin|shekzeer"] = { 13, 1, 72, 48 },
			["Hitofzaza|shekzeer"] = { 8, 5, 37, 1316 },
			["Sugarbear|shekzeer"] = { 7, 5, 88, 16 },
			["Ayvara|shekzeer"] = { 5, 6, -18, 1304 },
			["Mythrugun|shekzeer"] = { 5, 6, -18, 1304 },
			["Lilrooster|shekzeer"] = { 2, 7, -39, 1205 },
			["Froheostern|shekzeer"] = { 5, 3, 2, 17 },
			["Gitrdone|shekzeer"] = { 3, 4, 3, 1314 },
			["Lilfeather|shekzeer"] = { 6, 1, 78, 1383 },
			["Rainbowrïder|shekzeer"] = { 3, 4, 9, 1315 },
			["Sírpressheal|auberdine"] = { 4, 3, 18, 36 },
			["Cõmbustz|shekzeer"] = { 2, 3, -9, 1392 },
			["Rainbowrider|shekzeer"] = { 2, 3, -10, 1392 },
			["Angrycubanx|shekzeer"] = { 3, 1, -8, 146 },
			["Crazyskill|shekzeer"] = { 1, 3, 7, 156 },
			["Qwanya|shekzeer"] = { 3, 1, -4, 146 },
			["Rofmagex|mirage-raceway"] = { 1, 3, -22, 1428 },
			["Seera|shekzeer"] = { 2, 2, 5, 29 },
			["Цианидвектор|flamegor"] = { 1, 3, 9, 156 },
			["Brazqrx|shekzeer"] = { 1, 2, -5, 82 },
			["Hapless|everlook"] = { 2, 1, 11, 96 },
			["Marlk|shekzeer"] = { 1, 2, -3, 82 },
			["Ineo|shekzeer"] = { 0, 2, -5, 1248 },
			["Ivonsa|garalon"] = { 0, 2, -25, 95 },
			["Yezze|shekzeer"] = { 2, 0, 13, 54 },
			["Batix|shekzeer"] = { 0, 1, -6, 1388 },
			["Bradorn|shekzeer"] = { 1, 0, 16, 263 },
			["Cavernicola|garalon"] = { 1, 0, 11, 266 },
			["Cavitaas|ook-ook"] = { 1, 0, 4, 1374 },
			["Cavitas|everlook"] = { 1, 0, 12, 1396 },
			["Commitment|shekzeer"] = { 0, 1, -5, 1320 },
			["Psyçhosoçial|shekzeer"] = { 0, 1, -6, 1328 },
			["Sangore|auberdine"] = { 0, 1, -6, 277 },
			["Sixtyzen|everlook"] = { 1, 0, 5, 1374 },
			["Xuen|everlook"] = { 1, 0, 12, 1396 },
		},
	},
}

