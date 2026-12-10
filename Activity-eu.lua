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
	built = 1796918427,
	builtText = "2026-12-10 11:00 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Bradorn|shekzeer"] = { 1, 0, 16, 23 },
			["Cavernicola|garalon"] = { 1, 0, 11, 26 },
			["Sangore|auberdine"] = { 0, 1, -6, 37 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Bradorn|shekzeer"] = { 1, 0, 16, 23 },
			["Cavernicola|garalon"] = { 1, 0, 11, 26 },
			["Sangore|auberdine"] = { 0, 1, -6, 37 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Bradorn|shekzeer"] = { 1, 0, 16, 23 },
			["Cavernicola|garalon"] = { 1, 0, 11, 26 },
			["Sangore|auberdine"] = { 0, 1, -6, 37 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Bradorn|shekzeer"] = { 1, 0, 16, 23 },
			["Cavernicola|garalon"] = { 1, 0, 11, 26 },
			["Sangore|auberdine"] = { 0, 1, -6, 37 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Frannkytv|shekzeer"] = { 7, 25, -26, 1007 },
			["Jakamaestro|shekzeer"] = { 17, 7, -32, 909 },
			["ßonnießlue|shekzeer"] = { 17, 7, 12, 918 },
			["Savexx|shekzeer"] = { 10, 12, 12, 827 },
			["Betix|shekzeer"] = { 3, 11, 3, 1022 },
			["Hitofzaza|shekzeer"] = { 8, 5, 37, 1076 },
			["Ayvara|shekzeer"] = { 5, 6, -18, 1064 },
			["Bakomba|shekzeer"] = { 10, 1, 56, 1159 },
			["Flárin|shekzeer"] = { 10, 1, 51, 1158 },
			["Mythrugun|shekzeer"] = { 5, 6, -18, 1064 },
			["Srtx|shekzeer"] = { 7, 3, 27, 1276 },
			["Lilrooster|shekzeer"] = { 2, 7, -39, 965 },
			["Zok|shekzeer"] = { 7, 1, 15, 1276 },
			["Gitrdone|shekzeer"] = { 3, 4, 3, 1074 },
			["Lilfeather|shekzeer"] = { 6, 1, 78, 1143 },
			["Marlkx|shekzeer"] = { 3, 4, 16, 1216 },
			["Rainbowrïder|shekzeer"] = { 3, 4, 9, 1074 },
			["Srtdrippa|everlook"] = { 3, 4, 17, 1216 },
			["Rodnichek|shekzeer"] = { 3, 3, 7, 1233 },
			["Cõmbustz|shekzeer"] = { 2, 3, -9, 1152 },
			["Ivonsa|garalon"] = { 0, 5, -34, 1337 },
			["Rainbowrider|shekzeer"] = { 2, 3, -10, 1152 },
			["Rofmagex|mirage-raceway"] = { 1, 3, -22, 1187 },
			["Sugarbear|shekzeer"] = { 2, 2, 28, 1187 },
			["Goagil|shekzeer"] = { 2, 1, 41, 1405 },
			["Madaurmada|shekzeer"] = { 2, 1, -3, 1367 },
			["Tastemydmg|shekzeer"] = { 0, 3, -30, 1282 },
			["Tyralíon|shekzeer"] = { 0, 3, -30, 1280 },
			["Anadosova|shekzeer"] = { 0, 2, -4, 1401 },
			["Angrycubanx|shekzeer"] = { 0, 2, -17, 1301 },
			["Froheostern|shekzeer"] = { 2, 0, 10, 1307 },
			["Ineo|shekzeer"] = { 0, 2, -5, 1007 },
			["Marlk|shekzeer"] = { 0, 2, -21, 1417 },
			["Batix|shekzeer"] = { 0, 1, -6, 1148 },
			["Bradorn|shekzeer"] = { 1, 0, 16, 23 },
			["Cavernicola|garalon"] = { 1, 0, 11, 26 },
			["Cavitaas|ook-ook"] = { 1, 0, 4, 1134 },
			["Cavitas|everlook"] = { 1, 0, 12, 1156 },
			["Commitment|shekzeer"] = { 0, 1, -5, 1080 },
			["Psyçhosoçial|shekzeer"] = { 0, 1, -6, 1088 },
			["Sangore|auberdine"] = { 0, 1, -6, 37 },
			["Sixtyzen|everlook"] = { 1, 0, 5, 1134 },
			["Xuen|everlook"] = { 1, 0, 12, 1156 },
		},
	},
}

