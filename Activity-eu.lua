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
	built = 1796796021,
	builtText = "2026-12-09 01:00 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Roels|shekzeer"] = { 9, 6, 34, 282 },
			["ßonnießlue|shekzeer"] = { 6, 8, -76, 280 },
			["Yhwatch|shekzeer"] = { 6, 8, -63, 277 },
			["Holyknightlx|shekzeer"] = { 5, 3, 16, 331 },
			["Tpriestlx|shekzeer"] = { 4, 3, 12, 280 },
			["Frannkytv|shekzeer"] = { 0, 1, -3, 340 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Ineo|shekzeer"] = { 15, 12, 37, 485 },
			["Yhwatch|shekzeer"] = { 11, 11, -79, 277 },
			["Betix|shekzeer"] = { 7, 12, -15, 415 },
			["Biggestegoeu|shekzeer"] = { 12, 7, -9, 418 },
			["Bakomba|shekzeer"] = { 15, 3, 83, 495 },
			["Flárin|shekzeer"] = { 15, 3, 69, 496 },
			["Roels|shekzeer"] = { 11, 7, 29, 282 },
			["Frannkytv|shekzeer"] = { 6, 11, -61, 340 },
			["ßonnießlue|shekzeer"] = { 8, 8, -70, 280 },
			["Missisclone|shekzeer"] = { 7, 7, 88, 407 },
			["Doublecheese|shekzeer"] = { 3, 10, -56, 399 },
			["Srtx|shekzeer"] = { 3, 10, -43, 400 },
			["Cõmbustz|shekzeer"] = { 8, 4, 20, 502 },
			["Rainbowrider|shekzeer"] = { 8, 4, 11, 501 },
			["Rainbowrïder|shekzeer"] = { 5, 7, -15, 580 },
			["Holyknightlx|shekzeer"] = { 7, 4, 13, 331 },
			["Királyfickó|shekzeer"] = { 7, 4, 2, 512 },
			["Xasos|mirage-raceway"] = { 4, 7, 54, 651 },
			["Ivonsa|garalon"] = { 5, 5, -20, 543 },
			["Batix|shekzeer"] = { 4, 5, 12, 381 },
			["Triplecheese|shekzeer"] = { 5, 4, 39, 541 },
			["Deepfull|shekzeer"] = { 2, 6, -17, 493 },
			["Enjoybro|shekzeer"] = { 5, 3, 37, 639 },
			["Yezze|shekzeer"] = { 5, 3, 22, 639 },
			["Tpriestlx|shekzeer"] = { 4, 3, 12, 280 },
			["Hopedieslast|shekzeer"] = { 4, 2, 33, 407 },
			["Sheidheda|shekzeer"] = { 4, 2, 45, 407 },
			["Snaredog|shekzeer"] = { 3, 0, 62, 407 },
			["Kream|shekzeer"] = { 2, 0, 8, 587 },
			["Angrycubanx|shekzeer"] = { 1, 0, 6, 422 },
			["Cavitaas|ook-ook"] = { 1, 0, 8, 377 },
			["Cavitas|everlook"] = { 1, 0, 8, 409 },
			["Minecraftmax|shekzeer"] = { 0, 1, 0, 511 },
			["Repuls|mirage-raceway"] = { 0, 1, -4, 433 },
			["Sixtyzen|everlook"] = { 1, 0, 9, 381 },
			["Xuen|everlook"] = { 1, 0, 9, 409 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Ineo|shekzeer"] = { 15, 15, 30, 485 },
			["Yhwatch|shekzeer"] = { 11, 11, -79, 277 },
			["Frannkytv|shekzeer"] = { 6, 14, -70, 340 },
			["Betix|shekzeer"] = { 7, 12, -15, 415 },
			["Biggestegoeu|shekzeer"] = { 12, 7, -9, 418 },
			["Bakomba|shekzeer"] = { 15, 3, 83, 495 },
			["Flárin|shekzeer"] = { 15, 3, 69, 496 },
			["Roels|shekzeer"] = { 11, 7, 29, 282 },
			["Missisclone|shekzeer"] = { 9, 7, 123, 407 },
			["ßonnießlue|shekzeer"] = { 8, 8, -70, 280 },
			["Ivonsa|garalon"] = { 7, 8, -33, 543 },
			["Doublecheese|shekzeer"] = { 3, 10, -56, 399 },
			["Srtx|shekzeer"] = { 3, 10, -43, 400 },
			["Cõmbustz|shekzeer"] = { 8, 4, 20, 502 },
			["Rainbowrider|shekzeer"] = { 8, 4, 11, 501 },
			["Rainbowrïder|shekzeer"] = { 5, 7, -15, 580 },
			["Holyknightlx|shekzeer"] = { 7, 4, 13, 331 },
			["Királyfickó|shekzeer"] = { 7, 4, 2, 512 },
			["Xasos|mirage-raceway"] = { 4, 7, 54, 651 },
			["Batix|shekzeer"] = { 4, 5, 12, 381 },
			["Triplecheese|shekzeer"] = { 5, 4, 39, 541 },
			["Crazyskill|shekzeer"] = { 3, 5, 3, 806 },
			["Deepfull|shekzeer"] = { 2, 6, -17, 493 },
			["Enjoybro|shekzeer"] = { 5, 3, 37, 639 },
			["Shlouh|shekzeer"] = { 3, 5, 3, 777 },
			["Yezze|shekzeer"] = { 5, 3, 22, 639 },
			["Tpriestlx|shekzeer"] = { 4, 3, 12, 280 },
			["Angrycubanx|shekzeer"] = { 6, 0, 26, 422 },
			["Cherryontop|shekzeer"] = { 4, 2, 70, 767 },
			["Hopedieslast|shekzeer"] = { 4, 2, 33, 407 },
			["Nohealzffs|shekzeer"] = { 4, 2, 43, 803 },
			["Sheidheda|shekzeer"] = { 4, 2, 45, 407 },
			["Qwanya|shekzeer"] = { 3, 0, 15, 767 },
			["Snaredog|shekzeer"] = { 3, 0, 62, 407 },
			["Bibeed|shekzeer"] = { 0, 2, -27, 875 },
			["Jeffkaplan|shekzeer"] = { 2, 0, 40, 820 },
			["Kream|shekzeer"] = { 2, 0, 8, 587 },
			["Cavitaas|ook-ook"] = { 1, 0, 8, 377 },
			["Cavitas|everlook"] = { 1, 0, 8, 409 },
			["Hangaku|shekzeer"] = { 1, 0, 2, 1380 },
			["Minecraftmax|shekzeer"] = { 0, 1, 0, 511 },
			["Repuls|mirage-raceway"] = { 0, 1, -4, 433 },
			["Sixtyzen|everlook"] = { 1, 0, 9, 381 },
			["Xuen|everlook"] = { 1, 0, 9, 409 },
		},
	},
}

