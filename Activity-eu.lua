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
	built = 1796824834,
	builtText = "2026-12-09 09:00 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Betix|shekzeer"] = { 1, 0, 4, 6 },
			["Cavernicola|garalon"] = { 0, 1, -2, 11 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Betix|shekzeer"] = { 1, 0, 4, 6 },
			["Cavernicola|garalon"] = { 0, 1, -2, 11 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Betix|shekzeer"] = { 1, 0, 4, 6 },
			["Cavernicola|garalon"] = { 0, 1, -2, 11 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Betix|shekzeer"] = { 1, 0, 4, 6 },
			["Cavernicola|garalon"] = { 0, 1, -2, 11 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Ineo|shekzeer"] = { 15, 15, 30, 965 },
			["Yhwatch|shekzeer"] = { 11, 11, -79, 758 },
			["Betix|shekzeer"] = { 8, 12, -11, 6 },
			["Frannkytv|shekzeer"] = { 6, 14, -70, 820 },
			["Biggestegoeu|shekzeer"] = { 12, 7, -9, 898 },
			["Bakomba|shekzeer"] = { 15, 3, 83, 975 },
			["Flárin|shekzeer"] = { 15, 3, 69, 976 },
			["Roels|shekzeer"] = { 11, 7, 29, 762 },
			["Missisclone|shekzeer"] = { 9, 7, 123, 888 },
			["ßonnießlue|shekzeer"] = { 8, 8, -70, 760 },
			["Ivonsa|garalon"] = { 7, 8, -33, 1023 },
			["Doublecheese|shekzeer"] = { 3, 10, -56, 879 },
			["Srtx|shekzeer"] = { 3, 10, -43, 880 },
			["Cõmbustz|shekzeer"] = { 8, 4, 20, 983 },
			["Rainbowrider|shekzeer"] = { 8, 4, 11, 981 },
			["Rainbowrïder|shekzeer"] = { 5, 7, -15, 1060 },
			["Holyknightlx|shekzeer"] = { 7, 4, 13, 812 },
			["Királyfickó|shekzeer"] = { 7, 4, 2, 992 },
			["Xasos|mirage-raceway"] = { 4, 7, 54, 1131 },
			["Batix|shekzeer"] = { 4, 5, 12, 861 },
			["Triplecheese|shekzeer"] = { 5, 4, 39, 1021 },
			["Crazyskill|shekzeer"] = { 3, 5, 3, 1286 },
			["Deepfull|shekzeer"] = { 2, 6, -17, 973 },
			["Enjoybro|shekzeer"] = { 5, 3, 37, 1119 },
			["Shlouh|shekzeer"] = { 3, 5, 3, 1258 },
			["Yezze|shekzeer"] = { 5, 3, 22, 1119 },
			["Tpriestlx|shekzeer"] = { 4, 3, 12, 761 },
			["Angrycubanx|shekzeer"] = { 6, 0, 26, 902 },
			["Cherryontop|shekzeer"] = { 4, 2, 70, 1248 },
			["Hopedieslast|shekzeer"] = { 4, 2, 33, 888 },
			["Nohealzffs|shekzeer"] = { 4, 2, 43, 1283 },
			["Sheidheda|shekzeer"] = { 4, 2, 45, 888 },
			["Qwanya|shekzeer"] = { 3, 0, 15, 1248 },
			["Snaredog|shekzeer"] = { 3, 0, 62, 888 },
			["Bibeed|shekzeer"] = { 0, 2, -27, 1355 },
			["Jeffkaplan|shekzeer"] = { 2, 0, 40, 1300 },
			["Kream|shekzeer"] = { 2, 0, 8, 1068 },
			["Cavernicola|garalon"] = { 0, 1, -2, 11 },
			["Cavitaas|ook-ook"] = { 1, 0, 8, 857 },
			["Cavitas|everlook"] = { 1, 0, 8, 889 },
			["Minecraftmax|shekzeer"] = { 0, 1, 0, 992 },
			["Repuls|mirage-raceway"] = { 0, 1, -4, 913 },
			["Sixtyzen|everlook"] = { 1, 0, 9, 862 },
			["Xuen|everlook"] = { 1, 0, 9, 889 },
		},
	},
}

