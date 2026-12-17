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
	built = 1797498022,
	builtText = "2026-12-17 04:00 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["ßonnießlue|shekzeer"] = { 7, 7, -21, 491 },
			["Taillung|shekzeer"] = { 7, 7, -34, 491 },
			["Aereus|shekzeer"] = { 8, 3, 5, 476 },
			["Twarlx|shekzeer"] = { 7, 4, 13, 476 },
			["Angrycubanx|shekzeer"] = { 1, 4, -36, 514 },
			["Bláckwarrior|shekzeer"] = { 1, 4, -34, 513 },
			["Outerspacé|shekzeer"] = { 2, 2, 40, 546 },
			["Smashbangz|shekzeer"] = { 2, 2, 43, 545 },
			["Ilir|everlook"] = { 1, 2, -11, 586 },
			["Gitrdone|shekzeer"] = { 0, 1, -2, 686 },
			["Hasunimi|hoptallus"] = { 0, 1, -4, 621 },
			["Lohja|hoptallus"] = { 0, 1, 0, 621 },
			["Lunkkaa|hoptallus"] = { 0, 1, -2, 616 },
			["Rainbowrïder|shekzeer"] = { 0, 1, -1, 675 },
			["Satåna|shekzeer"] = { 1, 0, 6, 699 },
			["Skyráw|shekzeer"] = { 0, 1, -11, 697 },
			["Sossos|hoptallus"] = { 0, 1, -4, 615 },
			["Vêrcêttîx|shekzeer"] = { 1, 0, 6, 699 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Skyráw|shekzeer"] = { 9, 7, 12, 697 },
			["Ilir|everlook"] = { 7, 8, -8, 586 },
			["Synci|shekzeer"] = { 7, 8, -9, 742 },
			["Aereus|shekzeer"] = { 11, 3, 20, 476 },
			["ßonnießlue|shekzeer"] = { 7, 7, -21, 491 },
			["Taillung|shekzeer"] = { 7, 7, -34, 491 },
			["Crazyskill|shekzeer"] = { 9, 4, 29, 905 },
			["Frannkytv|shekzeer"] = { 5, 8, 29, 724 },
			["Missisclone|shekzeer"] = { 8, 5, 5, 766 },
			["Mythrugu|shekzeer"] = { 5, 8, 18, 756 },
			["Сэнжер|flamegor"] = { 0, 12, -59, 863 },
			["Twarlx|shekzeer"] = { 7, 4, 13, 476 },
			["Imbakbka|shekzeer"] = { 5, 3, 115, 922 },
			["Lilrooster|shekzeer"] = { 5, 3, -9, 922 },
			["Biggestegoeu|shekzeer"] = { 7, 0, 29, 750 },
			["Angrycubanx|shekzeer"] = { 1, 4, -36, 514 },
			["Bláckwarrior|shekzeer"] = { 1, 4, -34, 513 },
			["Brazqr|shekzeer"] = { 3, 2, 26, 742 },
			["Rofmagex|mirage-raceway"] = { 3, 2, 16, 745 },
			["Outerspacé|shekzeer"] = { 2, 2, 40, 546 },
			["Smashbangz|shekzeer"] = { 2, 2, 43, 545 },
			["Набрудершафт|flamegor"] = { 3, 1, 62, 946 },
			["Tipsons|shekzeer"] = { 1, 1, 20, 864 },
			["Cavitas|everlook"] = { 1, 0, 7, 735 },
			["Chunglee|everlook"] = { 0, 1, -2, 731 },
			["Gitrdone|shekzeer"] = { 0, 1, -2, 686 },
			["Hasunimi|hoptallus"] = { 0, 1, -4, 621 },
			["Lohja|hoptallus"] = { 0, 1, 0, 621 },
			["Lunkkaa|hoptallus"] = { 0, 1, -2, 616 },
			["Monkaye|mirage-raceway"] = { 0, 1, -5, 757 },
			["Pløgzy|shekzeer"] = { 0, 1, -3, 946 },
			["Rainbowrïder|shekzeer"] = { 0, 1, -1, 675 },
			["Rp|shekzeer"] = { 0, 1, -9, 977 },
			["Satåna|shekzeer"] = { 1, 0, 6, 699 },
			["Semloh|mirage-raceway"] = { 0, 1, -2, 731 },
			["Sokorean|mirage-raceway"] = { 0, 1, -7, 768 },
			["Sossos|hoptallus"] = { 0, 1, -4, 615 },
			["Vêrcêttîx|shekzeer"] = { 1, 0, 6, 699 },
			["Xuen|everlook"] = { 1, 0, 7, 735 },
		},
	},
}

