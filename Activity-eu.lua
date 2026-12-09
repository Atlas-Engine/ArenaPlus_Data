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
	built = 1796806824,
	builtText = "2026-12-09 04:00 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Yhwatch|shekzeer"] = { 11, 11, -79, 457 },
			["Roels|shekzeer"] = { 11, 7, 29, 462 },
			["ßonnießlue|shekzeer"] = { 8, 8, -70, 460 },
			["Biggestegoeu|shekzeer"] = { 8, 5, -7, 598 },
			["Doublecheese|shekzeer"] = { 3, 10, -56, 579 },
			["Srtx|shekzeer"] = { 3, 10, -43, 580 },
			["Cõmbustz|shekzeer"] = { 8, 4, 20, 682 },
			["Rainbowrider|shekzeer"] = { 8, 4, 11, 681 },
			["Frannkytv|shekzeer"] = { 3, 8, -31, 520 },
			["Holyknightlx|shekzeer"] = { 7, 4, 13, 511 },
			["Betix|shekzeer"] = { 3, 7, -6, 595 },
			["Bakomba|shekzeer"] = { 7, 2, 39, 675 },
			["Flárin|shekzeer"] = { 7, 2, 31, 676 },
			["Ineo|shekzeer"] = { 2, 6, -13, 665 },
			["Tpriestlx|shekzeer"] = { 4, 3, 12, 460 },
			["Hopedieslast|shekzeer"] = { 4, 2, 33, 587 },
			["Sheidheda|shekzeer"] = { 4, 2, 45, 587 },
			["Királyfickó|shekzeer"] = { 3, 2, 6, 692 },
			["Batix|shekzeer"] = { 1, 2, 0, 561 },
			["Snaredog|shekzeer"] = { 3, 0, 62, 587 },
			["Angrycubanx|shekzeer"] = { 1, 0, 6, 602 },
			["Cavitaas|ook-ook"] = { 1, 0, 8, 557 },
			["Cavitas|everlook"] = { 1, 0, 8, 589 },
			["Deepfull|shekzeer"] = { 0, 1, -5, 673 },
			["Minecraftmax|shekzeer"] = { 0, 1, 0, 691 },
			["Missisclone|shekzeer"] = { 0, 1, 0, 587 },
			["Repuls|mirage-raceway"] = { 0, 1, -4, 613 },
			["Sixtyzen|everlook"] = { 1, 0, 9, 561 },
			["Xuen|everlook"] = { 1, 0, 9, 589 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Ineo|shekzeer"] = { 15, 15, 30, 665 },
			["Yhwatch|shekzeer"] = { 11, 11, -79, 457 },
			["Frannkytv|shekzeer"] = { 6, 14, -70, 520 },
			["Betix|shekzeer"] = { 7, 12, -15, 595 },
			["Biggestegoeu|shekzeer"] = { 12, 7, -9, 598 },
			["Bakomba|shekzeer"] = { 15, 3, 83, 675 },
			["Flárin|shekzeer"] = { 15, 3, 69, 676 },
			["Roels|shekzeer"] = { 11, 7, 29, 462 },
			["Missisclone|shekzeer"] = { 9, 7, 123, 587 },
			["ßonnießlue|shekzeer"] = { 8, 8, -70, 460 },
			["Ivonsa|garalon"] = { 7, 8, -33, 723 },
			["Doublecheese|shekzeer"] = { 3, 10, -56, 579 },
			["Srtx|shekzeer"] = { 3, 10, -43, 580 },
			["Cõmbustz|shekzeer"] = { 8, 4, 20, 682 },
			["Rainbowrider|shekzeer"] = { 8, 4, 11, 681 },
			["Rainbowrïder|shekzeer"] = { 5, 7, -15, 760 },
			["Holyknightlx|shekzeer"] = { 7, 4, 13, 511 },
			["Királyfickó|shekzeer"] = { 7, 4, 2, 692 },
			["Xasos|mirage-raceway"] = { 4, 7, 54, 831 },
			["Batix|shekzeer"] = { 4, 5, 12, 561 },
			["Triplecheese|shekzeer"] = { 5, 4, 39, 721 },
			["Crazyskill|shekzeer"] = { 3, 5, 3, 986 },
			["Deepfull|shekzeer"] = { 2, 6, -17, 673 },
			["Enjoybro|shekzeer"] = { 5, 3, 37, 819 },
			["Shlouh|shekzeer"] = { 3, 5, 3, 958 },
			["Yezze|shekzeer"] = { 5, 3, 22, 819 },
			["Tpriestlx|shekzeer"] = { 4, 3, 12, 460 },
			["Angrycubanx|shekzeer"] = { 6, 0, 26, 602 },
			["Cherryontop|shekzeer"] = { 4, 2, 70, 947 },
			["Hopedieslast|shekzeer"] = { 4, 2, 33, 587 },
			["Nohealzffs|shekzeer"] = { 4, 2, 43, 983 },
			["Sheidheda|shekzeer"] = { 4, 2, 45, 587 },
			["Qwanya|shekzeer"] = { 3, 0, 15, 947 },
			["Snaredog|shekzeer"] = { 3, 0, 62, 587 },
			["Bibeed|shekzeer"] = { 0, 2, -27, 1055 },
			["Jeffkaplan|shekzeer"] = { 2, 0, 40, 1000 },
			["Kream|shekzeer"] = { 2, 0, 8, 767 },
			["Cavitaas|ook-ook"] = { 1, 0, 8, 557 },
			["Cavitas|everlook"] = { 1, 0, 8, 589 },
			["Minecraftmax|shekzeer"] = { 0, 1, 0, 691 },
			["Repuls|mirage-raceway"] = { 0, 1, -4, 613 },
			["Sixtyzen|everlook"] = { 1, 0, 9, 561 },
			["Xuen|everlook"] = { 1, 0, 9, 589 },
		},
	},
}

