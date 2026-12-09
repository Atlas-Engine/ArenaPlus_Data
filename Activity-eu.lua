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
	built = 1796814027,
	builtText = "2026-12-09 06:00 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Yhwatch|shekzeer"] = { 11, 11, -79, 577 },
			["Roels|shekzeer"] = { 11, 7, 29, 582 },
			["ßonnießlue|shekzeer"] = { 8, 8, -70, 580 },
			["Biggestegoeu|shekzeer"] = { 8, 5, -7, 718 },
			["Frannkytv|shekzeer"] = { 3, 8, -31, 640 },
			["Holyknightlx|shekzeer"] = { 7, 4, 13, 632 },
			["Betix|shekzeer"] = { 3, 7, -6, 715 },
			["Doublecheese|shekzeer"] = { 2, 7, -43, 699 },
			["Srtx|shekzeer"] = { 2, 7, -34, 700 },
			["Tpriestlx|shekzeer"] = { 4, 3, 12, 580 },
			["Hopedieslast|shekzeer"] = { 4, 2, 33, 707 },
			["Sheidheda|shekzeer"] = { 4, 2, 45, 707 },
			["Snaredog|shekzeer"] = { 3, 0, 62, 707 },
			["Batix|shekzeer"] = { 0, 1, -2, 681 },
			["Cavitaas|ook-ook"] = { 1, 0, 8, 677 },
			["Cavitas|everlook"] = { 1, 0, 8, 709 },
			["Missisclone|shekzeer"] = { 0, 1, 0, 707 },
			["Sixtyzen|everlook"] = { 1, 0, 9, 682 },
			["Xuen|everlook"] = { 1, 0, 9, 709 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Ineo|shekzeer"] = { 15, 15, 30, 785 },
			["Yhwatch|shekzeer"] = { 11, 11, -79, 577 },
			["Frannkytv|shekzeer"] = { 6, 14, -70, 640 },
			["Betix|shekzeer"] = { 7, 12, -15, 715 },
			["Biggestegoeu|shekzeer"] = { 12, 7, -9, 718 },
			["Bakomba|shekzeer"] = { 15, 3, 83, 795 },
			["Flárin|shekzeer"] = { 15, 3, 69, 796 },
			["Roels|shekzeer"] = { 11, 7, 29, 582 },
			["Missisclone|shekzeer"] = { 9, 7, 123, 707 },
			["ßonnießlue|shekzeer"] = { 8, 8, -70, 580 },
			["Ivonsa|garalon"] = { 7, 8, -33, 843 },
			["Doublecheese|shekzeer"] = { 3, 10, -56, 699 },
			["Srtx|shekzeer"] = { 3, 10, -43, 700 },
			["Cõmbustz|shekzeer"] = { 8, 4, 20, 802 },
			["Rainbowrider|shekzeer"] = { 8, 4, 11, 801 },
			["Rainbowrïder|shekzeer"] = { 5, 7, -15, 880 },
			["Holyknightlx|shekzeer"] = { 7, 4, 13, 632 },
			["Királyfickó|shekzeer"] = { 7, 4, 2, 812 },
			["Xasos|mirage-raceway"] = { 4, 7, 54, 951 },
			["Batix|shekzeer"] = { 4, 5, 12, 681 },
			["Triplecheese|shekzeer"] = { 5, 4, 39, 841 },
			["Crazyskill|shekzeer"] = { 3, 5, 3, 1106 },
			["Deepfull|shekzeer"] = { 2, 6, -17, 793 },
			["Enjoybro|shekzeer"] = { 5, 3, 37, 939 },
			["Shlouh|shekzeer"] = { 3, 5, 3, 1078 },
			["Yezze|shekzeer"] = { 5, 3, 22, 939 },
			["Tpriestlx|shekzeer"] = { 4, 3, 12, 580 },
			["Angrycubanx|shekzeer"] = { 6, 0, 26, 722 },
			["Cherryontop|shekzeer"] = { 4, 2, 70, 1067 },
			["Hopedieslast|shekzeer"] = { 4, 2, 33, 707 },
			["Nohealzffs|shekzeer"] = { 4, 2, 43, 1103 },
			["Sheidheda|shekzeer"] = { 4, 2, 45, 707 },
			["Qwanya|shekzeer"] = { 3, 0, 15, 1067 },
			["Snaredog|shekzeer"] = { 3, 0, 62, 707 },
			["Bibeed|shekzeer"] = { 0, 2, -27, 1175 },
			["Jeffkaplan|shekzeer"] = { 2, 0, 40, 1120 },
			["Kream|shekzeer"] = { 2, 0, 8, 887 },
			["Cavitaas|ook-ook"] = { 1, 0, 8, 677 },
			["Cavitas|everlook"] = { 1, 0, 8, 709 },
			["Minecraftmax|shekzeer"] = { 0, 1, 0, 811 },
			["Repuls|mirage-raceway"] = { 0, 1, -4, 733 },
			["Sixtyzen|everlook"] = { 1, 0, 9, 682 },
			["Xuen|everlook"] = { 1, 0, 9, 709 },
		},
	},
}

