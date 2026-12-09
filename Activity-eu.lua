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
	built = 1796810425,
	builtText = "2026-12-09 05:00 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Yhwatch|shekzeer"] = { 11, 11, -79, 517 },
			["Roels|shekzeer"] = { 11, 7, 29, 522 },
			["ßonnießlue|shekzeer"] = { 8, 8, -70, 520 },
			["Biggestegoeu|shekzeer"] = { 8, 5, -7, 658 },
			["Frannkytv|shekzeer"] = { 3, 8, -31, 580 },
			["Holyknightlx|shekzeer"] = { 7, 4, 13, 571 },
			["Betix|shekzeer"] = { 3, 7, -6, 655 },
			["Doublecheese|shekzeer"] = { 2, 7, -43, 639 },
			["Srtx|shekzeer"] = { 2, 7, -34, 640 },
			["Tpriestlx|shekzeer"] = { 4, 3, 12, 520 },
			["Hopedieslast|shekzeer"] = { 4, 2, 33, 647 },
			["Sheidheda|shekzeer"] = { 4, 2, 45, 647 },
			["Snaredog|shekzeer"] = { 3, 0, 62, 647 },
			["Angrycubanx|shekzeer"] = { 1, 0, 6, 662 },
			["Batix|shekzeer"] = { 0, 1, -2, 621 },
			["Cavitaas|ook-ook"] = { 1, 0, 8, 617 },
			["Cavitas|everlook"] = { 1, 0, 8, 649 },
			["Missisclone|shekzeer"] = { 0, 1, 0, 647 },
			["Repuls|mirage-raceway"] = { 0, 1, -4, 673 },
			["Sixtyzen|everlook"] = { 1, 0, 9, 621 },
			["Xuen|everlook"] = { 1, 0, 9, 649 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Ineo|shekzeer"] = { 15, 15, 30, 725 },
			["Yhwatch|shekzeer"] = { 11, 11, -79, 517 },
			["Frannkytv|shekzeer"] = { 6, 14, -70, 580 },
			["Betix|shekzeer"] = { 7, 12, -15, 655 },
			["Biggestegoeu|shekzeer"] = { 12, 7, -9, 658 },
			["Bakomba|shekzeer"] = { 15, 3, 83, 735 },
			["Flárin|shekzeer"] = { 15, 3, 69, 736 },
			["Roels|shekzeer"] = { 11, 7, 29, 522 },
			["Missisclone|shekzeer"] = { 9, 7, 123, 647 },
			["ßonnießlue|shekzeer"] = { 8, 8, -70, 520 },
			["Ivonsa|garalon"] = { 7, 8, -33, 783 },
			["Doublecheese|shekzeer"] = { 3, 10, -56, 639 },
			["Srtx|shekzeer"] = { 3, 10, -43, 640 },
			["Cõmbustz|shekzeer"] = { 8, 4, 20, 742 },
			["Rainbowrider|shekzeer"] = { 8, 4, 11, 741 },
			["Rainbowrïder|shekzeer"] = { 5, 7, -15, 820 },
			["Holyknightlx|shekzeer"] = { 7, 4, 13, 571 },
			["Királyfickó|shekzeer"] = { 7, 4, 2, 752 },
			["Xasos|mirage-raceway"] = { 4, 7, 54, 891 },
			["Batix|shekzeer"] = { 4, 5, 12, 621 },
			["Triplecheese|shekzeer"] = { 5, 4, 39, 781 },
			["Crazyskill|shekzeer"] = { 3, 5, 3, 1046 },
			["Deepfull|shekzeer"] = { 2, 6, -17, 733 },
			["Enjoybro|shekzeer"] = { 5, 3, 37, 879 },
			["Shlouh|shekzeer"] = { 3, 5, 3, 1018 },
			["Yezze|shekzeer"] = { 5, 3, 22, 879 },
			["Tpriestlx|shekzeer"] = { 4, 3, 12, 520 },
			["Angrycubanx|shekzeer"] = { 6, 0, 26, 662 },
			["Cherryontop|shekzeer"] = { 4, 2, 70, 1007 },
			["Hopedieslast|shekzeer"] = { 4, 2, 33, 647 },
			["Nohealzffs|shekzeer"] = { 4, 2, 43, 1043 },
			["Sheidheda|shekzeer"] = { 4, 2, 45, 647 },
			["Qwanya|shekzeer"] = { 3, 0, 15, 1007 },
			["Snaredog|shekzeer"] = { 3, 0, 62, 647 },
			["Bibeed|shekzeer"] = { 0, 2, -27, 1115 },
			["Jeffkaplan|shekzeer"] = { 2, 0, 40, 1060 },
			["Kream|shekzeer"] = { 2, 0, 8, 827 },
			["Cavitaas|ook-ook"] = { 1, 0, 8, 617 },
			["Cavitas|everlook"] = { 1, 0, 8, 649 },
			["Minecraftmax|shekzeer"] = { 0, 1, 0, 751 },
			["Repuls|mirage-raceway"] = { 0, 1, -4, 673 },
			["Sixtyzen|everlook"] = { 1, 0, 9, 621 },
			["Xuen|everlook"] = { 1, 0, 9, 649 },
		},
	},
}

