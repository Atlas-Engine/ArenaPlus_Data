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
	built = 1796835623,
	builtText = "2026-12-09 12:00 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Goagil|shekzeer"] = { 2, 1, 41, 25 },
			["Anadosova|shekzeer"] = { 0, 2, -4, 21 },
			["Marlk|shekzeer"] = { 0, 2, -21, 37 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Goagil|shekzeer"] = { 2, 1, 41, 25 },
			["Anadosova|shekzeer"] = { 0, 2, -4, 21 },
			["Marlk|shekzeer"] = { 0, 2, -21, 37 },
			["Bradorn|shekzeer"] = { 0, 1, 0, 161 },
			["Kream|shekzeer"] = { 1, 0, 3, 167 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Goagil|shekzeer"] = { 2, 1, 41, 25 },
			["Anadosova|shekzeer"] = { 0, 2, -4, 21 },
			["Marlk|shekzeer"] = { 0, 2, -21, 37 },
			["Betix|shekzeer"] = { 1, 0, 4, 186 },
			["Bradorn|shekzeer"] = { 0, 1, 0, 161 },
			["Cavernicola|garalon"] = { 0, 1, -2, 191 },
			["Kream|shekzeer"] = { 1, 0, 3, 167 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Goagil|shekzeer"] = { 2, 1, 41, 25 },
			["Anadosova|shekzeer"] = { 0, 2, -4, 21 },
			["Marlk|shekzeer"] = { 0, 2, -21, 37 },
			["Betix|shekzeer"] = { 1, 0, 4, 186 },
			["Bradorn|shekzeer"] = { 0, 1, 0, 161 },
			["Cavernicola|garalon"] = { 0, 1, -2, 191 },
			["Kream|shekzeer"] = { 1, 0, 3, 167 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Ineo|shekzeer"] = { 15, 15, 30, 1145 },
			["Yhwatch|shekzeer"] = { 11, 11, -79, 937 },
			["Betix|shekzeer"] = { 8, 12, -11, 186 },
			["Frannkytv|shekzeer"] = { 6, 14, -70, 1000 },
			["Biggestegoeu|shekzeer"] = { 12, 7, -9, 1078 },
			["Bakomba|shekzeer"] = { 15, 3, 83, 1155 },
			["Flárin|shekzeer"] = { 15, 3, 69, 1156 },
			["Roels|shekzeer"] = { 11, 7, 29, 942 },
			["Missisclone|shekzeer"] = { 9, 7, 123, 1067 },
			["ßonnießlue|shekzeer"] = { 8, 8, -70, 940 },
			["Ivonsa|garalon"] = { 7, 8, -33, 1203 },
			["Doublecheese|shekzeer"] = { 3, 10, -56, 1059 },
			["Srtx|shekzeer"] = { 3, 10, -43, 1060 },
			["Cõmbustz|shekzeer"] = { 8, 4, 20, 1162 },
			["Rainbowrider|shekzeer"] = { 8, 4, 11, 1161 },
			["Rainbowrïder|shekzeer"] = { 5, 7, -15, 1240 },
			["Holyknightlx|shekzeer"] = { 7, 4, 13, 991 },
			["Királyfickó|shekzeer"] = { 7, 4, 2, 1172 },
			["Xasos|mirage-raceway"] = { 4, 7, 54, 1311 },
			["Batix|shekzeer"] = { 4, 5, 12, 1041 },
			["Triplecheese|shekzeer"] = { 5, 4, 39, 1201 },
			["Deepfull|shekzeer"] = { 2, 6, -17, 1153 },
			["Enjoybro|shekzeer"] = { 5, 3, 37, 1299 },
			["Shlouh|shekzeer"] = { 3, 5, 3, 1438 },
			["Yezze|shekzeer"] = { 5, 3, 22, 1299 },
			["Tpriestlx|shekzeer"] = { 4, 3, 12, 940 },
			["Cherryontop|shekzeer"] = { 4, 2, 70, 1427 },
			["Hopedieslast|shekzeer"] = { 4, 2, 33, 1067 },
			["Sheidheda|shekzeer"] = { 4, 2, 45, 1067 },
			["Angrycubanx|shekzeer"] = { 4, 0, 17, 1082 },
			["Goagil|shekzeer"] = { 2, 1, 41, 25 },
			["Kream|shekzeer"] = { 3, 0, 11, 167 },
			["Qwanya|shekzeer"] = { 3, 0, 15, 1427 },
			["Snaredog|shekzeer"] = { 3, 0, 62, 1067 },
			["Anadosova|shekzeer"] = { 0, 2, -4, 21 },
			["Marlk|shekzeer"] = { 0, 2, -21, 37 },
			["Bradorn|shekzeer"] = { 0, 1, 0, 161 },
			["Cavernicola|garalon"] = { 0, 1, -2, 191 },
			["Cavitaas|ook-ook"] = { 1, 0, 8, 1037 },
			["Cavitas|everlook"] = { 1, 0, 8, 1069 },
			["Minecraftmax|shekzeer"] = { 0, 1, 0, 1171 },
			["Repuls|mirage-raceway"] = { 0, 1, -4, 1093 },
			["Sixtyzen|everlook"] = { 1, 0, 9, 1041 },
			["Xuen|everlook"] = { 1, 0, 9, 1069 },
		},
	},
}

