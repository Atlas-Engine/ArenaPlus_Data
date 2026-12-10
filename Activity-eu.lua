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
	built = 1796914822,
	builtText = "2026-12-10 10:00 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
	},
	[12] = {  -- the last 12 hour(s)
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Frannkytv|shekzeer"] = { 7, 25, -26, 947 },
			["Jakamaestro|shekzeer"] = { 17, 7, -32, 849 },
			["ßonnießlue|shekzeer"] = { 17, 7, 12, 858 },
			["Savexx|shekzeer"] = { 10, 12, 12, 767 },
			["Betix|shekzeer"] = { 3, 11, 3, 962 },
			["Hitofzaza|shekzeer"] = { 8, 5, 37, 1016 },
			["Ayvara|shekzeer"] = { 5, 6, -18, 1004 },
			["Bakomba|shekzeer"] = { 10, 1, 56, 1099 },
			["Flárin|shekzeer"] = { 10, 1, 51, 1098 },
			["Mythrugun|shekzeer"] = { 5, 6, -18, 1004 },
			["Srtx|shekzeer"] = { 7, 3, 27, 1216 },
			["Lilrooster|shekzeer"] = { 2, 7, -39, 904 },
			["Zok|shekzeer"] = { 7, 1, 15, 1216 },
			["Gitrdone|shekzeer"] = { 3, 4, 3, 1014 },
			["Lilfeather|shekzeer"] = { 6, 1, 78, 1082 },
			["Marlkx|shekzeer"] = { 3, 4, 16, 1156 },
			["Rainbowrïder|shekzeer"] = { 3, 4, 9, 1014 },
			["Srtdrippa|everlook"] = { 3, 4, 17, 1156 },
			["Rodnichek|shekzeer"] = { 3, 3, 7, 1173 },
			["Cõmbustz|shekzeer"] = { 2, 3, -9, 1092 },
			["Ivonsa|garalon"] = { 0, 5, -34, 1277 },
			["Rainbowrider|shekzeer"] = { 2, 3, -10, 1092 },
			["Rofmagex|mirage-raceway"] = { 1, 3, -22, 1127 },
			["Sugarbear|shekzeer"] = { 2, 2, 28, 1127 },
			["Goagil|shekzeer"] = { 2, 1, 41, 1345 },
			["Madaurmada|shekzeer"] = { 2, 1, -3, 1307 },
			["Tastemydmg|shekzeer"] = { 0, 3, -30, 1222 },
			["Tyralíon|shekzeer"] = { 0, 3, -30, 1220 },
			["Anadosova|shekzeer"] = { 0, 2, -4, 1341 },
			["Angrycubanx|shekzeer"] = { 0, 2, -17, 1241 },
			["Froheostern|shekzeer"] = { 2, 0, 10, 1247 },
			["Ineo|shekzeer"] = { 0, 2, -5, 947 },
			["Marlk|shekzeer"] = { 0, 2, -21, 1357 },
			["Batix|shekzeer"] = { 0, 1, -6, 1088 },
			["Cavitaas|ook-ook"] = { 1, 0, 4, 1074 },
			["Cavitas|everlook"] = { 1, 0, 12, 1096 },
			["Commitment|shekzeer"] = { 0, 1, -5, 1020 },
			["Psyçhosoçial|shekzeer"] = { 0, 1, -6, 1027 },
			["Sixtyzen|everlook"] = { 1, 0, 5, 1074 },
			["Xuen|everlook"] = { 1, 0, 12, 1096 },
		},
	},
}

