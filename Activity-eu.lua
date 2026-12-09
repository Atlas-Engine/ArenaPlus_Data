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
	built = 1796792426,
	builtText = "2026-12-09 12:00 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Yhwatch|shekzeer"] = { 11, 11, -79, 217 },
			["Roels|shekzeer"] = { 11, 7, 29, 222 },
			["ßonnießlue|shekzeer"] = { 8, 8, -70, 220 },
			["Biggestegoeu|shekzeer"] = { 8, 5, -7, 358 },
			["Frannkytv|shekzeer"] = { 3, 8, -31, 280 },
			["Holyknightlx|shekzeer"] = { 7, 4, 13, 271 },
			["Betix|shekzeer"] = { 3, 7, -6, 355 },
			["Doublecheese|shekzeer"] = { 2, 7, -43, 339 },
			["Srtx|shekzeer"] = { 2, 7, -34, 340 },
			["Tpriestlx|shekzeer"] = { 4, 3, 12, 220 },
			["Hopedieslast|shekzeer"] = { 4, 2, 33, 347 },
			["Sheidheda|shekzeer"] = { 4, 2, 45, 347 },
			["Snaredog|shekzeer"] = { 3, 0, 62, 347 },
			["Batix|shekzeer"] = { 0, 1, -2, 321 },
			["Cavitaas|ook-ook"] = { 1, 0, 8, 317 },
			["Cavitas|everlook"] = { 1, 0, 8, 349 },
			["Missisclone|shekzeer"] = { 0, 1, 0, 347 },
			["Sixtyzen|everlook"] = { 1, 0, 9, 321 },
			["Xuen|everlook"] = { 1, 0, 9, 349 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Ineo|shekzeer"] = { 15, 15, 30, 425 },
			["Yhwatch|shekzeer"] = { 11, 11, -79, 217 },
			["Frannkytv|shekzeer"] = { 6, 14, -70, 280 },
			["Betix|shekzeer"] = { 7, 12, -15, 355 },
			["Biggestegoeu|shekzeer"] = { 12, 7, -9, 358 },
			["Bakomba|shekzeer"] = { 15, 3, 83, 435 },
			["Flárin|shekzeer"] = { 15, 3, 69, 436 },
			["Roels|shekzeer"] = { 11, 7, 29, 222 },
			["Missisclone|shekzeer"] = { 9, 7, 123, 347 },
			["ßonnießlue|shekzeer"] = { 8, 8, -70, 220 },
			["Ivonsa|garalon"] = { 7, 8, -33, 483 },
			["Doublecheese|shekzeer"] = { 3, 10, -56, 339 },
			["Srtx|shekzeer"] = { 3, 10, -43, 340 },
			["Cõmbustz|shekzeer"] = { 8, 4, 20, 442 },
			["Rainbowrider|shekzeer"] = { 8, 4, 11, 441 },
			["Rainbowrïder|shekzeer"] = { 5, 7, -15, 520 },
			["Holyknightlx|shekzeer"] = { 7, 4, 13, 271 },
			["Királyfickó|shekzeer"] = { 7, 4, 2, 452 },
			["Xasos|mirage-raceway"] = { 4, 7, 54, 591 },
			["Batix|shekzeer"] = { 4, 5, 12, 321 },
			["Triplecheese|shekzeer"] = { 5, 4, 39, 481 },
			["Deepfull|shekzeer"] = { 2, 6, -17, 433 },
			["Enjoybro|shekzeer"] = { 5, 3, 37, 579 },
			["Shlouh|shekzeer"] = { 3, 5, 3, 718 },
			["Yezze|shekzeer"] = { 5, 3, 22, 579 },
			["Tpriestlx|shekzeer"] = { 4, 3, 12, 220 },
			["Cherryontop|shekzeer"] = { 4, 2, 70, 707 },
			["Hopedieslast|shekzeer"] = { 4, 2, 33, 347 },
			["Sheidheda|shekzeer"] = { 4, 2, 45, 347 },
			["Angrycubanx|shekzeer"] = { 4, 0, 17, 362 },
			["Qwanya|shekzeer"] = { 3, 0, 15, 707 },
			["Snaredog|shekzeer"] = { 3, 0, 62, 347 },
			["Kream|shekzeer"] = { 2, 0, 8, 527 },
			["Cavitaas|ook-ook"] = { 1, 0, 8, 317 },
			["Cavitas|everlook"] = { 1, 0, 8, 349 },
			["Minecraftmax|shekzeer"] = { 0, 1, 0, 451 },
			["Repuls|mirage-raceway"] = { 0, 1, -4, 373 },
			["Sixtyzen|everlook"] = { 1, 0, 9, 321 },
			["Xuen|everlook"] = { 1, 0, 9, 349 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Ineo|shekzeer"] = { 15, 15, 30, 425 },
			["Yhwatch|shekzeer"] = { 11, 11, -79, 217 },
			["Frannkytv|shekzeer"] = { 6, 14, -70, 280 },
			["Betix|shekzeer"] = { 7, 12, -15, 355 },
			["Biggestegoeu|shekzeer"] = { 12, 7, -9, 358 },
			["Bakomba|shekzeer"] = { 15, 3, 83, 435 },
			["Flárin|shekzeer"] = { 15, 3, 69, 436 },
			["Roels|shekzeer"] = { 11, 7, 29, 222 },
			["Missisclone|shekzeer"] = { 9, 7, 123, 347 },
			["ßonnießlue|shekzeer"] = { 8, 8, -70, 220 },
			["Ivonsa|garalon"] = { 7, 8, -33, 483 },
			["Doublecheese|shekzeer"] = { 3, 10, -56, 339 },
			["Srtx|shekzeer"] = { 3, 10, -43, 340 },
			["Cõmbustz|shekzeer"] = { 8, 4, 20, 442 },
			["Rainbowrider|shekzeer"] = { 8, 4, 11, 441 },
			["Rainbowrïder|shekzeer"] = { 5, 7, -15, 520 },
			["Holyknightlx|shekzeer"] = { 7, 4, 13, 271 },
			["Királyfickó|shekzeer"] = { 7, 4, 2, 452 },
			["Xasos|mirage-raceway"] = { 4, 7, 54, 591 },
			["Batix|shekzeer"] = { 4, 5, 12, 321 },
			["Triplecheese|shekzeer"] = { 5, 4, 39, 481 },
			["Crazyskill|shekzeer"] = { 3, 5, 3, 746 },
			["Deepfull|shekzeer"] = { 2, 6, -17, 433 },
			["Enjoybro|shekzeer"] = { 5, 3, 37, 579 },
			["Shlouh|shekzeer"] = { 3, 5, 3, 718 },
			["Yezze|shekzeer"] = { 5, 3, 22, 579 },
			["Tpriestlx|shekzeer"] = { 4, 3, 12, 220 },
			["Angrycubanx|shekzeer"] = { 6, 0, 26, 362 },
			["Cherryontop|shekzeer"] = { 4, 2, 70, 707 },
			["Hopedieslast|shekzeer"] = { 4, 2, 33, 347 },
			["Nohealzffs|shekzeer"] = { 4, 2, 43, 743 },
			["Sheidheda|shekzeer"] = { 4, 2, 45, 347 },
			["Qwanya|shekzeer"] = { 3, 0, 15, 707 },
			["Snaredog|shekzeer"] = { 3, 0, 62, 347 },
			["Bibeed|shekzeer"] = { 0, 2, -27, 815 },
			["Jeffkaplan|shekzeer"] = { 2, 0, 40, 760 },
			["Kream|shekzeer"] = { 2, 0, 8, 527 },
			["Cavitaas|ook-ook"] = { 1, 0, 8, 317 },
			["Cavitas|everlook"] = { 1, 0, 8, 349 },
			["Hangaku|shekzeer"] = { 1, 0, 2, 1321 },
			["Minecraftmax|shekzeer"] = { 0, 1, 0, 451 },
			["Repuls|mirage-raceway"] = { 0, 1, -4, 373 },
			["Sixtyzen|everlook"] = { 1, 0, 9, 321 },
			["Xuen|everlook"] = { 1, 0, 9, 349 },
		},
	},
}

