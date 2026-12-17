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
	built = 1797523222,
	builtText = "2026-12-17 11:00 AM",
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
			["Skyráw|shekzeer"] = { 9, 7, 12, 1117 },
			["Ilir|everlook"] = { 7, 8, -8, 1006 },
			["Synci|shekzeer"] = { 7, 8, -9, 1162 },
			["Aereus|shekzeer"] = { 11, 3, 20, 896 },
			["ßonnießlue|shekzeer"] = { 7, 7, -21, 911 },
			["Taillung|shekzeer"] = { 7, 7, -34, 911 },
			["Crazyskill|shekzeer"] = { 9, 4, 29, 1325 },
			["Frannkytv|shekzeer"] = { 5, 8, 29, 1144 },
			["Missisclone|shekzeer"] = { 8, 5, 5, 1186 },
			["Mythrugu|shekzeer"] = { 5, 8, 18, 1176 },
			["Сэнжер|flamegor"] = { 0, 12, -59, 1283 },
			["Twarlx|shekzeer"] = { 7, 4, 13, 896 },
			["Imbakbka|shekzeer"] = { 5, 3, 115, 1342 },
			["Lilrooster|shekzeer"] = { 5, 3, -9, 1342 },
			["Biggestegoeu|shekzeer"] = { 7, 0, 29, 1170 },
			["Angrycubanx|shekzeer"] = { 1, 4, -36, 934 },
			["Bláckwarrior|shekzeer"] = { 1, 4, -34, 933 },
			["Brazqr|shekzeer"] = { 3, 2, 26, 1162 },
			["Rofmagex|mirage-raceway"] = { 3, 2, 16, 1165 },
			["Outerspacé|shekzeer"] = { 2, 2, 40, 966 },
			["Smashbangz|shekzeer"] = { 2, 2, 43, 965 },
			["Набрудершафт|flamegor"] = { 3, 1, 62, 1366 },
			["Tipsons|shekzeer"] = { 1, 1, 20, 1284 },
			["Cavitas|everlook"] = { 1, 0, 7, 1155 },
			["Chunglee|everlook"] = { 0, 1, -2, 1151 },
			["Gitrdone|shekzeer"] = { 0, 1, -2, 1106 },
			["Hasunimi|hoptallus"] = { 0, 1, -4, 1041 },
			["Lohja|hoptallus"] = { 0, 1, 0, 1041 },
			["Lunkkaa|hoptallus"] = { 0, 1, -2, 1036 },
			["Monkaye|mirage-raceway"] = { 0, 1, -5, 1177 },
			["Pløgzy|shekzeer"] = { 0, 1, -3, 1366 },
			["Rainbowrïder|shekzeer"] = { 0, 1, -1, 1095 },
			["Rp|shekzeer"] = { 0, 1, -9, 1397 },
			["Satåna|shekzeer"] = { 1, 0, 6, 1119 },
			["Semloh|mirage-raceway"] = { 0, 1, -2, 1151 },
			["Sokorean|mirage-raceway"] = { 0, 1, -7, 1188 },
			["Sossos|hoptallus"] = { 0, 1, -4, 1035 },
			["Vêrcêttîx|shekzeer"] = { 1, 0, 6, 1119 },
			["Xuen|everlook"] = { 1, 0, 7, 1155 },
		},
	},
}

