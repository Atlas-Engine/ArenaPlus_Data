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
	built = 1796770823,
	builtText = "2026-12-08 06:00 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Angrycubanx|shekzeer"] = { 1, 0, 6, 2 },
			["Repuls|mirage-raceway"] = { 0, 1, -4, 13 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Ineo|shekzeer"] = { 15, 12, 37, 65 },
			["Bakomba|shekzeer"] = { 15, 3, 83, 75 },
			["Flárin|shekzeer"] = { 15, 3, 69, 76 },
			["Cõmbustz|shekzeer"] = { 8, 4, 20, 82 },
			["Rainbowrider|shekzeer"] = { 8, 4, 11, 81 },
			["Rainbowrïder|shekzeer"] = { 5, 7, -15, 160 },
			["Királyfickó|shekzeer"] = { 7, 4, 2, 92 },
			["Missisclone|shekzeer"] = { 5, 6, 76, 167 },
			["Ivonsa|garalon"] = { 5, 5, -20, 123 },
			["Triplecheese|shekzeer"] = { 5, 4, 39, 121 },
			["Deepfull|shekzeer"] = { 2, 6, -17, 73 },
			["Biggestegoeu|shekzeer"] = { 4, 2, -2, 176 },
			["Frannkytv|shekzeer"] = { 3, 3, -30, 167 },
			["Batix|shekzeer"] = { 3, 2, 24, 113 },
			["Doublecheese|shekzeer"] = { 1, 3, -13, 91 },
			["Srtx|shekzeer"] = { 1, 3, -9, 91 },
			["Kream|shekzeer"] = { 2, 0, 8, 167 },
			["Angrycubanx|shekzeer"] = { 1, 0, 6, 2 },
			["Minecraftmax|shekzeer"] = { 0, 1, 0, 91 },
			["Repuls|mirage-raceway"] = { 0, 1, -4, 13 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Ineo|shekzeer"] = { 15, 15, 30, 65 },
			["Bakomba|shekzeer"] = { 15, 3, 83, 75 },
			["Flárin|shekzeer"] = { 15, 3, 69, 76 },
			["Ivonsa|garalon"] = { 7, 8, -33, 123 },
			["Missisclone|shekzeer"] = { 9, 6, 123, 167 },
			["Cõmbustz|shekzeer"] = { 8, 4, 20, 82 },
			["Rainbowrider|shekzeer"] = { 8, 4, 11, 81 },
			["Rainbowrïder|shekzeer"] = { 5, 7, -15, 160 },
			["Királyfickó|shekzeer"] = { 7, 4, 2, 92 },
			["Xasos|mirage-raceway"] = { 4, 7, 54, 231 },
			["Betix|shekzeer"] = { 4, 5, -9, 194 },
			["Frannkytv|shekzeer"] = { 3, 6, -39, 167 },
			["Triplecheese|shekzeer"] = { 5, 4, 39, 121 },
			["Batix|shekzeer"] = { 4, 4, 14, 113 },
			["Deepfull|shekzeer"] = { 2, 6, -17, 73 },
			["Enjoybro|shekzeer"] = { 5, 3, 37, 219 },
			["Shlouh|shekzeer"] = { 3, 5, 3, 358 },
			["Yezze|shekzeer"] = { 5, 3, 22, 219 },
			["Biggestegoeu|shekzeer"] = { 4, 2, -2, 176 },
			["Cherryontop|shekzeer"] = { 4, 2, 70, 347 },
			["Angrycubanx|shekzeer"] = { 4, 0, 17, 2 },
			["Doublecheese|shekzeer"] = { 1, 3, -13, 91 },
			["Srtx|shekzeer"] = { 1, 3, -9, 91 },
			["Qwanya|shekzeer"] = { 3, 0, 15, 347 },
			["Kream|shekzeer"] = { 2, 0, 8, 167 },
			["Minecraftmax|shekzeer"] = { 0, 1, 0, 91 },
			["Repuls|mirage-raceway"] = { 0, 1, -4, 13 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Ineo|shekzeer"] = { 15, 15, 30, 65 },
			["Bakomba|shekzeer"] = { 15, 3, 83, 75 },
			["Flárin|shekzeer"] = { 15, 3, 69, 76 },
			["Ivonsa|garalon"] = { 7, 8, -33, 123 },
			["Missisclone|shekzeer"] = { 9, 6, 123, 167 },
			["Cõmbustz|shekzeer"] = { 8, 4, 20, 82 },
			["Rainbowrider|shekzeer"] = { 8, 4, 11, 81 },
			["Rainbowrïder|shekzeer"] = { 5, 7, -15, 160 },
			["Királyfickó|shekzeer"] = { 7, 4, 2, 92 },
			["Xasos|mirage-raceway"] = { 4, 7, 54, 231 },
			["Betix|shekzeer"] = { 4, 5, -9, 194 },
			["Frannkytv|shekzeer"] = { 3, 6, -39, 167 },
			["Triplecheese|shekzeer"] = { 5, 4, 39, 121 },
			["Batix|shekzeer"] = { 4, 4, 14, 113 },
			["Crazyskill|shekzeer"] = { 3, 5, 3, 386 },
			["Deepfull|shekzeer"] = { 2, 6, -17, 73 },
			["Enjoybro|shekzeer"] = { 5, 3, 37, 219 },
			["Shlouh|shekzeer"] = { 3, 5, 3, 358 },
			["Yezze|shekzeer"] = { 5, 3, 22, 219 },
			["Angrycubanx|shekzeer"] = { 6, 0, 26, 2 },
			["Biggestegoeu|shekzeer"] = { 4, 2, -2, 176 },
			["Cherryontop|shekzeer"] = { 4, 2, 70, 347 },
			["Nohealzffs|shekzeer"] = { 4, 2, 43, 383 },
			["Doublecheese|shekzeer"] = { 1, 3, -13, 91 },
			["Srtx|shekzeer"] = { 1, 3, -9, 91 },
			["Qwanya|shekzeer"] = { 3, 0, 15, 347 },
			["Bibeed|shekzeer"] = { 0, 2, -27, 455 },
			["Jeffkaplan|shekzeer"] = { 2, 0, 40, 400 },
			["Kream|shekzeer"] = { 2, 0, 8, 167 },
			["Minecraftmax|shekzeer"] = { 0, 1, 0, 91 },
			["Repuls|mirage-raceway"] = { 0, 1, -4, 13 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Ineo|shekzeer"] = { 15, 15, 30, 65 },
			["Jakamaestro|shekzeer"] = { 19, 2, 5, 1397 },
			["Bakomba|shekzeer"] = { 15, 3, 83, 75 },
			["Flárin|shekzeer"] = { 15, 3, 69, 76 },
			["Batix|shekzeer"] = { 7, 10, 23, 113 },
			["Frannkytv|shekzeer"] = { 3, 14, -66, 167 },
			["Missisclone|shekzeer"] = { 9, 7, 123, 167 },
			["Ivonsa|garalon"] = { 7, 8, -33, 123 },
			["Cõmbustz|shekzeer"] = { 8, 4, 20, 82 },
			["Rainbowrider|shekzeer"] = { 8, 4, 11, 81 },
			["Rainbowrïder|shekzeer"] = { 5, 7, -15, 160 },
			["Királyfickó|shekzeer"] = { 7, 4, 2, 92 },
			["Xasos|mirage-raceway"] = { 4, 7, 54, 231 },
			["Betix|shekzeer"] = { 4, 5, -9, 194 },
			["Coldcofeesux|shekzeer"] = { 2, 7, -27, 1427 },
			["Triplecheese|shekzeer"] = { 5, 4, 39, 121 },
			["Crazyskill|shekzeer"] = { 3, 5, 3, 386 },
			["Deepfull|shekzeer"] = { 2, 6, -17, 73 },
			["Enjoybro|shekzeer"] = { 5, 3, 37, 219 },
			["Shlouh|shekzeer"] = { 3, 5, 3, 358 },
			["Yezze|shekzeer"] = { 5, 3, 22, 219 },
			["Angrycubanx|shekzeer"] = { 6, 0, 26, 2 },
			["Biggestegoeu|shekzeer"] = { 4, 2, -2, 176 },
			["Cherryontop|shekzeer"] = { 4, 2, 70, 347 },
			["Nohealzffs|shekzeer"] = { 4, 2, 43, 383 },
			["Savexx|shekzeer"] = { 0, 5, -29, 1401 },
			["Doublecheese|shekzeer"] = { 1, 3, -13, 91 },
			["Srtx|shekzeer"] = { 1, 3, -9, 91 },
			["ßonnießlue|shekzeer"] = { 4, 0, 0, 1405 },
			["Idontflinch|garalon"] = { 2, 1, 10, 1427 },
			["Qwanya|shekzeer"] = { 3, 0, 15, 347 },
			["Bibeed|shekzeer"] = { 0, 2, -27, 455 },
			["Jeffkaplan|shekzeer"] = { 2, 0, 40, 400 },
			["Kream|shekzeer"] = { 2, 0, 8, 167 },
			["Dardanët|mirage-raceway"] = { 0, 1, -15, 1427 },
			["Hangaku|shekzeer"] = { 1, 0, 2, 960 },
			["Hopedieslast|shekzeer"] = { 0, 1, -8, 1427 },
			["Minecraftmax|shekzeer"] = { 0, 1, 0, 91 },
			["Repuls|mirage-raceway"] = { 0, 1, -4, 13 },
			["Zhili|hoptallus"] = { 0, 1, -5, 1427 },
		},
		[2] = {
			["Ineo|shekzeer"] = { 1, 12, 96, 1427 },
			["Frannkytv|shekzeer"] = { 3, 6, 67, 1427 },
		},
	},
}

