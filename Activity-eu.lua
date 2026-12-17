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
	built = 1797476436,
	builtText = "2026-12-16 10:00 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Twarlx|shekzeer"] = { 7, 4, 13, 116 },
			["ßonnießlue|shekzeer"] = { 5, 2, 22, 131 },
			["Taillung|shekzeer"] = { 5, 2, 15, 131 },
			["Aereus|shekzeer"] = { 5, 1, 12, 117 },
			["Angrycubanx|shekzeer"] = { 1, 4, -36, 154 },
			["Bláckwarrior|shekzeer"] = { 1, 4, -34, 154 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["ßonnießlue|shekzeer"] = { 7, 7, -21, 131 },
			["Taillung|shekzeer"] = { 7, 7, -34, 131 },
			["Aereus|shekzeer"] = { 8, 3, 5, 117 },
			["Twarlx|shekzeer"] = { 7, 4, 13, 116 },
			["Angrycubanx|shekzeer"] = { 1, 4, -36, 154 },
			["Bláckwarrior|shekzeer"] = { 1, 4, -34, 154 },
			["Outerspacé|shekzeer"] = { 2, 2, 40, 187 },
			["Smashbangz|shekzeer"] = { 2, 2, 43, 186 },
			["Ilir|everlook"] = { 1, 2, -11, 227 },
			["Gitrdone|shekzeer"] = { 0, 1, -2, 326 },
			["Hasunimi|hoptallus"] = { 0, 1, -4, 261 },
			["Lohja|hoptallus"] = { 0, 1, 0, 262 },
			["Lunkkaa|hoptallus"] = { 0, 1, -2, 256 },
			["Rainbowrïder|shekzeer"] = { 0, 1, -1, 315 },
			["Satåna|shekzeer"] = { 1, 0, 6, 339 },
			["Skyráw|shekzeer"] = { 0, 1, -11, 337 },
			["Sossos|hoptallus"] = { 0, 1, -4, 255 },
			["Vêrcêttîx|shekzeer"] = { 1, 0, 6, 339 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Skyráw|shekzeer"] = { 9, 7, 12, 337 },
			["Ilir|everlook"] = { 7, 8, -8, 227 },
			["Synci|shekzeer"] = { 7, 8, -9, 382 },
			["Aereus|shekzeer"] = { 11, 3, 20, 117 },
			["ßonnießlue|shekzeer"] = { 7, 7, -21, 131 },
			["Taillung|shekzeer"] = { 7, 7, -34, 131 },
			["Crazyskill|shekzeer"] = { 9, 4, 29, 546 },
			["Frannkytv|shekzeer"] = { 5, 8, 29, 364 },
			["Missisclone|shekzeer"] = { 8, 5, 5, 407 },
			["Mythrugu|shekzeer"] = { 5, 8, 18, 396 },
			["Сэнжер|flamegor"] = { 0, 12, -59, 503 },
			["Twarlx|shekzeer"] = { 7, 4, 13, 116 },
			["Imbakbka|shekzeer"] = { 5, 3, 115, 563 },
			["Lilrooster|shekzeer"] = { 5, 3, -9, 562 },
			["Biggestegoeu|shekzeer"] = { 7, 0, 29, 391 },
			["Angrycubanx|shekzeer"] = { 1, 4, -36, 154 },
			["Bláckwarrior|shekzeer"] = { 1, 4, -34, 154 },
			["Brazqr|shekzeer"] = { 3, 2, 26, 382 },
			["Rofmagex|mirage-raceway"] = { 3, 2, 16, 385 },
			["Outerspacé|shekzeer"] = { 2, 2, 40, 187 },
			["Smashbangz|shekzeer"] = { 2, 2, 43, 186 },
			["Набрудершафт|flamegor"] = { 3, 1, 62, 587 },
			["Tipsons|shekzeer"] = { 1, 1, 20, 505 },
			["Cavitas|everlook"] = { 1, 0, 7, 376 },
			["Chunglee|everlook"] = { 0, 1, -2, 371 },
			["Gitrdone|shekzeer"] = { 0, 1, -2, 326 },
			["Hasunimi|hoptallus"] = { 0, 1, -4, 261 },
			["Lohja|hoptallus"] = { 0, 1, 0, 262 },
			["Lunkkaa|hoptallus"] = { 0, 1, -2, 256 },
			["Monkaye|mirage-raceway"] = { 0, 1, -5, 398 },
			["Pløgzy|shekzeer"] = { 0, 1, -3, 587 },
			["Rainbowrïder|shekzeer"] = { 0, 1, -1, 315 },
			["Rp|shekzeer"] = { 0, 1, -9, 617 },
			["Satåna|shekzeer"] = { 1, 0, 6, 339 },
			["Semloh|mirage-raceway"] = { 0, 1, -2, 371 },
			["Sokorean|mirage-raceway"] = { 0, 1, -7, 408 },
			["Sossos|hoptallus"] = { 0, 1, -4, 255 },
			["Vêrcêttîx|shekzeer"] = { 1, 0, 6, 339 },
			["Xuen|everlook"] = { 1, 0, 7, 376 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Skyráw|shekzeer"] = { 9, 7, 12, 337 },
			["Ilir|everlook"] = { 7, 8, -8, 227 },
			["Synci|shekzeer"] = { 7, 8, -9, 382 },
			["Aereus|shekzeer"] = { 11, 3, 20, 117 },
			["ßonnießlue|shekzeer"] = { 7, 7, -21, 131 },
			["Taillung|shekzeer"] = { 7, 7, -34, 131 },
			["Crazyskill|shekzeer"] = { 9, 4, 29, 546 },
			["Frannkytv|shekzeer"] = { 5, 8, 29, 364 },
			["Missisclone|shekzeer"] = { 8, 5, 5, 407 },
			["Mythrugu|shekzeer"] = { 5, 8, 18, 396 },
			["Сэнжер|flamegor"] = { 0, 12, -59, 503 },
			["Twarlx|shekzeer"] = { 7, 4, 13, 116 },
			["Imbakbka|shekzeer"] = { 5, 3, 115, 563 },
			["Lilrooster|shekzeer"] = { 5, 3, -9, 562 },
			["Biggestegoeu|shekzeer"] = { 7, 0, 29, 391 },
			["Angrycubanx|shekzeer"] = { 1, 4, -36, 154 },
			["Bláckwarrior|shekzeer"] = { 1, 4, -34, 154 },
			["Brazqr|shekzeer"] = { 3, 2, 26, 382 },
			["Rofmagex|mirage-raceway"] = { 3, 2, 16, 385 },
			["Outerspacé|shekzeer"] = { 2, 2, 40, 187 },
			["Smashbangz|shekzeer"] = { 2, 2, 43, 186 },
			["Набрудершафт|flamegor"] = { 3, 1, 62, 587 },
			["Tipsons|shekzeer"] = { 1, 1, 20, 505 },
			["Cavitas|everlook"] = { 1, 0, 7, 376 },
			["Chunglee|everlook"] = { 0, 1, -2, 371 },
			["Gitrdone|shekzeer"] = { 0, 1, -2, 326 },
			["Hasunimi|hoptallus"] = { 0, 1, -4, 261 },
			["Lohja|hoptallus"] = { 0, 1, 0, 262 },
			["Lunkkaa|hoptallus"] = { 0, 1, -2, 256 },
			["Monkaye|mirage-raceway"] = { 0, 1, -5, 398 },
			["Pløgzy|shekzeer"] = { 0, 1, -3, 587 },
			["Rainbowrïder|shekzeer"] = { 0, 1, -1, 315 },
			["Rp|shekzeer"] = { 0, 1, -9, 617 },
			["Satåna|shekzeer"] = { 1, 0, 6, 339 },
			["Semloh|mirage-raceway"] = { 0, 1, -2, 371 },
			["Sokorean|mirage-raceway"] = { 0, 1, -7, 408 },
			["Sossos|hoptallus"] = { 0, 1, -4, 255 },
			["Vêrcêttîx|shekzeer"] = { 1, 0, 6, 339 },
			["Xuen|everlook"] = { 1, 0, 7, 376 },
		},
	},
}

