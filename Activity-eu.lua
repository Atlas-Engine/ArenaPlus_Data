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
	built = 1796828421,
	builtText = "2026-12-09 10:00 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Kream|shekzeer"] = { 1, 0, 3, 47 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Betix|shekzeer"] = { 1, 0, 4, 66 },
			["Cavernicola|garalon"] = { 0, 1, -2, 71 },
			["Kream|shekzeer"] = { 1, 0, 3, 47 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Betix|shekzeer"] = { 1, 0, 4, 66 },
			["Cavernicola|garalon"] = { 0, 1, -2, 71 },
			["Kream|shekzeer"] = { 1, 0, 3, 47 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Betix|shekzeer"] = { 1, 0, 4, 66 },
			["Cavernicola|garalon"] = { 0, 1, -2, 71 },
			["Kream|shekzeer"] = { 1, 0, 3, 47 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Ineo|shekzeer"] = { 15, 15, 30, 1025 },
			["Yhwatch|shekzeer"] = { 11, 11, -79, 817 },
			["Betix|shekzeer"] = { 8, 12, -11, 66 },
			["Frannkytv|shekzeer"] = { 6, 14, -70, 880 },
			["Biggestegoeu|shekzeer"] = { 12, 7, -9, 958 },
			["Bakomba|shekzeer"] = { 15, 3, 83, 1035 },
			["Flárin|shekzeer"] = { 15, 3, 69, 1036 },
			["Roels|shekzeer"] = { 11, 7, 29, 822 },
			["Missisclone|shekzeer"] = { 9, 7, 123, 947 },
			["ßonnießlue|shekzeer"] = { 8, 8, -70, 820 },
			["Ivonsa|garalon"] = { 7, 8, -33, 1083 },
			["Doublecheese|shekzeer"] = { 3, 10, -56, 939 },
			["Srtx|shekzeer"] = { 3, 10, -43, 940 },
			["Cõmbustz|shekzeer"] = { 8, 4, 20, 1042 },
			["Rainbowrider|shekzeer"] = { 8, 4, 11, 1041 },
			["Rainbowrïder|shekzeer"] = { 5, 7, -15, 1120 },
			["Holyknightlx|shekzeer"] = { 7, 4, 13, 871 },
			["Királyfickó|shekzeer"] = { 7, 4, 2, 1052 },
			["Xasos|mirage-raceway"] = { 4, 7, 54, 1191 },
			["Batix|shekzeer"] = { 4, 5, 12, 921 },
			["Triplecheese|shekzeer"] = { 5, 4, 39, 1081 },
			["Crazyskill|shekzeer"] = { 3, 5, 3, 1346 },
			["Deepfull|shekzeer"] = { 2, 6, -17, 1033 },
			["Enjoybro|shekzeer"] = { 5, 3, 37, 1179 },
			["Shlouh|shekzeer"] = { 3, 5, 3, 1317 },
			["Yezze|shekzeer"] = { 5, 3, 22, 1179 },
			["Tpriestlx|shekzeer"] = { 4, 3, 12, 820 },
			["Angrycubanx|shekzeer"] = { 6, 0, 26, 962 },
			["Cherryontop|shekzeer"] = { 4, 2, 70, 1307 },
			["Hopedieslast|shekzeer"] = { 4, 2, 33, 947 },
			["Nohealzffs|shekzeer"] = { 4, 2, 43, 1343 },
			["Sheidheda|shekzeer"] = { 4, 2, 45, 947 },
			["Kream|shekzeer"] = { 3, 0, 11, 47 },
			["Qwanya|shekzeer"] = { 3, 0, 15, 1307 },
			["Snaredog|shekzeer"] = { 3, 0, 62, 947 },
			["Bibeed|shekzeer"] = { 0, 2, -27, 1415 },
			["Jeffkaplan|shekzeer"] = { 2, 0, 40, 1360 },
			["Cavernicola|garalon"] = { 0, 1, -2, 71 },
			["Cavitaas|ook-ook"] = { 1, 0, 8, 917 },
			["Cavitas|everlook"] = { 1, 0, 8, 949 },
			["Minecraftmax|shekzeer"] = { 0, 1, 0, 1051 },
			["Repuls|mirage-raceway"] = { 0, 1, -4, 973 },
			["Sixtyzen|everlook"] = { 1, 0, 9, 921 },
			["Xuen|everlook"] = { 1, 0, 9, 949 },
		},
	},
}

