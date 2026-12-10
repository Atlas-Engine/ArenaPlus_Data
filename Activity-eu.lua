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
	built = 1796929235,
	builtText = "2026-12-10 02:00 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Brazqrx|shekzeer"] = { 1, 2, -5, 22 },
			["Hapless|everlook"] = { 2, 1, 11, 36 },
			["Marlk|shekzeer"] = { 1, 2, -3, 22 },
			["Frannkytv|shekzeer"] = { 0, 2, -15, 26 },
			["Ivonsa|garalon"] = { 0, 2, -25, 36 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Angrycubanx|shekzeer"] = { 3, 1, -8, 86 },
			["Crazyskill|shekzeer"] = { 1, 3, 7, 96 },
			["Qwanya|shekzeer"] = { 3, 1, -4, 86 },
			["Цианидвектор|flamegor"] = { 1, 3, 9, 96 },
			["Brazqrx|shekzeer"] = { 1, 2, -5, 22 },
			["Hapless|everlook"] = { 2, 1, 11, 36 },
			["Marlk|shekzeer"] = { 1, 2, -3, 22 },
			["Frannkytv|shekzeer"] = { 0, 2, -15, 26 },
			["Ivonsa|garalon"] = { 0, 2, -25, 36 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Angrycubanx|shekzeer"] = { 3, 1, -8, 86 },
			["Crazyskill|shekzeer"] = { 1, 3, 7, 96 },
			["Qwanya|shekzeer"] = { 3, 1, -4, 86 },
			["Цианидвектор|flamegor"] = { 1, 3, 9, 96 },
			["Brazqrx|shekzeer"] = { 1, 2, -5, 22 },
			["Hapless|everlook"] = { 2, 1, 11, 36 },
			["Marlk|shekzeer"] = { 1, 2, -3, 22 },
			["Frannkytv|shekzeer"] = { 0, 2, -15, 26 },
			["Ivonsa|garalon"] = { 0, 2, -25, 36 },
			["Bradorn|shekzeer"] = { 1, 0, 16, 203 },
			["Cavernicola|garalon"] = { 1, 0, 11, 206 },
			["Sangore|auberdine"] = { 0, 1, -6, 217 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Angrycubanx|shekzeer"] = { 3, 1, -8, 86 },
			["Crazyskill|shekzeer"] = { 1, 3, 7, 96 },
			["Qwanya|shekzeer"] = { 3, 1, -4, 86 },
			["Цианидвектор|flamegor"] = { 1, 3, 9, 96 },
			["Brazqrx|shekzeer"] = { 1, 2, -5, 22 },
			["Hapless|everlook"] = { 2, 1, 11, 36 },
			["Marlk|shekzeer"] = { 1, 2, -3, 22 },
			["Frannkytv|shekzeer"] = { 0, 2, -15, 26 },
			["Ivonsa|garalon"] = { 0, 2, -25, 36 },
			["Bradorn|shekzeer"] = { 1, 0, 16, 203 },
			["Cavernicola|garalon"] = { 1, 0, 11, 206 },
			["Sangore|auberdine"] = { 0, 1, -6, 217 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Frannkytv|shekzeer"] = { 7, 22, -22, 26 },
			["Jakamaestro|shekzeer"] = { 17, 7, -32, 1090 },
			["ßonnießlue|shekzeer"] = { 17, 7, 12, 1098 },
			["Savexx|shekzeer"] = { 10, 12, 12, 1008 },
			["Betix|shekzeer"] = { 3, 11, 3, 1202 },
			["Hitofzaza|shekzeer"] = { 8, 5, 37, 1256 },
			["Ayvara|shekzeer"] = { 5, 6, -18, 1244 },
			["Bakomba|shekzeer"] = { 10, 1, 56, 1339 },
			["Flárin|shekzeer"] = { 10, 1, 51, 1338 },
			["Mythrugun|shekzeer"] = { 5, 6, -18, 1244 },
			["Lilrooster|shekzeer"] = { 2, 7, -39, 1145 },
			["Gitrdone|shekzeer"] = { 3, 4, 3, 1254 },
			["Lilfeather|shekzeer"] = { 6, 1, 78, 1323 },
			["Marlkx|shekzeer"] = { 3, 4, 16, 1396 },
			["Rainbowrïder|shekzeer"] = { 3, 4, 9, 1255 },
			["Srtdrippa|everlook"] = { 3, 4, 17, 1396 },
			["Rodnichek|shekzeer"] = { 3, 3, 7, 1413 },
			["Cõmbustz|shekzeer"] = { 2, 3, -9, 1332 },
			["Rainbowrider|shekzeer"] = { 2, 3, -10, 1332 },
			["Angrycubanx|shekzeer"] = { 3, 1, -8, 86 },
			["Crazyskill|shekzeer"] = { 1, 3, 7, 96 },
			["Qwanya|shekzeer"] = { 3, 1, -4, 86 },
			["Rofmagex|mirage-raceway"] = { 1, 3, -22, 1368 },
			["Sugarbear|shekzeer"] = { 2, 2, 28, 1368 },
			["Цианидвектор|flamegor"] = { 1, 3, 9, 96 },
			["Brazqrx|shekzeer"] = { 1, 2, -5, 22 },
			["Hapless|everlook"] = { 2, 1, 11, 36 },
			["Marlk|shekzeer"] = { 1, 2, -3, 22 },
			["Ineo|shekzeer"] = { 0, 2, -5, 1188 },
			["Ivonsa|garalon"] = { 0, 2, -25, 36 },
			["Batix|shekzeer"] = { 0, 1, -6, 1328 },
			["Bradorn|shekzeer"] = { 1, 0, 16, 203 },
			["Cavernicola|garalon"] = { 1, 0, 11, 206 },
			["Cavitaas|ook-ook"] = { 1, 0, 4, 1314 },
			["Cavitas|everlook"] = { 1, 0, 12, 1336 },
			["Commitment|shekzeer"] = { 0, 1, -5, 1261 },
			["Psyçhosoçial|shekzeer"] = { 0, 1, -6, 1268 },
			["Sangore|auberdine"] = { 0, 1, -6, 217 },
			["Sixtyzen|everlook"] = { 1, 0, 5, 1314 },
			["Xuen|everlook"] = { 1, 0, 12, 1336 },
		},
	},
}

