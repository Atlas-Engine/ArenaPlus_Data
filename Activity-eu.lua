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
	built = 1796799625,
	builtText = "2026-12-09 02:00 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Roels|shekzeer"] = { 9, 6, 34, 342 },
			["ßonnießlue|shekzeer"] = { 6, 8, -76, 340 },
			["Yhwatch|shekzeer"] = { 6, 8, -63, 337 },
			["Tpriestlx|shekzeer"] = { 4, 3, 12, 340 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Ineo|shekzeer"] = { 15, 12, 37, 545 },
			["Yhwatch|shekzeer"] = { 11, 11, -79, 337 },
			["Biggestegoeu|shekzeer"] = { 12, 7, -9, 478 },
			["Bakomba|shekzeer"] = { 15, 3, 83, 555 },
			["Flárin|shekzeer"] = { 15, 3, 69, 556 },
			["Roels|shekzeer"] = { 11, 7, 29, 342 },
			["Betix|shekzeer"] = { 5, 12, -25, 475 },
			["Frannkytv|shekzeer"] = { 6, 11, -61, 400 },
			["ßonnießlue|shekzeer"] = { 8, 8, -70, 340 },
			["Doublecheese|shekzeer"] = { 3, 10, -56, 459 },
			["Srtx|shekzeer"] = { 3, 10, -43, 460 },
			["Cõmbustz|shekzeer"] = { 8, 4, 20, 562 },
			["Missisclone|shekzeer"] = { 5, 7, 76, 467 },
			["Rainbowrider|shekzeer"] = { 8, 4, 11, 561 },
			["Rainbowrïder|shekzeer"] = { 5, 7, -15, 640 },
			["Holyknightlx|shekzeer"] = { 7, 4, 13, 391 },
			["Királyfickó|shekzeer"] = { 7, 4, 2, 572 },
			["Xasos|mirage-raceway"] = { 4, 7, 54, 711 },
			["Ivonsa|garalon"] = { 5, 5, -20, 603 },
			["Triplecheese|shekzeer"] = { 5, 4, 39, 601 },
			["Deepfull|shekzeer"] = { 2, 6, -17, 553 },
			["Enjoybro|shekzeer"] = { 5, 3, 37, 699 },
			["Yezze|shekzeer"] = { 5, 3, 22, 699 },
			["Tpriestlx|shekzeer"] = { 4, 3, 12, 340 },
			["Batix|shekzeer"] = { 3, 3, 22, 441 },
			["Hopedieslast|shekzeer"] = { 4, 2, 33, 467 },
			["Sheidheda|shekzeer"] = { 4, 2, 45, 467 },
			["Snaredog|shekzeer"] = { 3, 0, 62, 467 },
			["Kream|shekzeer"] = { 2, 0, 8, 647 },
			["Angrycubanx|shekzeer"] = { 1, 0, 6, 482 },
			["Cavitaas|ook-ook"] = { 1, 0, 8, 437 },
			["Cavitas|everlook"] = { 1, 0, 8, 469 },
			["Minecraftmax|shekzeer"] = { 0, 1, 0, 571 },
			["Repuls|mirage-raceway"] = { 0, 1, -4, 493 },
			["Sixtyzen|everlook"] = { 1, 0, 9, 441 },
			["Xuen|everlook"] = { 1, 0, 9, 469 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Ineo|shekzeer"] = { 15, 15, 30, 545 },
			["Yhwatch|shekzeer"] = { 11, 11, -79, 337 },
			["Frannkytv|shekzeer"] = { 6, 14, -70, 400 },
			["Betix|shekzeer"] = { 7, 12, -15, 475 },
			["Biggestegoeu|shekzeer"] = { 12, 7, -9, 478 },
			["Bakomba|shekzeer"] = { 15, 3, 83, 555 },
			["Flárin|shekzeer"] = { 15, 3, 69, 556 },
			["Roels|shekzeer"] = { 11, 7, 29, 342 },
			["Missisclone|shekzeer"] = { 9, 7, 123, 467 },
			["ßonnießlue|shekzeer"] = { 8, 8, -70, 340 },
			["Ivonsa|garalon"] = { 7, 8, -33, 603 },
			["Doublecheese|shekzeer"] = { 3, 10, -56, 459 },
			["Srtx|shekzeer"] = { 3, 10, -43, 460 },
			["Cõmbustz|shekzeer"] = { 8, 4, 20, 562 },
			["Rainbowrider|shekzeer"] = { 8, 4, 11, 561 },
			["Rainbowrïder|shekzeer"] = { 5, 7, -15, 640 },
			["Holyknightlx|shekzeer"] = { 7, 4, 13, 391 },
			["Királyfickó|shekzeer"] = { 7, 4, 2, 572 },
			["Xasos|mirage-raceway"] = { 4, 7, 54, 711 },
			["Batix|shekzeer"] = { 4, 5, 12, 441 },
			["Triplecheese|shekzeer"] = { 5, 4, 39, 601 },
			["Crazyskill|shekzeer"] = { 3, 5, 3, 866 },
			["Deepfull|shekzeer"] = { 2, 6, -17, 553 },
			["Enjoybro|shekzeer"] = { 5, 3, 37, 699 },
			["Shlouh|shekzeer"] = { 3, 5, 3, 838 },
			["Yezze|shekzeer"] = { 5, 3, 22, 699 },
			["Tpriestlx|shekzeer"] = { 4, 3, 12, 340 },
			["Angrycubanx|shekzeer"] = { 6, 0, 26, 482 },
			["Cherryontop|shekzeer"] = { 4, 2, 70, 827 },
			["Hopedieslast|shekzeer"] = { 4, 2, 33, 467 },
			["Nohealzffs|shekzeer"] = { 4, 2, 43, 863 },
			["Sheidheda|shekzeer"] = { 4, 2, 45, 467 },
			["Qwanya|shekzeer"] = { 3, 0, 15, 827 },
			["Snaredog|shekzeer"] = { 3, 0, 62, 467 },
			["Bibeed|shekzeer"] = { 0, 2, -27, 935 },
			["Jeffkaplan|shekzeer"] = { 2, 0, 40, 880 },
			["Kream|shekzeer"] = { 2, 0, 8, 647 },
			["Cavitaas|ook-ook"] = { 1, 0, 8, 437 },
			["Cavitas|everlook"] = { 1, 0, 8, 469 },
			["Minecraftmax|shekzeer"] = { 0, 1, 0, 571 },
			["Repuls|mirage-raceway"] = { 0, 1, -4, 493 },
			["Sixtyzen|everlook"] = { 1, 0, 9, 441 },
			["Xuen|everlook"] = { 1, 0, 9, 469 },
		},
	},
}

