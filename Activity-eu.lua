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
	built = 1797480024,
	builtText = "2026-12-16 11:00 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Twarlx|shekzeer"] = { 7, 4, 13, 176 },
			["Aereus|shekzeer"] = { 5, 1, 12, 176 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["ßonnießlue|shekzeer"] = { 7, 7, -21, 191 },
			["Taillung|shekzeer"] = { 7, 7, -34, 191 },
			["Twarlx|shekzeer"] = { 7, 4, 13, 176 },
			["Aereus|shekzeer"] = { 7, 1, 28, 176 },
			["Angrycubanx|shekzeer"] = { 1, 4, -36, 214 },
			["Bláckwarrior|shekzeer"] = { 1, 4, -34, 213 },
			["Outerspacé|shekzeer"] = { 2, 2, 40, 246 },
			["Smashbangz|shekzeer"] = { 2, 2, 43, 245 },
			["Ilir|everlook"] = { 1, 2, -11, 286 },
			["Hasunimi|hoptallus"] = { 0, 1, -4, 321 },
			["Lohja|hoptallus"] = { 0, 1, 0, 321 },
			["Lunkkaa|hoptallus"] = { 0, 1, -2, 316 },
			["Sossos|hoptallus"] = { 0, 1, -4, 315 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Skyráw|shekzeer"] = { 9, 7, 12, 397 },
			["Ilir|everlook"] = { 7, 8, -8, 286 },
			["Synci|shekzeer"] = { 7, 8, -9, 442 },
			["Aereus|shekzeer"] = { 11, 3, 20, 176 },
			["ßonnießlue|shekzeer"] = { 7, 7, -21, 191 },
			["Taillung|shekzeer"] = { 7, 7, -34, 191 },
			["Crazyskill|shekzeer"] = { 9, 4, 29, 605 },
			["Frannkytv|shekzeer"] = { 5, 8, 29, 424 },
			["Missisclone|shekzeer"] = { 8, 5, 5, 466 },
			["Mythrugu|shekzeer"] = { 5, 8, 18, 456 },
			["Сэнжер|flamegor"] = { 0, 12, -59, 563 },
			["Twarlx|shekzeer"] = { 7, 4, 13, 176 },
			["Imbakbka|shekzeer"] = { 5, 3, 115, 622 },
			["Lilrooster|shekzeer"] = { 5, 3, -9, 622 },
			["Biggestegoeu|shekzeer"] = { 7, 0, 29, 450 },
			["Angrycubanx|shekzeer"] = { 1, 4, -36, 214 },
			["Bláckwarrior|shekzeer"] = { 1, 4, -34, 213 },
			["Brazqr|shekzeer"] = { 3, 2, 26, 442 },
			["Rofmagex|mirage-raceway"] = { 3, 2, 16, 445 },
			["Outerspacé|shekzeer"] = { 2, 2, 40, 246 },
			["Smashbangz|shekzeer"] = { 2, 2, 43, 245 },
			["Набрудершафт|flamegor"] = { 3, 1, 62, 646 },
			["Tipsons|shekzeer"] = { 1, 1, 20, 564 },
			["Cavitas|everlook"] = { 1, 0, 7, 435 },
			["Chunglee|everlook"] = { 0, 1, -2, 431 },
			["Gitrdone|shekzeer"] = { 0, 1, -2, 386 },
			["Hasunimi|hoptallus"] = { 0, 1, -4, 321 },
			["Lohja|hoptallus"] = { 0, 1, 0, 321 },
			["Lunkkaa|hoptallus"] = { 0, 1, -2, 316 },
			["Monkaye|mirage-raceway"] = { 0, 1, -5, 457 },
			["Pløgzy|shekzeer"] = { 0, 1, -3, 646 },
			["Rainbowrïder|shekzeer"] = { 0, 1, -1, 375 },
			["Rp|shekzeer"] = { 0, 1, -9, 677 },
			["Satåna|shekzeer"] = { 1, 0, 6, 399 },
			["Semloh|mirage-raceway"] = { 0, 1, -2, 431 },
			["Sokorean|mirage-raceway"] = { 0, 1, -7, 468 },
			["Sossos|hoptallus"] = { 0, 1, -4, 315 },
			["Vêrcêttîx|shekzeer"] = { 1, 0, 6, 399 },
			["Xuen|everlook"] = { 1, 0, 7, 435 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Skyráw|shekzeer"] = { 9, 7, 12, 397 },
			["Ilir|everlook"] = { 7, 8, -8, 286 },
			["Synci|shekzeer"] = { 7, 8, -9, 442 },
			["Aereus|shekzeer"] = { 11, 3, 20, 176 },
			["ßonnießlue|shekzeer"] = { 7, 7, -21, 191 },
			["Taillung|shekzeer"] = { 7, 7, -34, 191 },
			["Crazyskill|shekzeer"] = { 9, 4, 29, 605 },
			["Frannkytv|shekzeer"] = { 5, 8, 29, 424 },
			["Missisclone|shekzeer"] = { 8, 5, 5, 466 },
			["Mythrugu|shekzeer"] = { 5, 8, 18, 456 },
			["Сэнжер|flamegor"] = { 0, 12, -59, 563 },
			["Twarlx|shekzeer"] = { 7, 4, 13, 176 },
			["Imbakbka|shekzeer"] = { 5, 3, 115, 622 },
			["Lilrooster|shekzeer"] = { 5, 3, -9, 622 },
			["Biggestegoeu|shekzeer"] = { 7, 0, 29, 450 },
			["Angrycubanx|shekzeer"] = { 1, 4, -36, 214 },
			["Bláckwarrior|shekzeer"] = { 1, 4, -34, 213 },
			["Brazqr|shekzeer"] = { 3, 2, 26, 442 },
			["Rofmagex|mirage-raceway"] = { 3, 2, 16, 445 },
			["Outerspacé|shekzeer"] = { 2, 2, 40, 246 },
			["Smashbangz|shekzeer"] = { 2, 2, 43, 245 },
			["Набрудершафт|flamegor"] = { 3, 1, 62, 646 },
			["Tipsons|shekzeer"] = { 1, 1, 20, 564 },
			["Cavitas|everlook"] = { 1, 0, 7, 435 },
			["Chunglee|everlook"] = { 0, 1, -2, 431 },
			["Gitrdone|shekzeer"] = { 0, 1, -2, 386 },
			["Hasunimi|hoptallus"] = { 0, 1, -4, 321 },
			["Lohja|hoptallus"] = { 0, 1, 0, 321 },
			["Lunkkaa|hoptallus"] = { 0, 1, -2, 316 },
			["Monkaye|mirage-raceway"] = { 0, 1, -5, 457 },
			["Pløgzy|shekzeer"] = { 0, 1, -3, 646 },
			["Rainbowrïder|shekzeer"] = { 0, 1, -1, 375 },
			["Rp|shekzeer"] = { 0, 1, -9, 677 },
			["Satåna|shekzeer"] = { 1, 0, 6, 399 },
			["Semloh|mirage-raceway"] = { 0, 1, -2, 431 },
			["Sokorean|mirage-raceway"] = { 0, 1, -7, 468 },
			["Sossos|hoptallus"] = { 0, 1, -4, 315 },
			["Vêrcêttîx|shekzeer"] = { 1, 0, 6, 399 },
			["Xuen|everlook"] = { 1, 0, 7, 435 },
		},
	},
}

