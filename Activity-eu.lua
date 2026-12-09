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
	built = 1796839227,
	builtText = "2026-12-09 01:00 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Srtx|shekzeer"] = { 6, 2, 27, 47 },
			["Zok|shekzeer"] = { 6, 0, 23, 47 },
			["Frannkytv|shekzeer"] = { 0, 5, -19, 47 },
			["Ivonsa|garalon"] = { 0, 5, -34, 17 },
			["Madaurmada|shekzeer"] = { 2, 1, -3, 47 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Srtx|shekzeer"] = { 6, 2, 27, 47 },
			["Zok|shekzeer"] = { 6, 0, 23, 47 },
			["Frannkytv|shekzeer"] = { 0, 5, -19, 47 },
			["Ivonsa|garalon"] = { 0, 5, -34, 17 },
			["Goagil|shekzeer"] = { 2, 1, 41, 85 },
			["Madaurmada|shekzeer"] = { 2, 1, -3, 47 },
			["Anadosova|shekzeer"] = { 0, 2, -4, 81 },
			["Marlk|shekzeer"] = { 0, 2, -21, 97 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Srtx|shekzeer"] = { 6, 2, 27, 47 },
			["Zok|shekzeer"] = { 6, 0, 23, 47 },
			["Frannkytv|shekzeer"] = { 0, 5, -19, 47 },
			["Ivonsa|garalon"] = { 0, 5, -34, 17 },
			["Goagil|shekzeer"] = { 2, 1, 41, 85 },
			["Madaurmada|shekzeer"] = { 2, 1, -3, 47 },
			["Anadosova|shekzeer"] = { 0, 2, -4, 81 },
			["Marlk|shekzeer"] = { 0, 2, -21, 97 },
			["Betix|shekzeer"] = { 1, 0, 4, 246 },
			["Bradorn|shekzeer"] = { 0, 1, 0, 221 },
			["Cavernicola|garalon"] = { 0, 1, -2, 251 },
			["Kream|shekzeer"] = { 1, 0, 3, 227 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Srtx|shekzeer"] = { 6, 2, 27, 47 },
			["Zok|shekzeer"] = { 6, 0, 23, 47 },
			["Frannkytv|shekzeer"] = { 0, 5, -19, 47 },
			["Ivonsa|garalon"] = { 0, 5, -34, 17 },
			["Goagil|shekzeer"] = { 2, 1, 41, 85 },
			["Madaurmada|shekzeer"] = { 2, 1, -3, 47 },
			["Anadosova|shekzeer"] = { 0, 2, -4, 81 },
			["Marlk|shekzeer"] = { 0, 2, -21, 97 },
			["Betix|shekzeer"] = { 1, 0, 4, 246 },
			["Bradorn|shekzeer"] = { 0, 1, 0, 221 },
			["Cavernicola|garalon"] = { 0, 1, -2, 251 },
			["Kream|shekzeer"] = { 1, 0, 3, 227 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Ineo|shekzeer"] = { 15, 12, 37, 1205 },
			["Frannkytv|shekzeer"] = { 6, 16, -80, 47 },
			["Yhwatch|shekzeer"] = { 11, 11, -79, 997 },
			["Srtx|shekzeer"] = { 9, 12, -16, 47 },
			["Betix|shekzeer"] = { 8, 12, -11, 246 },
			["Biggestegoeu|shekzeer"] = { 12, 7, -9, 1138 },
			["Bakomba|shekzeer"] = { 15, 3, 83, 1215 },
			["Flárin|shekzeer"] = { 15, 3, 69, 1216 },
			["Roels|shekzeer"] = { 11, 7, 29, 1002 },
			["ßonnießlue|shekzeer"] = { 8, 8, -70, 1000 },
			["Ivonsa|garalon"] = { 5, 10, -54, 17 },
			["Missisclone|shekzeer"] = { 7, 7, 88, 1127 },
			["Doublecheese|shekzeer"] = { 3, 10, -56, 1119 },
			["Cõmbustz|shekzeer"] = { 8, 4, 20, 1222 },
			["Rainbowrider|shekzeer"] = { 8, 4, 11, 1221 },
			["Rainbowrïder|shekzeer"] = { 5, 7, -15, 1300 },
			["Holyknightlx|shekzeer"] = { 7, 4, 13, 1052 },
			["Királyfickó|shekzeer"] = { 7, 4, 2, 1232 },
			["Xasos|mirage-raceway"] = { 4, 7, 54, 1371 },
			["Batix|shekzeer"] = { 4, 5, 12, 1101 },
			["Triplecheese|shekzeer"] = { 5, 4, 39, 1261 },
			["Deepfull|shekzeer"] = { 2, 6, -17, 1213 },
			["Enjoybro|shekzeer"] = { 5, 3, 37, 1359 },
			["Yezze|shekzeer"] = { 5, 3, 22, 1359 },
			["Tpriestlx|shekzeer"] = { 4, 3, 12, 1000 },
			["Hopedieslast|shekzeer"] = { 4, 2, 33, 1127 },
			["Sheidheda|shekzeer"] = { 4, 2, 45, 1127 },
			["Zok|shekzeer"] = { 6, 0, 23, 47 },
			["Goagil|shekzeer"] = { 2, 1, 41, 85 },
			["Kream|shekzeer"] = { 3, 0, 11, 227 },
			["Madaurmada|shekzeer"] = { 2, 1, -3, 47 },
			["Snaredog|shekzeer"] = { 3, 0, 62, 1127 },
			["Anadosova|shekzeer"] = { 0, 2, -4, 81 },
			["Marlk|shekzeer"] = { 0, 2, -21, 97 },
			["Angrycubanx|shekzeer"] = { 1, 0, 6, 1142 },
			["Bradorn|shekzeer"] = { 0, 1, 0, 221 },
			["Cavernicola|garalon"] = { 0, 1, -2, 251 },
			["Cavitaas|ook-ook"] = { 1, 0, 8, 1097 },
			["Cavitas|everlook"] = { 1, 0, 8, 1129 },
			["Minecraftmax|shekzeer"] = { 0, 1, 0, 1231 },
			["Repuls|mirage-raceway"] = { 0, 1, -4, 1153 },
			["Sixtyzen|everlook"] = { 1, 0, 9, 1102 },
			["Xuen|everlook"] = { 1, 0, 9, 1129 },
		},
	},
}

