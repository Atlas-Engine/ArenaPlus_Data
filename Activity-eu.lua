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
	built = 1797490823,
	builtText = "2026-12-17 02:00 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Twarlx|shekzeer"] = { 7, 4, 13, 356 },
			["Aereus|shekzeer"] = { 5, 1, 12, 356 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Ilir|everlook"] = { 7, 8, -8, 466 },
			["Synci|shekzeer"] = { 7, 8, -9, 622 },
			["Aereus|shekzeer"] = { 11, 3, 20, 356 },
			["ßonnießlue|shekzeer"] = { 7, 7, -21, 371 },
			["Taillung|shekzeer"] = { 7, 7, -34, 371 },
			["Frannkytv|shekzeer"] = { 5, 8, 29, 604 },
			["Mythrugu|shekzeer"] = { 5, 8, 18, 636 },
			["Twarlx|shekzeer"] = { 7, 4, 13, 356 },
			["Skyráw|shekzeer"] = { 7, 3, 27, 577 },
			["Biggestegoeu|shekzeer"] = { 7, 0, 29, 630 },
			["Missisclone|shekzeer"] = { 3, 3, -3, 646 },
			["Angrycubanx|shekzeer"] = { 1, 4, -36, 394 },
			["Bláckwarrior|shekzeer"] = { 1, 4, -34, 393 },
			["Brazqr|shekzeer"] = { 3, 2, 26, 622 },
			["Rofmagex|mirage-raceway"] = { 3, 2, 16, 625 },
			["Outerspacé|shekzeer"] = { 2, 2, 40, 426 },
			["Smashbangz|shekzeer"] = { 2, 2, 43, 425 },
			["Cavitas|everlook"] = { 1, 0, 7, 615 },
			["Chunglee|everlook"] = { 0, 1, -2, 611 },
			["Gitrdone|shekzeer"] = { 0, 1, -2, 566 },
			["Hasunimi|hoptallus"] = { 0, 1, -4, 501 },
			["Lohja|hoptallus"] = { 0, 1, 0, 501 },
			["Lunkkaa|hoptallus"] = { 0, 1, -2, 496 },
			["Monkaye|mirage-raceway"] = { 0, 1, -5, 637 },
			["Rainbowrïder|shekzeer"] = { 0, 1, -1, 555 },
			["Satåna|shekzeer"] = { 1, 0, 6, 579 },
			["Semloh|mirage-raceway"] = { 0, 1, -2, 611 },
			["Sokorean|mirage-raceway"] = { 0, 1, -7, 648 },
			["Sossos|hoptallus"] = { 0, 1, -4, 495 },
			["Vêrcêttîx|shekzeer"] = { 1, 0, 6, 579 },
			["Xuen|everlook"] = { 1, 0, 7, 615 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Skyráw|shekzeer"] = { 9, 7, 12, 577 },
			["Ilir|everlook"] = { 7, 8, -8, 466 },
			["Synci|shekzeer"] = { 7, 8, -9, 622 },
			["Aereus|shekzeer"] = { 11, 3, 20, 356 },
			["ßonnießlue|shekzeer"] = { 7, 7, -21, 371 },
			["Taillung|shekzeer"] = { 7, 7, -34, 371 },
			["Crazyskill|shekzeer"] = { 9, 4, 29, 785 },
			["Frannkytv|shekzeer"] = { 5, 8, 29, 604 },
			["Missisclone|shekzeer"] = { 8, 5, 5, 646 },
			["Mythrugu|shekzeer"] = { 5, 8, 18, 636 },
			["Сэнжер|flamegor"] = { 0, 12, -59, 743 },
			["Twarlx|shekzeer"] = { 7, 4, 13, 356 },
			["Imbakbka|shekzeer"] = { 5, 3, 115, 802 },
			["Lilrooster|shekzeer"] = { 5, 3, -9, 802 },
			["Biggestegoeu|shekzeer"] = { 7, 0, 29, 630 },
			["Angrycubanx|shekzeer"] = { 1, 4, -36, 394 },
			["Bláckwarrior|shekzeer"] = { 1, 4, -34, 393 },
			["Brazqr|shekzeer"] = { 3, 2, 26, 622 },
			["Rofmagex|mirage-raceway"] = { 3, 2, 16, 625 },
			["Outerspacé|shekzeer"] = { 2, 2, 40, 426 },
			["Smashbangz|shekzeer"] = { 2, 2, 43, 425 },
			["Набрудершафт|flamegor"] = { 3, 1, 62, 826 },
			["Tipsons|shekzeer"] = { 1, 1, 20, 744 },
			["Cavitas|everlook"] = { 1, 0, 7, 615 },
			["Chunglee|everlook"] = { 0, 1, -2, 611 },
			["Gitrdone|shekzeer"] = { 0, 1, -2, 566 },
			["Hasunimi|hoptallus"] = { 0, 1, -4, 501 },
			["Lohja|hoptallus"] = { 0, 1, 0, 501 },
			["Lunkkaa|hoptallus"] = { 0, 1, -2, 496 },
			["Monkaye|mirage-raceway"] = { 0, 1, -5, 637 },
			["Pløgzy|shekzeer"] = { 0, 1, -3, 826 },
			["Rainbowrïder|shekzeer"] = { 0, 1, -1, 555 },
			["Rp|shekzeer"] = { 0, 1, -9, 857 },
			["Satåna|shekzeer"] = { 1, 0, 6, 579 },
			["Semloh|mirage-raceway"] = { 0, 1, -2, 611 },
			["Sokorean|mirage-raceway"] = { 0, 1, -7, 648 },
			["Sossos|hoptallus"] = { 0, 1, -4, 495 },
			["Vêrcêttîx|shekzeer"] = { 1, 0, 6, 579 },
			["Xuen|everlook"] = { 1, 0, 7, 615 },
		},
	},
}

