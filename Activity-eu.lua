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
	built = 1797537631,
	builtText = "2026-12-17 03:00 PM",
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
			["Ilir|everlook"] = { 7, 8, -8, 1247 },
			["Synci|shekzeer"] = { 7, 8, -9, 1402 },
			["ßonnießlue|shekzeer"] = { 7, 7, -21, 1151 },
			["Taillung|shekzeer"] = { 7, 7, -34, 1151 },
			["Frannkytv|shekzeer"] = { 5, 8, 29, 1384 },
			["Mythrugu|shekzeer"] = { 5, 8, 18, 1416 },
			["Aereus|shekzeer"] = { 8, 3, 5, 1137 },
			["Twarlx|shekzeer"] = { 7, 4, 13, 1136 },
			["Missisclone|shekzeer"] = { 3, 3, -3, 1427 },
			["Angrycubanx|shekzeer"] = { 1, 4, -36, 1174 },
			["Bláckwarrior|shekzeer"] = { 1, 4, -34, 1173 },
			["Brazqr|shekzeer"] = { 3, 2, 26, 1402 },
			["Rofmagex|mirage-raceway"] = { 3, 2, 16, 1405 },
			["Outerspacé|shekzeer"] = { 2, 2, 40, 1207 },
			["Smashbangz|shekzeer"] = { 2, 2, 43, 1205 },
			["Biggestegoeu|shekzeer"] = { 2, 0, 14, 1411 },
			["Skyráw|shekzeer"] = { 0, 2, -23, 1357 },
			["Cavitas|everlook"] = { 1, 0, 7, 1395 },
			["Chunglee|everlook"] = { 0, 1, -2, 1391 },
			["Gitrdone|shekzeer"] = { 0, 1, -2, 1346 },
			["Hasunimi|hoptallus"] = { 0, 1, -4, 1281 },
			["Lohja|hoptallus"] = { 0, 1, 0, 1282 },
			["Lunkkaa|hoptallus"] = { 0, 1, -2, 1276 },
			["Monkaye|mirage-raceway"] = { 0, 1, -5, 1418 },
			["Rainbowrïder|shekzeer"] = { 0, 1, -1, 1335 },
			["Satåna|shekzeer"] = { 1, 0, 6, 1359 },
			["Semloh|mirage-raceway"] = { 0, 1, -2, 1391 },
			["Sokorean|mirage-raceway"] = { 0, 1, -7, 1428 },
			["Sossos|hoptallus"] = { 0, 1, -4, 1275 },
			["Vêrcêttîx|shekzeer"] = { 1, 0, 6, 1359 },
			["Xuen|everlook"] = { 1, 0, 7, 1396 },
		},
	},
}

