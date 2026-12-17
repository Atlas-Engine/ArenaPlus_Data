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
	built = 1797505223,
	builtText = "2026-12-17 06:00 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Taillung|shekzeer"] = { 7, 7, -34, 611 },
			["Twarlx|shekzeer"] = { 7, 4, 13, 596 },
			["ßonnießlue|shekzeer"] = { 5, 5, -18, 611 },
			["Aereus|shekzeer"] = { 7, 1, 28, 596 },
			["Angrycubanx|shekzeer"] = { 1, 4, -36, 634 },
			["Bláckwarrior|shekzeer"] = { 1, 4, -34, 633 },
			["Outerspacé|shekzeer"] = { 2, 2, 40, 666 },
			["Smashbangz|shekzeer"] = { 2, 2, 43, 665 },
			["Ilir|everlook"] = { 1, 2, -11, 706 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Skyráw|shekzeer"] = { 9, 7, 12, 817 },
			["Ilir|everlook"] = { 7, 8, -8, 706 },
			["Synci|shekzeer"] = { 7, 8, -9, 862 },
			["Aereus|shekzeer"] = { 11, 3, 20, 596 },
			["ßonnießlue|shekzeer"] = { 7, 7, -21, 611 },
			["Taillung|shekzeer"] = { 7, 7, -34, 611 },
			["Crazyskill|shekzeer"] = { 9, 4, 29, 1025 },
			["Frannkytv|shekzeer"] = { 5, 8, 29, 844 },
			["Missisclone|shekzeer"] = { 8, 5, 5, 886 },
			["Mythrugu|shekzeer"] = { 5, 8, 18, 876 },
			["Сэнжер|flamegor"] = { 0, 12, -59, 983 },
			["Twarlx|shekzeer"] = { 7, 4, 13, 596 },
			["Imbakbka|shekzeer"] = { 5, 3, 115, 1042 },
			["Lilrooster|shekzeer"] = { 5, 3, -9, 1042 },
			["Biggestegoeu|shekzeer"] = { 7, 0, 29, 870 },
			["Angrycubanx|shekzeer"] = { 1, 4, -36, 634 },
			["Bláckwarrior|shekzeer"] = { 1, 4, -34, 633 },
			["Brazqr|shekzeer"] = { 3, 2, 26, 862 },
			["Rofmagex|mirage-raceway"] = { 3, 2, 16, 865 },
			["Outerspacé|shekzeer"] = { 2, 2, 40, 666 },
			["Smashbangz|shekzeer"] = { 2, 2, 43, 665 },
			["Набрудершафт|flamegor"] = { 3, 1, 62, 1066 },
			["Tipsons|shekzeer"] = { 1, 1, 20, 984 },
			["Cavitas|everlook"] = { 1, 0, 7, 855 },
			["Chunglee|everlook"] = { 0, 1, -2, 851 },
			["Gitrdone|shekzeer"] = { 0, 1, -2, 806 },
			["Hasunimi|hoptallus"] = { 0, 1, -4, 741 },
			["Lohja|hoptallus"] = { 0, 1, 0, 741 },
			["Lunkkaa|hoptallus"] = { 0, 1, -2, 736 },
			["Monkaye|mirage-raceway"] = { 0, 1, -5, 877 },
			["Pløgzy|shekzeer"] = { 0, 1, -3, 1066 },
			["Rainbowrïder|shekzeer"] = { 0, 1, -1, 795 },
			["Rp|shekzeer"] = { 0, 1, -9, 1097 },
			["Satåna|shekzeer"] = { 1, 0, 6, 819 },
			["Semloh|mirage-raceway"] = { 0, 1, -2, 851 },
			["Sokorean|mirage-raceway"] = { 0, 1, -7, 888 },
			["Sossos|hoptallus"] = { 0, 1, -4, 735 },
			["Vêrcêttîx|shekzeer"] = { 1, 0, 6, 819 },
			["Xuen|everlook"] = { 1, 0, 7, 855 },
		},
	},
}

