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
	built = 1796832023,
	builtText = "2026-12-09 11:00 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Betix|shekzeer"] = { 1, 0, 4, 126 },
			["Bradorn|shekzeer"] = { 0, 1, 0, 101 },
			["Cavernicola|garalon"] = { 0, 1, -2, 131 },
			["Kream|shekzeer"] = { 1, 0, 3, 107 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Betix|shekzeer"] = { 1, 0, 4, 126 },
			["Bradorn|shekzeer"] = { 0, 1, 0, 101 },
			["Cavernicola|garalon"] = { 0, 1, -2, 131 },
			["Kream|shekzeer"] = { 1, 0, 3, 107 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Betix|shekzeer"] = { 1, 0, 4, 126 },
			["Bradorn|shekzeer"] = { 0, 1, 0, 101 },
			["Cavernicola|garalon"] = { 0, 1, -2, 131 },
			["Kream|shekzeer"] = { 1, 0, 3, 107 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Ineo|shekzeer"] = { 15, 15, 30, 1085 },
			["Yhwatch|shekzeer"] = { 11, 11, -79, 877 },
			["Betix|shekzeer"] = { 8, 12, -11, 126 },
			["Frannkytv|shekzeer"] = { 6, 14, -70, 940 },
			["Biggestegoeu|shekzeer"] = { 12, 7, -9, 1018 },
			["Bakomba|shekzeer"] = { 15, 3, 83, 1095 },
			["Flárin|shekzeer"] = { 15, 3, 69, 1096 },
			["Roels|shekzeer"] = { 11, 7, 29, 882 },
			["Missisclone|shekzeer"] = { 9, 7, 123, 1007 },
			["ßonnießlue|shekzeer"] = { 8, 8, -70, 880 },
			["Ivonsa|garalon"] = { 7, 8, -33, 1143 },
			["Doublecheese|shekzeer"] = { 3, 10, -56, 999 },
			["Srtx|shekzeer"] = { 3, 10, -43, 1000 },
			["Cõmbustz|shekzeer"] = { 8, 4, 20, 1102 },
			["Rainbowrider|shekzeer"] = { 8, 4, 11, 1101 },
			["Rainbowrïder|shekzeer"] = { 5, 7, -15, 1180 },
			["Holyknightlx|shekzeer"] = { 7, 4, 13, 931 },
			["Királyfickó|shekzeer"] = { 7, 4, 2, 1112 },
			["Xasos|mirage-raceway"] = { 4, 7, 54, 1251 },
			["Batix|shekzeer"] = { 4, 5, 12, 981 },
			["Triplecheese|shekzeer"] = { 5, 4, 39, 1141 },
			["Crazyskill|shekzeer"] = { 3, 5, 3, 1406 },
			["Deepfull|shekzeer"] = { 2, 6, -17, 1093 },
			["Enjoybro|shekzeer"] = { 5, 3, 37, 1239 },
			["Shlouh|shekzeer"] = { 3, 5, 3, 1378 },
			["Yezze|shekzeer"] = { 5, 3, 22, 1239 },
			["Tpriestlx|shekzeer"] = { 4, 3, 12, 880 },
			["Cherryontop|shekzeer"] = { 4, 2, 70, 1367 },
			["Hopedieslast|shekzeer"] = { 4, 2, 33, 1007 },
			["Nohealzffs|shekzeer"] = { 4, 2, 43, 1403 },
			["Sheidheda|shekzeer"] = { 4, 2, 45, 1007 },
			["Angrycubanx|shekzeer"] = { 4, 0, 17, 1022 },
			["Kream|shekzeer"] = { 3, 0, 11, 107 },
			["Qwanya|shekzeer"] = { 3, 0, 15, 1367 },
			["Snaredog|shekzeer"] = { 3, 0, 62, 1007 },
			["Jeffkaplan|shekzeer"] = { 2, 0, 40, 1420 },
			["Bradorn|shekzeer"] = { 0, 1, 0, 101 },
			["Cavernicola|garalon"] = { 0, 1, -2, 131 },
			["Cavitaas|ook-ook"] = { 1, 0, 8, 977 },
			["Cavitas|everlook"] = { 1, 0, 8, 1009 },
			["Minecraftmax|shekzeer"] = { 0, 1, 0, 1111 },
			["Repuls|mirage-raceway"] = { 0, 1, -4, 1033 },
			["Sixtyzen|everlook"] = { 1, 0, 9, 981 },
			["Xuen|everlook"] = { 1, 0, 9, 1009 },
		},
	},
}

