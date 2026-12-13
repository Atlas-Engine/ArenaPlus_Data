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
	built = 1797170439,
	builtText = "2026-12-13 09:00 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Schaefchen|shekzeer"] = { 19, 3, 174, 348 },
			["Mud|garalon"] = { 17, 0, 321, 348 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Schaefchen|shekzeer"] = { 19, 3, 174, 348 },
			["Mud|garalon"] = { 17, 0, 321, 348 },
			["Soup|garalon"] = { 1, 3, 18, 469 },
			["Karnex|shekzeer"] = { 1, 1, 7, 708 },
			["Hangaku|shekzeer"] = { 1, 0, 2, 486 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Ivonsa|garalon"] = { 13, 13, -1, 904 },
			["Schaefchen|shekzeer"] = { 19, 3, 174, 348 },
			["Frannkytv|shekzeer"] = { 8, 13, 52, 911 },
			["Bozzclqwnx|shekzeer"] = { 9, 10, -45, 983 },
			["Mud|garalon"] = { 17, 0, 321, 348 },
			["Mythrugu|shekzeer"] = { 8, 9, 47, 911 },
			["ßonnießlue|shekzeer"] = { 15, 2, 37, 863 },
			["Yhwatch|shekzeer"] = { 15, 2, 45, 861 },
			["Madaurmada|shekzeer"] = { 10, 5, 19, 888 },
			["Pløgzyx|shekzeer"] = { 13, 1, 103, 800 },
			["Beastfella|garalon"] = { 5, 8, 10, 832 },
			["Dardanët|mirage-raceway"] = { 9, 4, 57, 888 },
			["Syncix|everlook"] = { 9, 4, 57, 1010 },
			["Cõmbustz|shekzeer"] = { 7, 4, 37, 922 },
			["Rainbowrider|shekzeer"] = { 7, 4, 31, 922 },
			["Karnex|shekzeer"] = { 2, 8, -73, 708 },
			["Straviouse|hoptallus"] = { 10, 0, 59, 790 },
			["Hexencheriff|garalon"] = { 5, 4, 56, 840 },
			["Keyoo|shekzeer"] = { 2, 5, -9, 866 },
			["Missisclone|shekzeer"] = { 2, 5, -21, 1068 },
			["Вполпинка|flamegor"] = { 4, 3, 11, 903 },
			["Bakomba|shekzeer"] = { 4, 2, -8, 1005 },
			["Conservé|shekzeer"] = { 1, 5, -23, 1019 },
			["Flárin|shekzeer"] = { 4, 2, -10, 1004 },
			["Kostez|shekzeer"] = { 5, 1, 27, 1094 },
			["Thaladra|shekzeer"] = { 5, 1, 50, 1095 },
			["Zabir|everlook"] = { 1, 5, -28, 1019 },
			["Brazqrx|shekzeer"] = { 3, 2, 16, 1184 },
			["Lemurians|garalon"] = { 2, 3, 9, 1173 },
			["Sondrish|shekzeer"] = { 3, 2, 14, 1174 },
			["Сенжермэн|flamegor"] = { 2, 3, 8, 1173 },
			["Alesant|shekzeer"] = { 3, 1, 46, 986 },
			["Betix|shekzeer"] = { 0, 4, -12, 1170 },
			["Commitment|shekzeer"] = { 0, 4, -40, 951 },
			["Fünfgizelp|everlook"] = { 3, 1, 57, 984 },
			["Pwaff|shekzeer"] = { 1, 3, -4, 907 },
			["Soup|garalon"] = { 1, 3, 18, 469 },
			["Tarozjebem|garalon"] = { 0, 4, -14, 888 },
			["Thepríest|mirage-raceway"] = { 3, 1, 42, 1002 },
			["Xladérz|shekzeer"] = { 3, 1, 70, 996 },
			["Orestis|norushen"] = { 0, 3, -13, 1117 },
			["Srtwhippa|everlook"] = { 0, 3, -34, 1078 },
			["Tenex|norushen"] = { 0, 3, -17, 1092 },
			["Angrycubanx|shekzeer"] = { 2, 0, 6, 1225 },
			["Aoxuss|shekzeer"] = { 0, 2, -27, 888 },
			["Bláckwarrior|shekzeer"] = { 2, 0, 6, 1068 },
			["Bozzclqwn|everlook"] = { 0, 2, 0, 1095 },
			["Carolinaeatr|garalon"] = { 0, 2, -26, 1068 },
			["Dahshi|shekzeer"] = { 0, 2, -24, 997 },
			["Nohealzffs|shekzeer"] = { 0, 2, -25, 888 },
			["Satåna|garalon"] = { 2, 0, 17, 994 },
			["Stopsheep|shekzeer"] = { 0, 2, -18, 999 },
			["Vrctx|shekzeer"] = { 2, 0, 17, 994 },
			["Dkv|garalon"] = { 0, 1, -10, 1150 },
			["Hangaku|shekzeer"] = { 1, 0, 2, 486 },
		},
	},
}

