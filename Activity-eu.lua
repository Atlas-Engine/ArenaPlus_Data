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
	built = 1797508819,
	builtText = "2026-12-17 07:00 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Twarlx|shekzeer"] = { 7, 4, 13, 656 },
			["ßonnießlue|shekzeer"] = { 5, 2, 22, 671 },
			["Taillung|shekzeer"] = { 5, 2, 15, 671 },
			["Aereus|shekzeer"] = { 5, 1, 12, 656 },
			["Angrycubanx|shekzeer"] = { 1, 4, -36, 694 },
			["Bláckwarrior|shekzeer"] = { 1, 4, -34, 693 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Skyráw|shekzeer"] = { 9, 7, 12, 877 },
			["Ilir|everlook"] = { 7, 8, -8, 766 },
			["Synci|shekzeer"] = { 7, 8, -9, 922 },
			["Aereus|shekzeer"] = { 11, 3, 20, 656 },
			["ßonnießlue|shekzeer"] = { 7, 7, -21, 671 },
			["Taillung|shekzeer"] = { 7, 7, -34, 671 },
			["Crazyskill|shekzeer"] = { 9, 4, 29, 1085 },
			["Frannkytv|shekzeer"] = { 5, 8, 29, 904 },
			["Missisclone|shekzeer"] = { 8, 5, 5, 946 },
			["Mythrugu|shekzeer"] = { 5, 8, 18, 936 },
			["Сэнжер|flamegor"] = { 0, 12, -59, 1042 },
			["Twarlx|shekzeer"] = { 7, 4, 13, 656 },
			["Imbakbka|shekzeer"] = { 5, 3, 115, 1102 },
			["Lilrooster|shekzeer"] = { 5, 3, -9, 1102 },
			["Biggestegoeu|shekzeer"] = { 7, 0, 29, 930 },
			["Angrycubanx|shekzeer"] = { 1, 4, -36, 694 },
			["Bláckwarrior|shekzeer"] = { 1, 4, -34, 693 },
			["Brazqr|shekzeer"] = { 3, 2, 26, 922 },
			["Rofmagex|mirage-raceway"] = { 3, 2, 16, 925 },
			["Outerspacé|shekzeer"] = { 2, 2, 40, 726 },
			["Smashbangz|shekzeer"] = { 2, 2, 43, 725 },
			["Набрудершафт|flamegor"] = { 3, 1, 62, 1126 },
			["Tipsons|shekzeer"] = { 1, 1, 20, 1044 },
			["Cavitas|everlook"] = { 1, 0, 7, 915 },
			["Chunglee|everlook"] = { 0, 1, -2, 911 },
			["Gitrdone|shekzeer"] = { 0, 1, -2, 866 },
			["Hasunimi|hoptallus"] = { 0, 1, -4, 801 },
			["Lohja|hoptallus"] = { 0, 1, 0, 801 },
			["Lunkkaa|hoptallus"] = { 0, 1, -2, 796 },
			["Monkaye|mirage-raceway"] = { 0, 1, -5, 937 },
			["Pløgzy|shekzeer"] = { 0, 1, -3, 1126 },
			["Rainbowrïder|shekzeer"] = { 0, 1, -1, 855 },
			["Rp|shekzeer"] = { 0, 1, -9, 1157 },
			["Satåna|shekzeer"] = { 1, 0, 6, 879 },
			["Semloh|mirage-raceway"] = { 0, 1, -2, 911 },
			["Sokorean|mirage-raceway"] = { 0, 1, -7, 948 },
			["Sossos|hoptallus"] = { 0, 1, -4, 795 },
			["Vêrcêttîx|shekzeer"] = { 1, 0, 6, 879 },
			["Xuen|everlook"] = { 1, 0, 7, 915 },
		},
	},
}

