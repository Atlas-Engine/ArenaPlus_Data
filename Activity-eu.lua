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
	built = 1797487221,
	builtText = "2026-12-17 01:00 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Twarlx|shekzeer"] = { 7, 4, 13, 296 },
			["ßonnießlue|shekzeer"] = { 5, 2, 22, 311 },
			["Taillung|shekzeer"] = { 5, 2, 15, 311 },
			["Aereus|shekzeer"] = { 5, 1, 12, 296 },
			["Angrycubanx|shekzeer"] = { 1, 4, -36, 334 },
			["Bláckwarrior|shekzeer"] = { 1, 4, -34, 333 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Ilir|everlook"] = { 7, 8, -8, 406 },
			["Synci|shekzeer"] = { 7, 8, -9, 562 },
			["Aereus|shekzeer"] = { 11, 3, 20, 296 },
			["ßonnießlue|shekzeer"] = { 7, 7, -21, 311 },
			["Taillung|shekzeer"] = { 7, 7, -34, 311 },
			["Frannkytv|shekzeer"] = { 5, 8, 29, 544 },
			["Missisclone|shekzeer"] = { 8, 5, 5, 586 },
			["Mythrugu|shekzeer"] = { 5, 8, 18, 576 },
			["Twarlx|shekzeer"] = { 7, 4, 13, 296 },
			["Skyráw|shekzeer"] = { 7, 3, 27, 517 },
			["Сэнжер|flamegor"] = { 0, 10, -49, 683 },
			["Biggestegoeu|shekzeer"] = { 7, 0, 29, 570 },
			["Angrycubanx|shekzeer"] = { 1, 4, -36, 334 },
			["Bláckwarrior|shekzeer"] = { 1, 4, -34, 333 },
			["Brazqr|shekzeer"] = { 3, 2, 26, 562 },
			["Rofmagex|mirage-raceway"] = { 3, 2, 16, 565 },
			["Outerspacé|shekzeer"] = { 2, 2, 40, 366 },
			["Smashbangz|shekzeer"] = { 2, 2, 43, 365 },
			["Tipsons|shekzeer"] = { 1, 1, 20, 684 },
			["Cavitas|everlook"] = { 1, 0, 7, 555 },
			["Chunglee|everlook"] = { 0, 1, -2, 551 },
			["Gitrdone|shekzeer"] = { 0, 1, -2, 506 },
			["Hasunimi|hoptallus"] = { 0, 1, -4, 441 },
			["Lohja|hoptallus"] = { 0, 1, 0, 441 },
			["Lunkkaa|hoptallus"] = { 0, 1, -2, 436 },
			["Monkaye|mirage-raceway"] = { 0, 1, -5, 577 },
			["Rainbowrïder|shekzeer"] = { 0, 1, -1, 495 },
			["Satåna|shekzeer"] = { 1, 0, 6, 519 },
			["Semloh|mirage-raceway"] = { 0, 1, -2, 551 },
			["Sokorean|mirage-raceway"] = { 0, 1, -7, 588 },
			["Sossos|hoptallus"] = { 0, 1, -4, 435 },
			["Vêrcêttîx|shekzeer"] = { 1, 0, 6, 519 },
			["Xuen|everlook"] = { 1, 0, 7, 555 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Skyráw|shekzeer"] = { 9, 7, 12, 517 },
			["Ilir|everlook"] = { 7, 8, -8, 406 },
			["Synci|shekzeer"] = { 7, 8, -9, 562 },
			["Aereus|shekzeer"] = { 11, 3, 20, 296 },
			["ßonnießlue|shekzeer"] = { 7, 7, -21, 311 },
			["Taillung|shekzeer"] = { 7, 7, -34, 311 },
			["Crazyskill|shekzeer"] = { 9, 4, 29, 725 },
			["Frannkytv|shekzeer"] = { 5, 8, 29, 544 },
			["Missisclone|shekzeer"] = { 8, 5, 5, 586 },
			["Mythrugu|shekzeer"] = { 5, 8, 18, 576 },
			["Сэнжер|flamegor"] = { 0, 12, -59, 683 },
			["Twarlx|shekzeer"] = { 7, 4, 13, 296 },
			["Imbakbka|shekzeer"] = { 5, 3, 115, 742 },
			["Lilrooster|shekzeer"] = { 5, 3, -9, 742 },
			["Biggestegoeu|shekzeer"] = { 7, 0, 29, 570 },
			["Angrycubanx|shekzeer"] = { 1, 4, -36, 334 },
			["Bláckwarrior|shekzeer"] = { 1, 4, -34, 333 },
			["Brazqr|shekzeer"] = { 3, 2, 26, 562 },
			["Rofmagex|mirage-raceway"] = { 3, 2, 16, 565 },
			["Outerspacé|shekzeer"] = { 2, 2, 40, 366 },
			["Smashbangz|shekzeer"] = { 2, 2, 43, 365 },
			["Набрудершафт|flamegor"] = { 3, 1, 62, 766 },
			["Tipsons|shekzeer"] = { 1, 1, 20, 684 },
			["Cavitas|everlook"] = { 1, 0, 7, 555 },
			["Chunglee|everlook"] = { 0, 1, -2, 551 },
			["Gitrdone|shekzeer"] = { 0, 1, -2, 506 },
			["Hasunimi|hoptallus"] = { 0, 1, -4, 441 },
			["Lohja|hoptallus"] = { 0, 1, 0, 441 },
			["Lunkkaa|hoptallus"] = { 0, 1, -2, 436 },
			["Monkaye|mirage-raceway"] = { 0, 1, -5, 577 },
			["Pløgzy|shekzeer"] = { 0, 1, -3, 766 },
			["Rainbowrïder|shekzeer"] = { 0, 1, -1, 495 },
			["Rp|shekzeer"] = { 0, 1, -9, 797 },
			["Satåna|shekzeer"] = { 1, 0, 6, 519 },
			["Semloh|mirage-raceway"] = { 0, 1, -2, 551 },
			["Sokorean|mirage-raceway"] = { 0, 1, -7, 588 },
			["Sossos|hoptallus"] = { 0, 1, -4, 435 },
			["Vêrcêttîx|shekzeer"] = { 1, 0, 6, 519 },
			["Xuen|everlook"] = { 1, 0, 7, 555 },
		},
	},
}

