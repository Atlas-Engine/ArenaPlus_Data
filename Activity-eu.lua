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
	built = 1797163222,
	builtText = "2026-12-13 07:00 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Schaefchen|shekzeer"] = { 19, 3, 174, 227 },
			["Mud|garalon"] = { 17, 0, 321, 227 },
			["Soup|garalon"] = { 1, 3, 18, 348 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Schaefchen|shekzeer"] = { 19, 3, 174, 227 },
			["Mud|garalon"] = { 17, 0, 321, 227 },
			["Beastfella|garalon"] = { 4, 6, 6, 712 },
			["Pløgzyx|shekzeer"] = { 10, 0, 82, 680 },
			["Straviouse|hoptallus"] = { 10, 0, 59, 670 },
			["Hexencheriff|garalon"] = { 4, 4, 37, 720 },
			["Soup|garalon"] = { 1, 3, 18, 348 },
			["Karnex|shekzeer"] = { 1, 1, 7, 587 },
			["Hangaku|shekzeer"] = { 1, 0, 2, 366 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Ivonsa|garalon"] = { 13, 13, -1, 784 },
			["Schaefchen|shekzeer"] = { 19, 3, 174, 227 },
			["Frannkytv|shekzeer"] = { 8, 13, 52, 791 },
			["Bozzclqwnx|shekzeer"] = { 9, 10, -45, 862 },
			["Mud|garalon"] = { 17, 0, 321, 227 },
			["Mythrugu|shekzeer"] = { 8, 9, 47, 791 },
			["ßonnießlue|shekzeer"] = { 15, 2, 37, 743 },
			["Yhwatch|shekzeer"] = { 15, 2, 45, 741 },
			["Madaurmada|shekzeer"] = { 10, 5, 19, 767 },
			["Pløgzyx|shekzeer"] = { 13, 1, 103, 680 },
			["Beastfella|garalon"] = { 5, 8, 10, 712 },
			["Dardanët|mirage-raceway"] = { 9, 4, 57, 767 },
			["Syncix|everlook"] = { 9, 4, 57, 889 },
			["Cõmbustz|shekzeer"] = { 7, 4, 37, 802 },
			["Rainbowrider|shekzeer"] = { 7, 4, 31, 802 },
			["Karnex|shekzeer"] = { 2, 8, -73, 587 },
			["Straviouse|hoptallus"] = { 10, 0, 59, 670 },
			["Hexencheriff|garalon"] = { 5, 4, 56, 720 },
			["Keyoo|shekzeer"] = { 2, 5, -9, 746 },
			["Missisclone|shekzeer"] = { 2, 5, -21, 947 },
			["Вполпинка|flamegor"] = { 4, 3, 11, 783 },
			["Bakomba|shekzeer"] = { 4, 2, -8, 884 },
			["Conservé|shekzeer"] = { 1, 5, -23, 898 },
			["Flárin|shekzeer"] = { 4, 2, -10, 883 },
			["Kostez|shekzeer"] = { 5, 1, 27, 974 },
			["Thaladra|shekzeer"] = { 5, 1, 50, 975 },
			["Zabir|everlook"] = { 1, 5, -28, 899 },
			["Brazqrx|shekzeer"] = { 3, 2, 16, 1064 },
			["Lemurians|garalon"] = { 2, 3, 9, 1052 },
			["Sondrish|shekzeer"] = { 3, 2, 14, 1053 },
			["Сенжермэн|flamegor"] = { 2, 3, 8, 1052 },
			["Alesant|shekzeer"] = { 3, 1, 46, 866 },
			["Betix|shekzeer"] = { 0, 4, -12, 1050 },
			["Commitment|shekzeer"] = { 0, 4, -40, 830 },
			["Fünfgizelp|everlook"] = { 3, 1, 57, 863 },
			["Pwaff|shekzeer"] = { 1, 3, -4, 787 },
			["Soup|garalon"] = { 1, 3, 18, 348 },
			["Tarozjebem|garalon"] = { 0, 4, -14, 767 },
			["Thepríest|mirage-raceway"] = { 3, 1, 42, 882 },
			["Xladérz|shekzeer"] = { 3, 1, 70, 876 },
			["Orestis|norushen"] = { 0, 3, -13, 997 },
			["Srtwhippa|everlook"] = { 0, 3, -34, 957 },
			["Tenex|norushen"] = { 0, 3, -17, 972 },
			["Angrycubanx|shekzeer"] = { 2, 0, 6, 1105 },
			["Aoxuss|shekzeer"] = { 0, 2, -27, 767 },
			["Bláckwarrior|shekzeer"] = { 2, 0, 6, 947 },
			["Bozzclqwn|everlook"] = { 0, 2, 0, 975 },
			["Carolinaeatr|garalon"] = { 0, 2, -26, 947 },
			["Dahshi|shekzeer"] = { 0, 2, -24, 877 },
			["Nohealzffs|shekzeer"] = { 0, 2, -25, 767 },
			["Satåna|garalon"] = { 2, 0, 17, 874 },
			["Stopsheep|shekzeer"] = { 0, 2, -18, 878 },
			["Vrctx|shekzeer"] = { 2, 0, 17, 874 },
			["Dkv|garalon"] = { 0, 1, -10, 1029 },
			["Hangaku|shekzeer"] = { 1, 0, 2, 366 },
		},
	},
}

