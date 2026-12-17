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
	built = 1797534022,
	builtText = "2026-12-17 02:00 PM",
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
			["Ilir|everlook"] = { 7, 8, -8, 1186 },
			["Synci|shekzeer"] = { 7, 8, -9, 1342 },
			["Aereus|shekzeer"] = { 11, 3, 20, 1076 },
			["ßonnießlue|shekzeer"] = { 7, 7, -21, 1091 },
			["Taillung|shekzeer"] = { 7, 7, -34, 1091 },
			["Frannkytv|shekzeer"] = { 5, 8, 29, 1324 },
			["Mythrugu|shekzeer"] = { 5, 8, 18, 1356 },
			["Twarlx|shekzeer"] = { 7, 4, 13, 1076 },
			["Skyráw|shekzeer"] = { 7, 3, 27, 1297 },
			["Biggestegoeu|shekzeer"] = { 7, 0, 29, 1350 },
			["Missisclone|shekzeer"] = { 3, 3, -3, 1366 },
			["Angrycubanx|shekzeer"] = { 1, 4, -36, 1114 },
			["Bláckwarrior|shekzeer"] = { 1, 4, -34, 1113 },
			["Brazqr|shekzeer"] = { 3, 2, 26, 1342 },
			["Rofmagex|mirage-raceway"] = { 3, 2, 16, 1345 },
			["Outerspacé|shekzeer"] = { 2, 2, 40, 1146 },
			["Smashbangz|shekzeer"] = { 2, 2, 43, 1145 },
			["Cavitas|everlook"] = { 1, 0, 7, 1335 },
			["Chunglee|everlook"] = { 0, 1, -2, 1331 },
			["Gitrdone|shekzeer"] = { 0, 1, -2, 1286 },
			["Hasunimi|hoptallus"] = { 0, 1, -4, 1221 },
			["Lohja|hoptallus"] = { 0, 1, 0, 1221 },
			["Lunkkaa|hoptallus"] = { 0, 1, -2, 1216 },
			["Monkaye|mirage-raceway"] = { 0, 1, -5, 1357 },
			["Rainbowrïder|shekzeer"] = { 0, 1, -1, 1275 },
			["Satåna|shekzeer"] = { 1, 0, 6, 1299 },
			["Semloh|mirage-raceway"] = { 0, 1, -2, 1331 },
			["Sokorean|mirage-raceway"] = { 0, 1, -7, 1368 },
			["Sossos|hoptallus"] = { 0, 1, -4, 1215 },
			["Vêrcêttîx|shekzeer"] = { 1, 0, 6, 1299 },
			["Xuen|everlook"] = { 1, 0, 7, 1335 },
		},
	},
}

