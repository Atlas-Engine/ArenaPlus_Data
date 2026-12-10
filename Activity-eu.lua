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
	built = 1796922023,
	builtText = "2026-12-10 12:00 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Bradorn|shekzeer"] = { 1, 0, 16, 83 },
			["Cavernicola|garalon"] = { 1, 0, 11, 86 },
			["Sangore|auberdine"] = { 0, 1, -6, 97 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Bradorn|shekzeer"] = { 1, 0, 16, 83 },
			["Cavernicola|garalon"] = { 1, 0, 11, 86 },
			["Sangore|auberdine"] = { 0, 1, -6, 97 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Bradorn|shekzeer"] = { 1, 0, 16, 83 },
			["Cavernicola|garalon"] = { 1, 0, 11, 86 },
			["Sangore|auberdine"] = { 0, 1, -6, 97 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Frannkytv|shekzeer"] = { 7, 25, -26, 1067 },
			["Jakamaestro|shekzeer"] = { 17, 7, -32, 969 },
			["ßonnießlue|shekzeer"] = { 17, 7, 12, 978 },
			["Savexx|shekzeer"] = { 10, 12, 12, 887 },
			["Betix|shekzeer"] = { 3, 11, 3, 1082 },
			["Hitofzaza|shekzeer"] = { 8, 5, 37, 1136 },
			["Ayvara|shekzeer"] = { 5, 6, -18, 1124 },
			["Bakomba|shekzeer"] = { 10, 1, 56, 1219 },
			["Flárin|shekzeer"] = { 10, 1, 51, 1218 },
			["Mythrugun|shekzeer"] = { 5, 6, -18, 1124 },
			["Srtx|shekzeer"] = { 7, 3, 27, 1336 },
			["Lilrooster|shekzeer"] = { 2, 7, -39, 1024 },
			["Zok|shekzeer"] = { 7, 1, 15, 1336 },
			["Gitrdone|shekzeer"] = { 3, 4, 3, 1134 },
			["Lilfeather|shekzeer"] = { 6, 1, 78, 1202 },
			["Marlkx|shekzeer"] = { 3, 4, 16, 1276 },
			["Rainbowrïder|shekzeer"] = { 3, 4, 9, 1134 },
			["Srtdrippa|everlook"] = { 3, 4, 17, 1276 },
			["Rodnichek|shekzeer"] = { 3, 3, 7, 1293 },
			["Cõmbustz|shekzeer"] = { 2, 3, -9, 1212 },
			["Ivonsa|garalon"] = { 0, 5, -34, 1397 },
			["Rainbowrider|shekzeer"] = { 2, 3, -10, 1212 },
			["Rofmagex|mirage-raceway"] = { 1, 3, -22, 1247 },
			["Sugarbear|shekzeer"] = { 2, 2, 28, 1247 },
			["Madaurmada|shekzeer"] = { 2, 1, -3, 1427 },
			["Tastemydmg|shekzeer"] = { 0, 3, -30, 1342 },
			["Tyralíon|shekzeer"] = { 0, 3, -30, 1340 },
			["Angrycubanx|shekzeer"] = { 0, 2, -17, 1361 },
			["Froheostern|shekzeer"] = { 2, 0, 10, 1367 },
			["Ineo|shekzeer"] = { 0, 2, -5, 1067 },
			["Batix|shekzeer"] = { 0, 1, -6, 1208 },
			["Bradorn|shekzeer"] = { 1, 0, 16, 83 },
			["Cavernicola|garalon"] = { 1, 0, 11, 86 },
			["Cavitaas|ook-ook"] = { 1, 0, 4, 1194 },
			["Cavitas|everlook"] = { 1, 0, 12, 1216 },
			["Commitment|shekzeer"] = { 0, 1, -5, 1140 },
			["Psyçhosoçial|shekzeer"] = { 0, 1, -6, 1147 },
			["Sangore|auberdine"] = { 0, 1, -6, 97 },
			["Sixtyzen|everlook"] = { 1, 0, 5, 1194 },
			["Xuen|everlook"] = { 1, 0, 12, 1216 },
		},
	},
}

