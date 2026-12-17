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
	built = 1797530430,
	builtText = "2026-12-17 01:00 PM",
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
			["Ilir|everlook"] = { 7, 8, -8, 1126 },
			["Synci|shekzeer"] = { 7, 8, -9, 1282 },
			["Aereus|shekzeer"] = { 11, 3, 20, 1017 },
			["ßonnießlue|shekzeer"] = { 7, 7, -21, 1031 },
			["Taillung|shekzeer"] = { 7, 7, -34, 1031 },
			["Frannkytv|shekzeer"] = { 5, 8, 29, 1264 },
			["Missisclone|shekzeer"] = { 8, 5, 5, 1306 },
			["Mythrugu|shekzeer"] = { 5, 8, 18, 1296 },
			["Twarlx|shekzeer"] = { 7, 4, 13, 1016 },
			["Skyráw|shekzeer"] = { 7, 3, 27, 1237 },
			["Сэнжер|flamegor"] = { 0, 10, -49, 1403 },
			["Biggestegoeu|shekzeer"] = { 7, 0, 29, 1291 },
			["Angrycubanx|shekzeer"] = { 1, 4, -36, 1054 },
			["Bláckwarrior|shekzeer"] = { 1, 4, -34, 1053 },
			["Brazqr|shekzeer"] = { 3, 2, 26, 1282 },
			["Rofmagex|mirage-raceway"] = { 3, 2, 16, 1285 },
			["Outerspacé|shekzeer"] = { 2, 2, 40, 1087 },
			["Smashbangz|shekzeer"] = { 2, 2, 43, 1085 },
			["Tipsons|shekzeer"] = { 1, 1, 20, 1405 },
			["Cavitas|everlook"] = { 1, 0, 7, 1275 },
			["Chunglee|everlook"] = { 0, 1, -2, 1271 },
			["Gitrdone|shekzeer"] = { 0, 1, -2, 1226 },
			["Hasunimi|hoptallus"] = { 0, 1, -4, 1161 },
			["Lohja|hoptallus"] = { 0, 1, 0, 1161 },
			["Lunkkaa|hoptallus"] = { 0, 1, -2, 1156 },
			["Monkaye|mirage-raceway"] = { 0, 1, -5, 1297 },
			["Rainbowrïder|shekzeer"] = { 0, 1, -1, 1215 },
			["Satåna|shekzeer"] = { 1, 0, 6, 1239 },
			["Semloh|mirage-raceway"] = { 0, 1, -2, 1271 },
			["Sokorean|mirage-raceway"] = { 0, 1, -7, 1308 },
			["Sossos|hoptallus"] = { 0, 1, -4, 1155 },
			["Vêrcêttîx|shekzeer"] = { 1, 0, 6, 1239 },
			["Xuen|everlook"] = { 1, 0, 7, 1276 },
		},
	},
}

