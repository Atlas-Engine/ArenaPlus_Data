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
	built = 1796803222,
	builtText = "2026-12-09 03:00 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Ineo|shekzeer"] = { 15, 12, 37, 605 },
			["Yhwatch|shekzeer"] = { 11, 11, -79, 397 },
			["Biggestegoeu|shekzeer"] = { 12, 7, -9, 538 },
			["Bakomba|shekzeer"] = { 15, 3, 83, 615 },
			["Flárin|shekzeer"] = { 15, 3, 69, 616 },
			["Roels|shekzeer"] = { 11, 7, 29, 402 },
			["Frannkytv|shekzeer"] = { 6, 11, -61, 460 },
			["ßonnießlue|shekzeer"] = { 8, 8, -70, 400 },
			["Doublecheese|shekzeer"] = { 3, 10, -56, 519 },
			["Srtx|shekzeer"] = { 3, 10, -43, 520 },
			["Cõmbustz|shekzeer"] = { 8, 4, 20, 622 },
			["Missisclone|shekzeer"] = { 5, 7, 76, 527 },
			["Rainbowrider|shekzeer"] = { 8, 4, 11, 621 },
			["Rainbowrïder|shekzeer"] = { 5, 7, -15, 700 },
			["Holyknightlx|shekzeer"] = { 7, 4, 13, 451 },
			["Királyfickó|shekzeer"] = { 7, 4, 2, 632 },
			["Betix|shekzeer"] = { 3, 7, -6, 535 },
			["Ivonsa|garalon"] = { 5, 5, -20, 663 },
			["Triplecheese|shekzeer"] = { 5, 4, 39, 661 },
			["Deepfull|shekzeer"] = { 2, 6, -17, 613 },
			["Tpriestlx|shekzeer"] = { 4, 3, 12, 400 },
			["Batix|shekzeer"] = { 3, 3, 22, 501 },
			["Hopedieslast|shekzeer"] = { 4, 2, 33, 527 },
			["Sheidheda|shekzeer"] = { 4, 2, 45, 527 },
			["Snaredog|shekzeer"] = { 3, 0, 62, 527 },
			["Kream|shekzeer"] = { 2, 0, 8, 707 },
			["Angrycubanx|shekzeer"] = { 1, 0, 6, 542 },
			["Cavitaas|ook-ook"] = { 1, 0, 8, 497 },
			["Cavitas|everlook"] = { 1, 0, 8, 529 },
			["Minecraftmax|shekzeer"] = { 0, 1, 0, 631 },
			["Repuls|mirage-raceway"] = { 0, 1, -4, 553 },
			["Sixtyzen|everlook"] = { 1, 0, 9, 501 },
			["Xuen|everlook"] = { 1, 0, 9, 529 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Ineo|shekzeer"] = { 15, 15, 30, 605 },
			["Yhwatch|shekzeer"] = { 11, 11, -79, 397 },
			["Frannkytv|shekzeer"] = { 6, 14, -70, 460 },
			["Betix|shekzeer"] = { 7, 12, -15, 535 },
			["Biggestegoeu|shekzeer"] = { 12, 7, -9, 538 },
			["Bakomba|shekzeer"] = { 15, 3, 83, 615 },
			["Flárin|shekzeer"] = { 15, 3, 69, 616 },
			["Roels|shekzeer"] = { 11, 7, 29, 402 },
			["Missisclone|shekzeer"] = { 9, 7, 123, 527 },
			["ßonnießlue|shekzeer"] = { 8, 8, -70, 400 },
			["Ivonsa|garalon"] = { 7, 8, -33, 663 },
			["Doublecheese|shekzeer"] = { 3, 10, -56, 519 },
			["Srtx|shekzeer"] = { 3, 10, -43, 520 },
			["Cõmbustz|shekzeer"] = { 8, 4, 20, 622 },
			["Rainbowrider|shekzeer"] = { 8, 4, 11, 621 },
			["Rainbowrïder|shekzeer"] = { 5, 7, -15, 700 },
			["Holyknightlx|shekzeer"] = { 7, 4, 13, 451 },
			["Királyfickó|shekzeer"] = { 7, 4, 2, 632 },
			["Xasos|mirage-raceway"] = { 4, 7, 54, 771 },
			["Batix|shekzeer"] = { 4, 5, 12, 501 },
			["Triplecheese|shekzeer"] = { 5, 4, 39, 661 },
			["Crazyskill|shekzeer"] = { 3, 5, 3, 926 },
			["Deepfull|shekzeer"] = { 2, 6, -17, 613 },
			["Enjoybro|shekzeer"] = { 5, 3, 37, 759 },
			["Shlouh|shekzeer"] = { 3, 5, 3, 898 },
			["Yezze|shekzeer"] = { 5, 3, 22, 759 },
			["Tpriestlx|shekzeer"] = { 4, 3, 12, 400 },
			["Angrycubanx|shekzeer"] = { 6, 0, 26, 542 },
			["Cherryontop|shekzeer"] = { 4, 2, 70, 887 },
			["Hopedieslast|shekzeer"] = { 4, 2, 33, 527 },
			["Nohealzffs|shekzeer"] = { 4, 2, 43, 923 },
			["Sheidheda|shekzeer"] = { 4, 2, 45, 527 },
			["Qwanya|shekzeer"] = { 3, 0, 15, 887 },
			["Snaredog|shekzeer"] = { 3, 0, 62, 527 },
			["Bibeed|shekzeer"] = { 0, 2, -27, 995 },
			["Jeffkaplan|shekzeer"] = { 2, 0, 40, 940 },
			["Kream|shekzeer"] = { 2, 0, 8, 707 },
			["Cavitaas|ook-ook"] = { 1, 0, 8, 497 },
			["Cavitas|everlook"] = { 1, 0, 8, 529 },
			["Minecraftmax|shekzeer"] = { 0, 1, 0, 631 },
			["Repuls|mirage-raceway"] = { 0, 1, -4, 553 },
			["Sixtyzen|everlook"] = { 1, 0, 9, 501 },
			["Xuen|everlook"] = { 1, 0, 9, 529 },
		},
	},
}

