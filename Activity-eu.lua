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
	built = 1796846437,
	builtText = "2026-12-09 03:00 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Marlkx|shekzeer"] = { 3, 4, 16, 16 },
			["Srtdrippa|everlook"] = { 3, 4, 17, 16 },
			["Rodnichek|shekzeer"] = { 3, 3, 7, 33 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Srtx|shekzeer"] = { 7, 3, 27, 76 },
			["Zok|shekzeer"] = { 7, 1, 15, 76 },
			["Marlkx|shekzeer"] = { 3, 4, 16, 16 },
			["Srtdrippa|everlook"] = { 3, 4, 17, 16 },
			["Rodnichek|shekzeer"] = { 3, 3, 7, 33 },
			["Frannkytv|shekzeer"] = { 0, 5, -19, 168 },
			["Ivonsa|garalon"] = { 0, 5, -34, 137 },
			["Madaurmada|shekzeer"] = { 2, 1, -3, 168 },
			["Tastemydmg|shekzeer"] = { 0, 3, -30, 82 },
			["Tyralíon|shekzeer"] = { 0, 3, -30, 80 },
			["Angrycubanx|shekzeer"] = { 0, 2, -17, 102 },
			["Froheostern|shekzeer"] = { 2, 0, 10, 107 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Srtx|shekzeer"] = { 7, 3, 27, 76 },
			["Zok|shekzeer"] = { 7, 1, 15, 76 },
			["Marlkx|shekzeer"] = { 3, 4, 16, 16 },
			["Srtdrippa|everlook"] = { 3, 4, 17, 16 },
			["Rodnichek|shekzeer"] = { 3, 3, 7, 33 },
			["Frannkytv|shekzeer"] = { 0, 5, -19, 168 },
			["Ivonsa|garalon"] = { 0, 5, -34, 137 },
			["Goagil|shekzeer"] = { 2, 1, 41, 205 },
			["Madaurmada|shekzeer"] = { 2, 1, -3, 168 },
			["Tastemydmg|shekzeer"] = { 0, 3, -30, 82 },
			["Tyralíon|shekzeer"] = { 0, 3, -30, 80 },
			["Anadosova|shekzeer"] = { 0, 2, -4, 201 },
			["Angrycubanx|shekzeer"] = { 0, 2, -17, 102 },
			["Froheostern|shekzeer"] = { 2, 0, 10, 107 },
			["Marlk|shekzeer"] = { 0, 2, -21, 217 },
			["Bradorn|shekzeer"] = { 0, 1, 0, 341 },
			["Kream|shekzeer"] = { 1, 0, 3, 348 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Srtx|shekzeer"] = { 7, 3, 27, 76 },
			["Zok|shekzeer"] = { 7, 1, 15, 76 },
			["Marlkx|shekzeer"] = { 3, 4, 16, 16 },
			["Srtdrippa|everlook"] = { 3, 4, 17, 16 },
			["Rodnichek|shekzeer"] = { 3, 3, 7, 33 },
			["Frannkytv|shekzeer"] = { 0, 5, -19, 168 },
			["Ivonsa|garalon"] = { 0, 5, -34, 137 },
			["Goagil|shekzeer"] = { 2, 1, 41, 205 },
			["Madaurmada|shekzeer"] = { 2, 1, -3, 168 },
			["Tastemydmg|shekzeer"] = { 0, 3, -30, 82 },
			["Tyralíon|shekzeer"] = { 0, 3, -30, 80 },
			["Anadosova|shekzeer"] = { 0, 2, -4, 201 },
			["Angrycubanx|shekzeer"] = { 0, 2, -17, 102 },
			["Froheostern|shekzeer"] = { 2, 0, 10, 107 },
			["Marlk|shekzeer"] = { 0, 2, -21, 217 },
			["Betix|shekzeer"] = { 1, 0, 4, 366 },
			["Bradorn|shekzeer"] = { 0, 1, 0, 341 },
			["Cavernicola|garalon"] = { 0, 1, -2, 371 },
			["Kream|shekzeer"] = { 1, 0, 3, 348 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Ineo|shekzeer"] = { 15, 12, 37, 1325 },
			["Srtx|shekzeer"] = { 10, 13, -16, 76 },
			["Frannkytv|shekzeer"] = { 6, 16, -80, 168 },
			["Yhwatch|shekzeer"] = { 11, 11, -79, 1118 },
			["Biggestegoeu|shekzeer"] = { 12, 7, -9, 1258 },
			["Bakomba|shekzeer"] = { 15, 3, 83, 1335 },
			["Flárin|shekzeer"] = { 15, 3, 69, 1336 },
			["Roels|shekzeer"] = { 11, 7, 29, 1122 },
			["ßonnießlue|shekzeer"] = { 8, 8, -70, 1120 },
			["Ivonsa|garalon"] = { 5, 10, -54, 137 },
			["Doublecheese|shekzeer"] = { 3, 10, -56, 1239 },
			["Cõmbustz|shekzeer"] = { 8, 4, 20, 1343 },
			["Missisclone|shekzeer"] = { 5, 7, 76, 1248 },
			["Rainbowrider|shekzeer"] = { 8, 4, 11, 1341 },
			["Rainbowrïder|shekzeer"] = { 5, 7, -15, 1421 },
			["Betix|shekzeer"] = { 4, 7, -2, 366 },
			["Holyknightlx|shekzeer"] = { 7, 4, 13, 1172 },
			["Királyfickó|shekzeer"] = { 7, 4, 2, 1352 },
			["Triplecheese|shekzeer"] = { 5, 4, 39, 1381 },
			["Deepfull|shekzeer"] = { 2, 6, -17, 1333 },
			["Zok|shekzeer"] = { 7, 1, 15, 76 },
			["Marlkx|shekzeer"] = { 3, 4, 16, 16 },
			["Srtdrippa|everlook"] = { 3, 4, 17, 16 },
			["Tpriestlx|shekzeer"] = { 4, 3, 12, 1121 },
			["Batix|shekzeer"] = { 3, 3, 22, 1221 },
			["Hopedieslast|shekzeer"] = { 4, 2, 33, 1248 },
			["Rodnichek|shekzeer"] = { 3, 3, 7, 33 },
			["Sheidheda|shekzeer"] = { 4, 2, 45, 1248 },
			["Angrycubanx|shekzeer"] = { 1, 2, -11, 102 },
			["Goagil|shekzeer"] = { 2, 1, 41, 205 },
			["Kream|shekzeer"] = { 3, 0, 11, 348 },
			["Madaurmada|shekzeer"] = { 2, 1, -3, 168 },
			["Snaredog|shekzeer"] = { 3, 0, 62, 1248 },
			["Tastemydmg|shekzeer"] = { 0, 3, -30, 82 },
			["Tyralíon|shekzeer"] = { 0, 3, -30, 80 },
			["Anadosova|shekzeer"] = { 0, 2, -4, 201 },
			["Froheostern|shekzeer"] = { 2, 0, 10, 107 },
			["Marlk|shekzeer"] = { 0, 2, -21, 217 },
			["Bradorn|shekzeer"] = { 0, 1, 0, 341 },
			["Cavernicola|garalon"] = { 0, 1, -2, 371 },
			["Cavitaas|ook-ook"] = { 1, 0, 8, 1217 },
			["Cavitas|everlook"] = { 1, 0, 8, 1249 },
			["Minecraftmax|shekzeer"] = { 0, 1, 0, 1352 },
			["Repuls|mirage-raceway"] = { 0, 1, -4, 1273 },
			["Sixtyzen|everlook"] = { 1, 0, 9, 1222 },
			["Xuen|everlook"] = { 1, 0, 9, 1249 },
		},
	},
}

