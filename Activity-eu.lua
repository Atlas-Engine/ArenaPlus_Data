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
	built = 1796785223,
	builtText = "2026-12-08 10:00 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Roels|shekzeer"] = { 9, 6, 34, 102 },
			["ßonnießlue|shekzeer"] = { 6, 8, -76, 100 },
			["Yhwatch|shekzeer"] = { 6, 8, -63, 97 },
			["Holyknightlx|shekzeer"] = { 5, 3, 16, 151 },
			["Tpriestlx|shekzeer"] = { 4, 3, 12, 100 },
			["Frannkytv|shekzeer"] = { 0, 1, -3, 160 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Yhwatch|shekzeer"] = { 11, 11, -79, 97 },
			["Roels|shekzeer"] = { 11, 7, 29, 102 },
			["ßonnießlue|shekzeer"] = { 8, 8, -70, 100 },
			["Biggestegoeu|shekzeer"] = { 8, 5, -7, 238 },
			["Doublecheese|shekzeer"] = { 3, 10, -56, 219 },
			["Srtx|shekzeer"] = { 3, 10, -43, 220 },
			["Cõmbustz|shekzeer"] = { 8, 4, 20, 322 },
			["Rainbowrider|shekzeer"] = { 8, 4, 11, 321 },
			["Frannkytv|shekzeer"] = { 3, 8, -31, 160 },
			["Holyknightlx|shekzeer"] = { 7, 4, 13, 151 },
			["Betix|shekzeer"] = { 3, 7, -6, 235 },
			["Bakomba|shekzeer"] = { 7, 2, 39, 315 },
			["Flárin|shekzeer"] = { 7, 2, 31, 316 },
			["Ineo|shekzeer"] = { 2, 6, -13, 305 },
			["Tpriestlx|shekzeer"] = { 4, 3, 12, 100 },
			["Hopedieslast|shekzeer"] = { 4, 2, 33, 227 },
			["Sheidheda|shekzeer"] = { 4, 2, 45, 227 },
			["Királyfickó|shekzeer"] = { 3, 2, 6, 332 },
			["Batix|shekzeer"] = { 1, 2, 0, 201 },
			["Snaredog|shekzeer"] = { 3, 0, 62, 227 },
			["Angrycubanx|shekzeer"] = { 1, 0, 6, 242 },
			["Cavitaas|ook-ook"] = { 1, 0, 8, 197 },
			["Cavitas|everlook"] = { 1, 0, 8, 229 },
			["Deepfull|shekzeer"] = { 0, 1, -5, 313 },
			["Minecraftmax|shekzeer"] = { 0, 1, 0, 331 },
			["Missisclone|shekzeer"] = { 0, 1, 0, 227 },
			["Repuls|mirage-raceway"] = { 0, 1, -4, 253 },
			["Sixtyzen|everlook"] = { 1, 0, 9, 201 },
			["Xuen|everlook"] = { 1, 0, 9, 229 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Ineo|shekzeer"] = { 15, 15, 30, 305 },
			["Yhwatch|shekzeer"] = { 11, 11, -79, 97 },
			["Frannkytv|shekzeer"] = { 6, 14, -70, 160 },
			["Betix|shekzeer"] = { 7, 12, -15, 235 },
			["Biggestegoeu|shekzeer"] = { 12, 7, -9, 238 },
			["Bakomba|shekzeer"] = { 15, 3, 83, 315 },
			["Flárin|shekzeer"] = { 15, 3, 69, 316 },
			["Roels|shekzeer"] = { 11, 7, 29, 102 },
			["Missisclone|shekzeer"] = { 9, 7, 123, 227 },
			["ßonnießlue|shekzeer"] = { 8, 8, -70, 100 },
			["Ivonsa|garalon"] = { 7, 8, -33, 363 },
			["Doublecheese|shekzeer"] = { 3, 10, -56, 219 },
			["Srtx|shekzeer"] = { 3, 10, -43, 220 },
			["Cõmbustz|shekzeer"] = { 8, 4, 20, 322 },
			["Rainbowrider|shekzeer"] = { 8, 4, 11, 321 },
			["Rainbowrïder|shekzeer"] = { 5, 7, -15, 400 },
			["Holyknightlx|shekzeer"] = { 7, 4, 13, 151 },
			["Királyfickó|shekzeer"] = { 7, 4, 2, 332 },
			["Xasos|mirage-raceway"] = { 4, 7, 54, 471 },
			["Batix|shekzeer"] = { 4, 5, 12, 201 },
			["Triplecheese|shekzeer"] = { 5, 4, 39, 361 },
			["Crazyskill|shekzeer"] = { 3, 5, 3, 626 },
			["Deepfull|shekzeer"] = { 2, 6, -17, 313 },
			["Enjoybro|shekzeer"] = { 5, 3, 37, 459 },
			["Shlouh|shekzeer"] = { 3, 5, 3, 598 },
			["Yezze|shekzeer"] = { 5, 3, 22, 459 },
			["Tpriestlx|shekzeer"] = { 4, 3, 12, 100 },
			["Angrycubanx|shekzeer"] = { 6, 0, 26, 242 },
			["Cherryontop|shekzeer"] = { 4, 2, 70, 587 },
			["Hopedieslast|shekzeer"] = { 4, 2, 33, 227 },
			["Nohealzffs|shekzeer"] = { 4, 2, 43, 623 },
			["Sheidheda|shekzeer"] = { 4, 2, 45, 227 },
			["Qwanya|shekzeer"] = { 3, 0, 15, 587 },
			["Snaredog|shekzeer"] = { 3, 0, 62, 227 },
			["Bibeed|shekzeer"] = { 0, 2, -27, 695 },
			["Jeffkaplan|shekzeer"] = { 2, 0, 40, 640 },
			["Kream|shekzeer"] = { 2, 0, 8, 407 },
			["Cavitaas|ook-ook"] = { 1, 0, 8, 197 },
			["Cavitas|everlook"] = { 1, 0, 8, 229 },
			["Minecraftmax|shekzeer"] = { 0, 1, 0, 331 },
			["Repuls|mirage-raceway"] = { 0, 1, -4, 253 },
			["Sixtyzen|everlook"] = { 1, 0, 9, 201 },
			["Xuen|everlook"] = { 1, 0, 9, 229 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Ineo|shekzeer"] = { 15, 15, 30, 305 },
			["Yhwatch|shekzeer"] = { 11, 11, -79, 97 },
			["Frannkytv|shekzeer"] = { 6, 14, -70, 160 },
			["Betix|shekzeer"] = { 7, 12, -15, 235 },
			["Biggestegoeu|shekzeer"] = { 12, 7, -9, 238 },
			["Bakomba|shekzeer"] = { 15, 3, 83, 315 },
			["Flárin|shekzeer"] = { 15, 3, 69, 316 },
			["Roels|shekzeer"] = { 11, 7, 29, 102 },
			["Missisclone|shekzeer"] = { 9, 7, 123, 227 },
			["ßonnießlue|shekzeer"] = { 8, 8, -70, 100 },
			["Ivonsa|garalon"] = { 7, 8, -33, 363 },
			["Doublecheese|shekzeer"] = { 3, 10, -56, 219 },
			["Srtx|shekzeer"] = { 3, 10, -43, 220 },
			["Cõmbustz|shekzeer"] = { 8, 4, 20, 322 },
			["Rainbowrider|shekzeer"] = { 8, 4, 11, 321 },
			["Rainbowrïder|shekzeer"] = { 5, 7, -15, 400 },
			["Holyknightlx|shekzeer"] = { 7, 4, 13, 151 },
			["Királyfickó|shekzeer"] = { 7, 4, 2, 332 },
			["Xasos|mirage-raceway"] = { 4, 7, 54, 471 },
			["Batix|shekzeer"] = { 4, 5, 12, 201 },
			["Triplecheese|shekzeer"] = { 5, 4, 39, 361 },
			["Crazyskill|shekzeer"] = { 3, 5, 3, 626 },
			["Deepfull|shekzeer"] = { 2, 6, -17, 313 },
			["Enjoybro|shekzeer"] = { 5, 3, 37, 459 },
			["Shlouh|shekzeer"] = { 3, 5, 3, 598 },
			["Yezze|shekzeer"] = { 5, 3, 22, 459 },
			["Tpriestlx|shekzeer"] = { 4, 3, 12, 100 },
			["Angrycubanx|shekzeer"] = { 6, 0, 26, 242 },
			["Cherryontop|shekzeer"] = { 4, 2, 70, 587 },
			["Hopedieslast|shekzeer"] = { 4, 2, 33, 227 },
			["Nohealzffs|shekzeer"] = { 4, 2, 43, 623 },
			["Sheidheda|shekzeer"] = { 4, 2, 45, 227 },
			["Qwanya|shekzeer"] = { 3, 0, 15, 587 },
			["Snaredog|shekzeer"] = { 3, 0, 62, 227 },
			["Bibeed|shekzeer"] = { 0, 2, -27, 695 },
			["Jeffkaplan|shekzeer"] = { 2, 0, 40, 640 },
			["Kream|shekzeer"] = { 2, 0, 8, 407 },
			["Cavitaas|ook-ook"] = { 1, 0, 8, 197 },
			["Cavitas|everlook"] = { 1, 0, 8, 229 },
			["Hangaku|shekzeer"] = { 1, 0, 2, 1200 },
			["Minecraftmax|shekzeer"] = { 0, 1, 0, 331 },
			["Repuls|mirage-raceway"] = { 0, 1, -4, 253 },
			["Sixtyzen|everlook"] = { 1, 0, 9, 201 },
			["Xuen|everlook"] = { 1, 0, 9, 229 },
		},
	},
}

