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
	built = 1796842833,
	builtText = "2026-12-09 02:00 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Tastemydmg|shekzeer"] = { 0, 3, -30, 22 },
			["Tyralíon|shekzeer"] = { 0, 3, -30, 20 },
			["Angrycubanx|shekzeer"] = { 0, 2, -17, 42 },
			["Froheostern|shekzeer"] = { 2, 0, 10, 47 },
			["Srtx|shekzeer"] = { 1, 1, 0, 16 },
			["Zok|shekzeer"] = { 1, 1, -8, 16 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Srtx|shekzeer"] = { 7, 3, 27, 16 },
			["Zok|shekzeer"] = { 7, 1, 15, 16 },
			["Frannkytv|shekzeer"] = { 0, 5, -19, 108 },
			["Ivonsa|garalon"] = { 0, 5, -34, 77 },
			["Goagil|shekzeer"] = { 2, 1, 41, 145 },
			["Madaurmada|shekzeer"] = { 2, 1, -3, 108 },
			["Tastemydmg|shekzeer"] = { 0, 3, -30, 22 },
			["Tyralíon|shekzeer"] = { 0, 3, -30, 20 },
			["Anadosova|shekzeer"] = { 0, 2, -4, 141 },
			["Angrycubanx|shekzeer"] = { 0, 2, -17, 42 },
			["Froheostern|shekzeer"] = { 2, 0, 10, 47 },
			["Marlk|shekzeer"] = { 0, 2, -21, 157 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Srtx|shekzeer"] = { 7, 3, 27, 16 },
			["Zok|shekzeer"] = { 7, 1, 15, 16 },
			["Frannkytv|shekzeer"] = { 0, 5, -19, 108 },
			["Ivonsa|garalon"] = { 0, 5, -34, 77 },
			["Goagil|shekzeer"] = { 2, 1, 41, 145 },
			["Madaurmada|shekzeer"] = { 2, 1, -3, 108 },
			["Tastemydmg|shekzeer"] = { 0, 3, -30, 22 },
			["Tyralíon|shekzeer"] = { 0, 3, -30, 20 },
			["Anadosova|shekzeer"] = { 0, 2, -4, 141 },
			["Angrycubanx|shekzeer"] = { 0, 2, -17, 42 },
			["Froheostern|shekzeer"] = { 2, 0, 10, 47 },
			["Marlk|shekzeer"] = { 0, 2, -21, 157 },
			["Betix|shekzeer"] = { 1, 0, 4, 306 },
			["Bradorn|shekzeer"] = { 0, 1, 0, 281 },
			["Cavernicola|garalon"] = { 0, 1, -2, 311 },
			["Kream|shekzeer"] = { 1, 0, 3, 288 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Srtx|shekzeer"] = { 7, 3, 27, 16 },
			["Zok|shekzeer"] = { 7, 1, 15, 16 },
			["Frannkytv|shekzeer"] = { 0, 5, -19, 108 },
			["Ivonsa|garalon"] = { 0, 5, -34, 77 },
			["Goagil|shekzeer"] = { 2, 1, 41, 145 },
			["Madaurmada|shekzeer"] = { 2, 1, -3, 108 },
			["Tastemydmg|shekzeer"] = { 0, 3, -30, 22 },
			["Tyralíon|shekzeer"] = { 0, 3, -30, 20 },
			["Anadosova|shekzeer"] = { 0, 2, -4, 141 },
			["Angrycubanx|shekzeer"] = { 0, 2, -17, 42 },
			["Froheostern|shekzeer"] = { 2, 0, 10, 47 },
			["Marlk|shekzeer"] = { 0, 2, -21, 157 },
			["Betix|shekzeer"] = { 1, 0, 4, 306 },
			["Bradorn|shekzeer"] = { 0, 1, 0, 281 },
			["Cavernicola|garalon"] = { 0, 1, -2, 311 },
			["Kream|shekzeer"] = { 1, 0, 3, 288 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Ineo|shekzeer"] = { 15, 12, 37, 1265 },
			["Srtx|shekzeer"] = { 10, 13, -16, 16 },
			["Frannkytv|shekzeer"] = { 6, 16, -80, 108 },
			["Yhwatch|shekzeer"] = { 11, 11, -79, 1058 },
			["Biggestegoeu|shekzeer"] = { 12, 7, -9, 1198 },
			["Bakomba|shekzeer"] = { 15, 3, 83, 1275 },
			["Betix|shekzeer"] = { 6, 12, -21, 306 },
			["Flárin|shekzeer"] = { 15, 3, 69, 1276 },
			["Roels|shekzeer"] = { 11, 7, 29, 1062 },
			["ßonnießlue|shekzeer"] = { 8, 8, -70, 1060 },
			["Ivonsa|garalon"] = { 5, 10, -54, 77 },
			["Doublecheese|shekzeer"] = { 3, 10, -56, 1179 },
			["Cõmbustz|shekzeer"] = { 8, 4, 20, 1283 },
			["Missisclone|shekzeer"] = { 5, 7, 76, 1188 },
			["Rainbowrider|shekzeer"] = { 8, 4, 11, 1281 },
			["Rainbowrïder|shekzeer"] = { 5, 7, -15, 1360 },
			["Holyknightlx|shekzeer"] = { 7, 4, 13, 1112 },
			["Királyfickó|shekzeer"] = { 7, 4, 2, 1292 },
			["Xasos|mirage-raceway"] = { 4, 7, 54, 1431 },
			["Triplecheese|shekzeer"] = { 5, 4, 39, 1321 },
			["Deepfull|shekzeer"] = { 2, 6, -17, 1273 },
			["Enjoybro|shekzeer"] = { 5, 3, 37, 1419 },
			["Yezze|shekzeer"] = { 5, 3, 22, 1419 },
			["Zok|shekzeer"] = { 7, 1, 15, 16 },
			["Tpriestlx|shekzeer"] = { 4, 3, 12, 1061 },
			["Batix|shekzeer"] = { 3, 3, 22, 1161 },
			["Hopedieslast|shekzeer"] = { 4, 2, 33, 1188 },
			["Sheidheda|shekzeer"] = { 4, 2, 45, 1188 },
			["Angrycubanx|shekzeer"] = { 1, 2, -11, 42 },
			["Goagil|shekzeer"] = { 2, 1, 41, 145 },
			["Kream|shekzeer"] = { 3, 0, 11, 288 },
			["Madaurmada|shekzeer"] = { 2, 1, -3, 108 },
			["Snaredog|shekzeer"] = { 3, 0, 62, 1188 },
			["Tastemydmg|shekzeer"] = { 0, 3, -30, 22 },
			["Tyralíon|shekzeer"] = { 0, 3, -30, 20 },
			["Anadosova|shekzeer"] = { 0, 2, -4, 141 },
			["Froheostern|shekzeer"] = { 2, 0, 10, 47 },
			["Marlk|shekzeer"] = { 0, 2, -21, 157 },
			["Bradorn|shekzeer"] = { 0, 1, 0, 281 },
			["Cavernicola|garalon"] = { 0, 1, -2, 311 },
			["Cavitaas|ook-ook"] = { 1, 0, 8, 1157 },
			["Cavitas|everlook"] = { 1, 0, 8, 1189 },
			["Minecraftmax|shekzeer"] = { 0, 1, 0, 1292 },
			["Repuls|mirage-raceway"] = { 0, 1, -4, 1213 },
			["Sixtyzen|everlook"] = { 1, 0, 9, 1162 },
			["Xuen|everlook"] = { 1, 0, 9, 1189 },
		},
	},
}

