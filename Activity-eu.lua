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
	built = 1797512424,
	builtText = "2026-12-17 08:00 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Twarlx|shekzeer"] = { 7, 4, 13, 716 },
			["Aereus|shekzeer"] = { 5, 1, 12, 716 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Skyráw|shekzeer"] = { 9, 7, 12, 937 },
			["Ilir|everlook"] = { 7, 8, -8, 826 },
			["Synci|shekzeer"] = { 7, 8, -9, 982 },
			["Aereus|shekzeer"] = { 11, 3, 20, 716 },
			["ßonnießlue|shekzeer"] = { 7, 7, -21, 731 },
			["Taillung|shekzeer"] = { 7, 7, -34, 731 },
			["Crazyskill|shekzeer"] = { 9, 4, 29, 1145 },
			["Frannkytv|shekzeer"] = { 5, 8, 29, 964 },
			["Missisclone|shekzeer"] = { 8, 5, 5, 1006 },
			["Mythrugu|shekzeer"] = { 5, 8, 18, 996 },
			["Сэнжер|flamegor"] = { 0, 12, -59, 1103 },
			["Twarlx|shekzeer"] = { 7, 4, 13, 716 },
			["Imbakbka|shekzeer"] = { 5, 3, 115, 1162 },
			["Lilrooster|shekzeer"] = { 5, 3, -9, 1162 },
			["Biggestegoeu|shekzeer"] = { 7, 0, 29, 990 },
			["Angrycubanx|shekzeer"] = { 1, 4, -36, 754 },
			["Bláckwarrior|shekzeer"] = { 1, 4, -34, 753 },
			["Brazqr|shekzeer"] = { 3, 2, 26, 982 },
			["Rofmagex|mirage-raceway"] = { 3, 2, 16, 985 },
			["Outerspacé|shekzeer"] = { 2, 2, 40, 786 },
			["Smashbangz|shekzeer"] = { 2, 2, 43, 785 },
			["Набрудершафт|flamegor"] = { 3, 1, 62, 1186 },
			["Tipsons|shekzeer"] = { 1, 1, 20, 1104 },
			["Cavitas|everlook"] = { 1, 0, 7, 975 },
			["Chunglee|everlook"] = { 0, 1, -2, 971 },
			["Gitrdone|shekzeer"] = { 0, 1, -2, 926 },
			["Hasunimi|hoptallus"] = { 0, 1, -4, 861 },
			["Lohja|hoptallus"] = { 0, 1, 0, 861 },
			["Lunkkaa|hoptallus"] = { 0, 1, -2, 856 },
			["Monkaye|mirage-raceway"] = { 0, 1, -5, 997 },
			["Pløgzy|shekzeer"] = { 0, 1, -3, 1186 },
			["Rainbowrïder|shekzeer"] = { 0, 1, -1, 915 },
			["Rp|shekzeer"] = { 0, 1, -9, 1217 },
			["Satåna|shekzeer"] = { 1, 0, 6, 939 },
			["Semloh|mirage-raceway"] = { 0, 1, -2, 971 },
			["Sokorean|mirage-raceway"] = { 0, 1, -7, 1008 },
			["Sossos|hoptallus"] = { 0, 1, -4, 855 },
			["Vêrcêttîx|shekzeer"] = { 1, 0, 6, 939 },
			["Xuen|everlook"] = { 1, 0, 7, 975 },
		},
	},
}

