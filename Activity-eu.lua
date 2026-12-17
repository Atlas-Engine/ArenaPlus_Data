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
	built = 1797469225,
	builtText = "2026-12-16 08:00 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["ßonnießlue|shekzeer"] = { 5, 2, 22, 11 },
			["Taillung|shekzeer"] = { 5, 2, 15, 11 },
			["Angrycubanx|shekzeer"] = { 1, 4, -36, 34 },
			["Bláckwarrior|shekzeer"] = { 1, 4, -34, 33 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["ßonnießlue|shekzeer"] = { 7, 7, -21, 11 },
			["Taillung|shekzeer"] = { 7, 7, -34, 11 },
			["Angrycubanx|shekzeer"] = { 1, 4, -36, 34 },
			["Bláckwarrior|shekzeer"] = { 1, 4, -34, 33 },
			["Outerspacé|shekzeer"] = { 2, 2, 40, 66 },
			["Smashbangz|shekzeer"] = { 2, 2, 43, 65 },
			["Ilir|everlook"] = { 1, 2, -11, 106 },
			["Aereus|shekzeer"] = { 2, 0, 16, 106 },
			["Hasunimi|hoptallus"] = { 0, 1, -4, 141 },
			["Lohja|hoptallus"] = { 0, 1, 0, 141 },
			["Lunkkaa|hoptallus"] = { 0, 1, -2, 136 },
			["Sossos|hoptallus"] = { 0, 1, -4, 135 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Ilir|everlook"] = { 7, 8, -8, 106 },
			["Synci|shekzeer"] = { 7, 8, -9, 262 },
			["ßonnießlue|shekzeer"] = { 7, 7, -21, 11 },
			["Taillung|shekzeer"] = { 7, 7, -34, 11 },
			["Frannkytv|shekzeer"] = { 5, 8, 29, 244 },
			["Mythrugu|shekzeer"] = { 5, 8, 18, 276 },
			["Skyráw|shekzeer"] = { 7, 3, 27, 217 },
			["Aereus|shekzeer"] = { 6, 2, 8, 106 },
			["Biggestegoeu|shekzeer"] = { 7, 0, 29, 271 },
			["Missisclone|shekzeer"] = { 3, 3, -3, 286 },
			["Angrycubanx|shekzeer"] = { 1, 4, -36, 34 },
			["Bláckwarrior|shekzeer"] = { 1, 4, -34, 33 },
			["Brazqr|shekzeer"] = { 3, 2, 26, 262 },
			["Rofmagex|mirage-raceway"] = { 3, 2, 16, 265 },
			["Outerspacé|shekzeer"] = { 2, 2, 40, 66 },
			["Smashbangz|shekzeer"] = { 2, 2, 43, 65 },
			["Cavitas|everlook"] = { 1, 0, 7, 255 },
			["Chunglee|everlook"] = { 0, 1, -2, 251 },
			["Gitrdone|shekzeer"] = { 0, 1, -2, 206 },
			["Hasunimi|hoptallus"] = { 0, 1, -4, 141 },
			["Lohja|hoptallus"] = { 0, 1, 0, 141 },
			["Lunkkaa|hoptallus"] = { 0, 1, -2, 136 },
			["Monkaye|mirage-raceway"] = { 0, 1, -5, 277 },
			["Rainbowrïder|shekzeer"] = { 0, 1, -1, 195 },
			["Satåna|shekzeer"] = { 1, 0, 6, 219 },
			["Semloh|mirage-raceway"] = { 0, 1, -2, 251 },
			["Sokorean|mirage-raceway"] = { 0, 1, -7, 288 },
			["Sossos|hoptallus"] = { 0, 1, -4, 135 },
			["Vêrcêttîx|shekzeer"] = { 1, 0, 6, 219 },
			["Xuen|everlook"] = { 1, 0, 7, 255 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Skyráw|shekzeer"] = { 9, 7, 12, 217 },
			["Ilir|everlook"] = { 7, 8, -8, 106 },
			["Synci|shekzeer"] = { 7, 8, -9, 262 },
			["ßonnießlue|shekzeer"] = { 7, 7, -21, 11 },
			["Taillung|shekzeer"] = { 7, 7, -34, 11 },
			["Crazyskill|shekzeer"] = { 9, 4, 29, 425 },
			["Frannkytv|shekzeer"] = { 5, 8, 29, 244 },
			["Missisclone|shekzeer"] = { 8, 5, 5, 286 },
			["Mythrugu|shekzeer"] = { 5, 8, 18, 276 },
			["Сэнжер|flamegor"] = { 0, 12, -59, 383 },
			["Aereus|shekzeer"] = { 6, 2, 8, 106 },
			["Imbakbka|shekzeer"] = { 5, 3, 115, 442 },
			["Lilrooster|shekzeer"] = { 5, 3, -9, 442 },
			["Biggestegoeu|shekzeer"] = { 7, 0, 29, 271 },
			["Angrycubanx|shekzeer"] = { 1, 4, -36, 34 },
			["Bláckwarrior|shekzeer"] = { 1, 4, -34, 33 },
			["Brazqr|shekzeer"] = { 3, 2, 26, 262 },
			["Rofmagex|mirage-raceway"] = { 3, 2, 16, 265 },
			["Outerspacé|shekzeer"] = { 2, 2, 40, 66 },
			["Smashbangz|shekzeer"] = { 2, 2, 43, 65 },
			["Набрудершафт|flamegor"] = { 3, 1, 62, 466 },
			["Tipsons|shekzeer"] = { 1, 1, 20, 384 },
			["Cavitas|everlook"] = { 1, 0, 7, 255 },
			["Chunglee|everlook"] = { 0, 1, -2, 251 },
			["Gitrdone|shekzeer"] = { 0, 1, -2, 206 },
			["Hasunimi|hoptallus"] = { 0, 1, -4, 141 },
			["Lohja|hoptallus"] = { 0, 1, 0, 141 },
			["Lunkkaa|hoptallus"] = { 0, 1, -2, 136 },
			["Monkaye|mirage-raceway"] = { 0, 1, -5, 277 },
			["Pløgzy|shekzeer"] = { 0, 1, -3, 466 },
			["Rainbowrïder|shekzeer"] = { 0, 1, -1, 195 },
			["Rp|shekzeer"] = { 0, 1, -9, 497 },
			["Satåna|shekzeer"] = { 1, 0, 6, 219 },
			["Semloh|mirage-raceway"] = { 0, 1, -2, 251 },
			["Sokorean|mirage-raceway"] = { 0, 1, -7, 288 },
			["Sossos|hoptallus"] = { 0, 1, -4, 135 },
			["Vêrcêttîx|shekzeer"] = { 1, 0, 6, 219 },
			["Xuen|everlook"] = { 1, 0, 7, 255 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Skyráw|shekzeer"] = { 9, 7, 12, 217 },
			["Ilir|everlook"] = { 7, 8, -8, 106 },
			["Synci|shekzeer"] = { 7, 8, -9, 262 },
			["ßonnießlue|shekzeer"] = { 7, 7, -21, 11 },
			["Taillung|shekzeer"] = { 7, 7, -34, 11 },
			["Crazyskill|shekzeer"] = { 9, 4, 29, 425 },
			["Frannkytv|shekzeer"] = { 5, 8, 29, 244 },
			["Missisclone|shekzeer"] = { 8, 5, 5, 286 },
			["Mythrugu|shekzeer"] = { 5, 8, 18, 276 },
			["Сэнжер|flamegor"] = { 0, 12, -59, 383 },
			["Talbyfirst|shekzeer"] = { 3, 7, -6, 1419 },
			["Twarlx|shekzeer"] = { 3, 7, -11, 1420 },
			["Aereus|shekzeer"] = { 6, 2, 8, 106 },
			["Imbakbka|shekzeer"] = { 5, 3, 115, 442 },
			["Lilrooster|shekzeer"] = { 5, 3, -9, 442 },
			["Angrycubanx|shekzeer"] = { 3, 4, -23, 34 },
			["Biggestegoeu|shekzeer"] = { 7, 0, 29, 271 },
			["Madaurmada|shekzeer"] = { 5, 1, -1, 1366 },
			["Bláckwarrior|shekzeer"] = { 1, 4, -34, 33 },
			["Brazqr|shekzeer"] = { 3, 2, 26, 262 },
			["Rofmagex|mirage-raceway"] = { 3, 2, 16, 265 },
			["Outerspacé|shekzeer"] = { 2, 2, 40, 66 },
			["Smashbangz|shekzeer"] = { 2, 2, 43, 65 },
			["Набрудершафт|flamegor"] = { 3, 1, 62, 466 },
			["Noneedrof|shekzeer"] = { 2, 0, 46, 1420 },
			["Tipsons|shekzeer"] = { 1, 1, 20, 384 },
			["Cavitas|everlook"] = { 1, 0, 7, 255 },
			["Chunglee|everlook"] = { 0, 1, -2, 251 },
			["Gitrdone|shekzeer"] = { 0, 1, -2, 206 },
			["Hasunimi|hoptallus"] = { 0, 1, -4, 141 },
			["Lohja|hoptallus"] = { 0, 1, 0, 141 },
			["Lunkkaa|hoptallus"] = { 0, 1, -2, 136 },
			["Monkaye|mirage-raceway"] = { 0, 1, -5, 277 },
			["Pløgzy|shekzeer"] = { 0, 1, -3, 466 },
			["Rainbowrïder|shekzeer"] = { 0, 1, -1, 195 },
			["Rp|shekzeer"] = { 0, 1, -9, 497 },
			["Satåna|shekzeer"] = { 1, 0, 6, 219 },
			["Semloh|mirage-raceway"] = { 0, 1, -2, 251 },
			["Sokorean|mirage-raceway"] = { 0, 1, -7, 288 },
			["Sossos|hoptallus"] = { 0, 1, -4, 135 },
			["Vêrcêttîx|shekzeer"] = { 1, 0, 6, 219 },
			["Xuen|everlook"] = { 1, 0, 7, 255 },
		},
	},
}

