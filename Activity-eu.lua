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
	built = 1797494424,
	builtText = "2026-12-17 03:00 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Ilir|everlook"] = { 7, 8, -8, 526 },
			["Synci|shekzeer"] = { 7, 8, -9, 682 },
			["ßonnießlue|shekzeer"] = { 7, 7, -21, 431 },
			["Taillung|shekzeer"] = { 7, 7, -34, 431 },
			["Frannkytv|shekzeer"] = { 5, 8, 29, 664 },
			["Mythrugu|shekzeer"] = { 5, 8, 18, 696 },
			["Aereus|shekzeer"] = { 8, 3, 5, 416 },
			["Twarlx|shekzeer"] = { 7, 4, 13, 416 },
			["Missisclone|shekzeer"] = { 3, 3, -3, 706 },
			["Angrycubanx|shekzeer"] = { 1, 4, -36, 454 },
			["Bláckwarrior|shekzeer"] = { 1, 4, -34, 453 },
			["Brazqr|shekzeer"] = { 3, 2, 26, 682 },
			["Rofmagex|mirage-raceway"] = { 3, 2, 16, 685 },
			["Outerspacé|shekzeer"] = { 2, 2, 40, 486 },
			["Smashbangz|shekzeer"] = { 2, 2, 43, 485 },
			["Biggestegoeu|shekzeer"] = { 2, 0, 14, 690 },
			["Skyráw|shekzeer"] = { 0, 2, -23, 637 },
			["Cavitas|everlook"] = { 1, 0, 7, 675 },
			["Chunglee|everlook"] = { 0, 1, -2, 671 },
			["Gitrdone|shekzeer"] = { 0, 1, -2, 626 },
			["Hasunimi|hoptallus"] = { 0, 1, -4, 561 },
			["Lohja|hoptallus"] = { 0, 1, 0, 561 },
			["Lunkkaa|hoptallus"] = { 0, 1, -2, 556 },
			["Monkaye|mirage-raceway"] = { 0, 1, -5, 697 },
			["Rainbowrïder|shekzeer"] = { 0, 1, -1, 615 },
			["Satåna|shekzeer"] = { 1, 0, 6, 639 },
			["Semloh|mirage-raceway"] = { 0, 1, -2, 671 },
			["Sokorean|mirage-raceway"] = { 0, 1, -7, 708 },
			["Sossos|hoptallus"] = { 0, 1, -4, 555 },
			["Vêrcêttîx|shekzeer"] = { 1, 0, 6, 639 },
			["Xuen|everlook"] = { 1, 0, 7, 675 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Skyráw|shekzeer"] = { 9, 7, 12, 637 },
			["Ilir|everlook"] = { 7, 8, -8, 526 },
			["Synci|shekzeer"] = { 7, 8, -9, 682 },
			["Aereus|shekzeer"] = { 11, 3, 20, 416 },
			["ßonnießlue|shekzeer"] = { 7, 7, -21, 431 },
			["Taillung|shekzeer"] = { 7, 7, -34, 431 },
			["Crazyskill|shekzeer"] = { 9, 4, 29, 845 },
			["Frannkytv|shekzeer"] = { 5, 8, 29, 664 },
			["Missisclone|shekzeer"] = { 8, 5, 5, 706 },
			["Mythrugu|shekzeer"] = { 5, 8, 18, 696 },
			["Сэнжер|flamegor"] = { 0, 12, -59, 803 },
			["Twarlx|shekzeer"] = { 7, 4, 13, 416 },
			["Imbakbka|shekzeer"] = { 5, 3, 115, 862 },
			["Lilrooster|shekzeer"] = { 5, 3, -9, 862 },
			["Biggestegoeu|shekzeer"] = { 7, 0, 29, 690 },
			["Angrycubanx|shekzeer"] = { 1, 4, -36, 454 },
			["Bláckwarrior|shekzeer"] = { 1, 4, -34, 453 },
			["Brazqr|shekzeer"] = { 3, 2, 26, 682 },
			["Rofmagex|mirage-raceway"] = { 3, 2, 16, 685 },
			["Outerspacé|shekzeer"] = { 2, 2, 40, 486 },
			["Smashbangz|shekzeer"] = { 2, 2, 43, 485 },
			["Набрудершафт|flamegor"] = { 3, 1, 62, 886 },
			["Tipsons|shekzeer"] = { 1, 1, 20, 804 },
			["Cavitas|everlook"] = { 1, 0, 7, 675 },
			["Chunglee|everlook"] = { 0, 1, -2, 671 },
			["Gitrdone|shekzeer"] = { 0, 1, -2, 626 },
			["Hasunimi|hoptallus"] = { 0, 1, -4, 561 },
			["Lohja|hoptallus"] = { 0, 1, 0, 561 },
			["Lunkkaa|hoptallus"] = { 0, 1, -2, 556 },
			["Monkaye|mirage-raceway"] = { 0, 1, -5, 697 },
			["Pløgzy|shekzeer"] = { 0, 1, -3, 886 },
			["Rainbowrïder|shekzeer"] = { 0, 1, -1, 615 },
			["Rp|shekzeer"] = { 0, 1, -9, 917 },
			["Satåna|shekzeer"] = { 1, 0, 6, 639 },
			["Semloh|mirage-raceway"] = { 0, 1, -2, 671 },
			["Sokorean|mirage-raceway"] = { 0, 1, -7, 708 },
			["Sossos|hoptallus"] = { 0, 1, -4, 555 },
			["Vêrcêttîx|shekzeer"] = { 1, 0, 6, 639 },
			["Xuen|everlook"] = { 1, 0, 7, 675 },
		},
	},
}

