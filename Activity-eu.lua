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
	built = 1797501623,
	builtText = "2026-12-17 05:00 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["ßonnießlue|shekzeer"] = { 7, 7, -21, 551 },
			["Taillung|shekzeer"] = { 7, 7, -34, 551 },
			["Twarlx|shekzeer"] = { 7, 4, 13, 536 },
			["Aereus|shekzeer"] = { 7, 1, 28, 536 },
			["Angrycubanx|shekzeer"] = { 1, 4, -36, 574 },
			["Bláckwarrior|shekzeer"] = { 1, 4, -34, 573 },
			["Outerspacé|shekzeer"] = { 2, 2, 40, 606 },
			["Smashbangz|shekzeer"] = { 2, 2, 43, 605 },
			["Ilir|everlook"] = { 1, 2, -11, 646 },
			["Hasunimi|hoptallus"] = { 0, 1, -4, 681 },
			["Lohja|hoptallus"] = { 0, 1, 0, 681 },
			["Lunkkaa|hoptallus"] = { 0, 1, -2, 676 },
			["Sossos|hoptallus"] = { 0, 1, -4, 675 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Skyráw|shekzeer"] = { 9, 7, 12, 757 },
			["Ilir|everlook"] = { 7, 8, -8, 646 },
			["Synci|shekzeer"] = { 7, 8, -9, 802 },
			["Aereus|shekzeer"] = { 11, 3, 20, 536 },
			["ßonnießlue|shekzeer"] = { 7, 7, -21, 551 },
			["Taillung|shekzeer"] = { 7, 7, -34, 551 },
			["Crazyskill|shekzeer"] = { 9, 4, 29, 965 },
			["Frannkytv|shekzeer"] = { 5, 8, 29, 784 },
			["Missisclone|shekzeer"] = { 8, 5, 5, 826 },
			["Mythrugu|shekzeer"] = { 5, 8, 18, 816 },
			["Сэнжер|flamegor"] = { 0, 12, -59, 923 },
			["Twarlx|shekzeer"] = { 7, 4, 13, 536 },
			["Imbakbka|shekzeer"] = { 5, 3, 115, 982 },
			["Lilrooster|shekzeer"] = { 5, 3, -9, 982 },
			["Biggestegoeu|shekzeer"] = { 7, 0, 29, 810 },
			["Angrycubanx|shekzeer"] = { 1, 4, -36, 574 },
			["Bláckwarrior|shekzeer"] = { 1, 4, -34, 573 },
			["Brazqr|shekzeer"] = { 3, 2, 26, 802 },
			["Rofmagex|mirage-raceway"] = { 3, 2, 16, 805 },
			["Outerspacé|shekzeer"] = { 2, 2, 40, 606 },
			["Smashbangz|shekzeer"] = { 2, 2, 43, 605 },
			["Набрудершафт|flamegor"] = { 3, 1, 62, 1006 },
			["Tipsons|shekzeer"] = { 1, 1, 20, 924 },
			["Cavitas|everlook"] = { 1, 0, 7, 795 },
			["Chunglee|everlook"] = { 0, 1, -2, 791 },
			["Gitrdone|shekzeer"] = { 0, 1, -2, 746 },
			["Hasunimi|hoptallus"] = { 0, 1, -4, 681 },
			["Lohja|hoptallus"] = { 0, 1, 0, 681 },
			["Lunkkaa|hoptallus"] = { 0, 1, -2, 676 },
			["Monkaye|mirage-raceway"] = { 0, 1, -5, 817 },
			["Pløgzy|shekzeer"] = { 0, 1, -3, 1006 },
			["Rainbowrïder|shekzeer"] = { 0, 1, -1, 735 },
			["Rp|shekzeer"] = { 0, 1, -9, 1037 },
			["Satåna|shekzeer"] = { 1, 0, 6, 759 },
			["Semloh|mirage-raceway"] = { 0, 1, -2, 791 },
			["Sokorean|mirage-raceway"] = { 0, 1, -7, 828 },
			["Sossos|hoptallus"] = { 0, 1, -4, 675 },
			["Vêrcêttîx|shekzeer"] = { 1, 0, 6, 759 },
			["Xuen|everlook"] = { 1, 0, 7, 795 },
		},
	},
}

