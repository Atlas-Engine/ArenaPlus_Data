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
	built = 1796911225,
	builtText = "2026-12-10 09:00 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Savexx|shekzeer"] = { 0, 3, -19, 707 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Frannkytv|shekzeer"] = { 7, 25, -26, 887 },
			["Jakamaestro|shekzeer"] = { 17, 7, -32, 789 },
			["ßonnießlue|shekzeer"] = { 17, 7, 12, 798 },
			["Savexx|shekzeer"] = { 10, 12, 12, 707 },
			["Betix|shekzeer"] = { 3, 11, 3, 902 },
			["Hitofzaza|shekzeer"] = { 8, 5, 37, 956 },
			["Ayvara|shekzeer"] = { 5, 6, -18, 944 },
			["Bakomba|shekzeer"] = { 10, 1, 56, 1039 },
			["Flárin|shekzeer"] = { 10, 1, 51, 1038 },
			["Mythrugun|shekzeer"] = { 5, 6, -18, 944 },
			["Srtx|shekzeer"] = { 7, 3, 27, 1156 },
			["Lilrooster|shekzeer"] = { 2, 7, -39, 844 },
			["Zok|shekzeer"] = { 7, 1, 15, 1156 },
			["Gitrdone|shekzeer"] = { 3, 4, 3, 954 },
			["Lilfeather|shekzeer"] = { 6, 1, 78, 1023 },
			["Marlkx|shekzeer"] = { 3, 4, 16, 1096 },
			["Rainbowrïder|shekzeer"] = { 3, 4, 9, 954 },
			["Srtdrippa|everlook"] = { 3, 4, 17, 1096 },
			["Rodnichek|shekzeer"] = { 3, 3, 7, 1113 },
			["Cõmbustz|shekzeer"] = { 2, 3, -9, 1032 },
			["Ivonsa|garalon"] = { 0, 5, -34, 1217 },
			["Rainbowrider|shekzeer"] = { 2, 3, -10, 1032 },
			["Rofmagex|mirage-raceway"] = { 1, 3, -22, 1067 },
			["Sugarbear|shekzeer"] = { 2, 2, 28, 1067 },
			["Goagil|shekzeer"] = { 2, 1, 41, 1285 },
			["Madaurmada|shekzeer"] = { 2, 1, -3, 1247 },
			["Tastemydmg|shekzeer"] = { 0, 3, -30, 1162 },
			["Tyralíon|shekzeer"] = { 0, 3, -30, 1160 },
			["Anadosova|shekzeer"] = { 0, 2, -4, 1281 },
			["Angrycubanx|shekzeer"] = { 0, 2, -17, 1181 },
			["Froheostern|shekzeer"] = { 2, 0, 10, 1187 },
			["Ineo|shekzeer"] = { 0, 2, -5, 887 },
			["Marlk|shekzeer"] = { 0, 2, -21, 1297 },
			["Batix|shekzeer"] = { 0, 1, -6, 1028 },
			["Bradorn|shekzeer"] = { 0, 1, 0, 1421 },
			["Cavitaas|ook-ook"] = { 1, 0, 4, 1014 },
			["Cavitas|everlook"] = { 1, 0, 12, 1036 },
			["Commitment|shekzeer"] = { 0, 1, -5, 960 },
			["Kream|shekzeer"] = { 1, 0, 3, 1427 },
			["Psyçhosoçial|shekzeer"] = { 0, 1, -6, 967 },
			["Sixtyzen|everlook"] = { 1, 0, 5, 1014 },
			["Xuen|everlook"] = { 1, 0, 12, 1036 },
		},
	},
}

