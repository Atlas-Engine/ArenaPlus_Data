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
	built = 1797472823,
	builtText = "2026-12-16 09:00 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Twarlx|shekzeer"] = { 7, 4, 13, 56 },
			["Aereus|shekzeer"] = { 5, 1, 12, 56 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Taillung|shekzeer"] = { 7, 7, -34, 71 },
			["Twarlx|shekzeer"] = { 7, 4, 13, 56 },
			["ßonnießlue|shekzeer"] = { 5, 5, -18, 71 },
			["Aereus|shekzeer"] = { 7, 1, 28, 56 },
			["Angrycubanx|shekzeer"] = { 1, 4, -36, 94 },
			["Bláckwarrior|shekzeer"] = { 1, 4, -34, 93 },
			["Outerspacé|shekzeer"] = { 2, 2, 40, 126 },
			["Smashbangz|shekzeer"] = { 2, 2, 43, 125 },
			["Ilir|everlook"] = { 1, 2, -11, 166 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Ilir|everlook"] = { 7, 8, -8, 166 },
			["Synci|shekzeer"] = { 7, 8, -9, 322 },
			["ßonnießlue|shekzeer"] = { 7, 7, -21, 71 },
			["Taillung|shekzeer"] = { 7, 7, -34, 71 },
			["Frannkytv|shekzeer"] = { 5, 8, 29, 304 },
			["Mythrugu|shekzeer"] = { 5, 8, 18, 336 },
			["Aereus|shekzeer"] = { 8, 3, 5, 56 },
			["Twarlx|shekzeer"] = { 7, 4, 13, 56 },
			["Missisclone|shekzeer"] = { 3, 3, -3, 346 },
			["Angrycubanx|shekzeer"] = { 1, 4, -36, 94 },
			["Bláckwarrior|shekzeer"] = { 1, 4, -34, 93 },
			["Brazqr|shekzeer"] = { 3, 2, 26, 322 },
			["Rofmagex|mirage-raceway"] = { 3, 2, 16, 325 },
			["Outerspacé|shekzeer"] = { 2, 2, 40, 126 },
			["Smashbangz|shekzeer"] = { 2, 2, 43, 125 },
			["Biggestegoeu|shekzeer"] = { 2, 0, 14, 330 },
			["Skyráw|shekzeer"] = { 0, 2, -23, 277 },
			["Cavitas|everlook"] = { 1, 0, 7, 315 },
			["Chunglee|everlook"] = { 0, 1, -2, 311 },
			["Gitrdone|shekzeer"] = { 0, 1, -2, 266 },
			["Hasunimi|hoptallus"] = { 0, 1, -4, 201 },
			["Lohja|hoptallus"] = { 0, 1, 0, 201 },
			["Lunkkaa|hoptallus"] = { 0, 1, -2, 196 },
			["Monkaye|mirage-raceway"] = { 0, 1, -5, 337 },
			["Rainbowrïder|shekzeer"] = { 0, 1, -1, 255 },
			["Satåna|shekzeer"] = { 1, 0, 6, 279 },
			["Semloh|mirage-raceway"] = { 0, 1, -2, 311 },
			["Sokorean|mirage-raceway"] = { 0, 1, -7, 348 },
			["Sossos|hoptallus"] = { 0, 1, -4, 195 },
			["Vêrcêttîx|shekzeer"] = { 1, 0, 6, 279 },
			["Xuen|everlook"] = { 1, 0, 7, 315 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Skyráw|shekzeer"] = { 9, 7, 12, 277 },
			["Ilir|everlook"] = { 7, 8, -8, 166 },
			["Synci|shekzeer"] = { 7, 8, -9, 322 },
			["Aereus|shekzeer"] = { 11, 3, 20, 56 },
			["ßonnießlue|shekzeer"] = { 7, 7, -21, 71 },
			["Taillung|shekzeer"] = { 7, 7, -34, 71 },
			["Crazyskill|shekzeer"] = { 9, 4, 29, 485 },
			["Frannkytv|shekzeer"] = { 5, 8, 29, 304 },
			["Missisclone|shekzeer"] = { 8, 5, 5, 346 },
			["Mythrugu|shekzeer"] = { 5, 8, 18, 336 },
			["Сэнжер|flamegor"] = { 0, 12, -59, 443 },
			["Twarlx|shekzeer"] = { 7, 4, 13, 56 },
			["Imbakbka|shekzeer"] = { 5, 3, 115, 502 },
			["Lilrooster|shekzeer"] = { 5, 3, -9, 502 },
			["Biggestegoeu|shekzeer"] = { 7, 0, 29, 330 },
			["Angrycubanx|shekzeer"] = { 1, 4, -36, 94 },
			["Bláckwarrior|shekzeer"] = { 1, 4, -34, 93 },
			["Brazqr|shekzeer"] = { 3, 2, 26, 322 },
			["Rofmagex|mirage-raceway"] = { 3, 2, 16, 325 },
			["Outerspacé|shekzeer"] = { 2, 2, 40, 126 },
			["Smashbangz|shekzeer"] = { 2, 2, 43, 125 },
			["Набрудершафт|flamegor"] = { 3, 1, 62, 526 },
			["Tipsons|shekzeer"] = { 1, 1, 20, 444 },
			["Cavitas|everlook"] = { 1, 0, 7, 315 },
			["Chunglee|everlook"] = { 0, 1, -2, 311 },
			["Gitrdone|shekzeer"] = { 0, 1, -2, 266 },
			["Hasunimi|hoptallus"] = { 0, 1, -4, 201 },
			["Lohja|hoptallus"] = { 0, 1, 0, 201 },
			["Lunkkaa|hoptallus"] = { 0, 1, -2, 196 },
			["Monkaye|mirage-raceway"] = { 0, 1, -5, 337 },
			["Pløgzy|shekzeer"] = { 0, 1, -3, 526 },
			["Rainbowrïder|shekzeer"] = { 0, 1, -1, 255 },
			["Rp|shekzeer"] = { 0, 1, -9, 557 },
			["Satåna|shekzeer"] = { 1, 0, 6, 279 },
			["Semloh|mirage-raceway"] = { 0, 1, -2, 311 },
			["Sokorean|mirage-raceway"] = { 0, 1, -7, 348 },
			["Sossos|hoptallus"] = { 0, 1, -4, 195 },
			["Vêrcêttîx|shekzeer"] = { 1, 0, 6, 279 },
			["Xuen|everlook"] = { 1, 0, 7, 315 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Skyráw|shekzeer"] = { 9, 7, 12, 277 },
			["Ilir|everlook"] = { 7, 8, -8, 166 },
			["Synci|shekzeer"] = { 7, 8, -9, 322 },
			["Aereus|shekzeer"] = { 11, 3, 20, 56 },
			["ßonnießlue|shekzeer"] = { 7, 7, -21, 71 },
			["Taillung|shekzeer"] = { 7, 7, -34, 71 },
			["Crazyskill|shekzeer"] = { 9, 4, 29, 485 },
			["Frannkytv|shekzeer"] = { 5, 8, 29, 304 },
			["Missisclone|shekzeer"] = { 8, 5, 5, 346 },
			["Mythrugu|shekzeer"] = { 5, 8, 18, 336 },
			["Сэнжер|flamegor"] = { 0, 12, -59, 443 },
			["Twarlx|shekzeer"] = { 7, 4, 13, 56 },
			["Imbakbka|shekzeer"] = { 5, 3, 115, 502 },
			["Lilrooster|shekzeer"] = { 5, 3, -9, 502 },
			["Biggestegoeu|shekzeer"] = { 7, 0, 29, 330 },
			["Madaurmada|shekzeer"] = { 5, 1, -1, 1426 },
			["Angrycubanx|shekzeer"] = { 1, 4, -36, 94 },
			["Bláckwarrior|shekzeer"] = { 1, 4, -34, 93 },
			["Brazqr|shekzeer"] = { 3, 2, 26, 322 },
			["Rofmagex|mirage-raceway"] = { 3, 2, 16, 325 },
			["Outerspacé|shekzeer"] = { 2, 2, 40, 126 },
			["Smashbangz|shekzeer"] = { 2, 2, 43, 125 },
			["Набрудершафт|flamegor"] = { 3, 1, 62, 526 },
			["Tipsons|shekzeer"] = { 1, 1, 20, 444 },
			["Cavitas|everlook"] = { 1, 0, 7, 315 },
			["Chunglee|everlook"] = { 0, 1, -2, 311 },
			["Gitrdone|shekzeer"] = { 0, 1, -2, 266 },
			["Hasunimi|hoptallus"] = { 0, 1, -4, 201 },
			["Lohja|hoptallus"] = { 0, 1, 0, 201 },
			["Lunkkaa|hoptallus"] = { 0, 1, -2, 196 },
			["Monkaye|mirage-raceway"] = { 0, 1, -5, 337 },
			["Pløgzy|shekzeer"] = { 0, 1, -3, 526 },
			["Rainbowrïder|shekzeer"] = { 0, 1, -1, 255 },
			["Rp|shekzeer"] = { 0, 1, -9, 557 },
			["Satåna|shekzeer"] = { 1, 0, 6, 279 },
			["Semloh|mirage-raceway"] = { 0, 1, -2, 311 },
			["Sokorean|mirage-raceway"] = { 0, 1, -7, 348 },
			["Sossos|hoptallus"] = { 0, 1, -4, 195 },
			["Vêrcêttîx|shekzeer"] = { 1, 0, 6, 279 },
			["Xuen|everlook"] = { 1, 0, 7, 315 },
		},
	},
}

