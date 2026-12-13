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
	built = 1797174024,
	builtText = "2026-12-13 10:00 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Schaefchen|shekzeer"] = { 19, 3, 174, 407 },
			["Mud|garalon"] = { 17, 0, 321, 407 },
			["Soup|garalon"] = { 1, 3, 18, 528 },
			["Hangaku|shekzeer"] = { 1, 0, 2, 546 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Ivonsa|garalon"] = { 13, 13, -1, 964 },
			["Schaefchen|shekzeer"] = { 19, 3, 174, 407 },
			["Frannkytv|shekzeer"] = { 8, 13, 52, 971 },
			["Bozzclqwnx|shekzeer"] = { 9, 10, -45, 1042 },
			["Mud|garalon"] = { 17, 0, 321, 407 },
			["Mythrugu|shekzeer"] = { 8, 9, 47, 971 },
			["ßonnießlue|shekzeer"] = { 15, 2, 37, 923 },
			["Yhwatch|shekzeer"] = { 15, 2, 45, 921 },
			["Madaurmada|shekzeer"] = { 10, 5, 19, 947 },
			["Pløgzyx|shekzeer"] = { 13, 1, 103, 860 },
			["Beastfella|garalon"] = { 5, 8, 10, 892 },
			["Dardanët|mirage-raceway"] = { 9, 4, 57, 947 },
			["Syncix|everlook"] = { 9, 4, 57, 1070 },
			["Cõmbustz|shekzeer"] = { 7, 4, 37, 982 },
			["Rainbowrider|shekzeer"] = { 7, 4, 31, 982 },
			["Karnex|shekzeer"] = { 2, 8, -73, 767 },
			["Straviouse|hoptallus"] = { 10, 0, 59, 850 },
			["Hexencheriff|garalon"] = { 5, 4, 56, 900 },
			["Keyoo|shekzeer"] = { 2, 5, -9, 926 },
			["Missisclone|shekzeer"] = { 2, 5, -21, 1127 },
			["Вполпинка|flamegor"] = { 4, 3, 11, 963 },
			["Bakomba|shekzeer"] = { 4, 2, -8, 1064 },
			["Conservé|shekzeer"] = { 1, 5, -23, 1078 },
			["Flárin|shekzeer"] = { 4, 2, -10, 1063 },
			["Kostez|shekzeer"] = { 5, 1, 27, 1154 },
			["Thaladra|shekzeer"] = { 5, 1, 50, 1155 },
			["Zabir|everlook"] = { 1, 5, -28, 1079 },
			["Brazqrx|shekzeer"] = { 3, 2, 16, 1244 },
			["Lemurians|garalon"] = { 2, 3, 9, 1232 },
			["Sondrish|shekzeer"] = { 3, 2, 14, 1234 },
			["Сенжермэн|flamegor"] = { 2, 3, 8, 1232 },
			["Alesant|shekzeer"] = { 3, 1, 46, 1046 },
			["Betix|shekzeer"] = { 0, 4, -12, 1230 },
			["Commitment|shekzeer"] = { 0, 4, -40, 1010 },
			["Fünfgizelp|everlook"] = { 3, 1, 57, 1043 },
			["Pwaff|shekzeer"] = { 1, 3, -4, 967 },
			["Soup|garalon"] = { 1, 3, 18, 528 },
			["Tarozjebem|garalon"] = { 0, 4, -14, 947 },
			["Thepríest|mirage-raceway"] = { 3, 1, 42, 1062 },
			["Xladérz|shekzeer"] = { 3, 1, 70, 1056 },
			["Orestis|norushen"] = { 0, 3, -13, 1177 },
			["Srtwhippa|everlook"] = { 0, 3, -34, 1137 },
			["Tenex|norushen"] = { 0, 3, -17, 1152 },
			["Angrycubanx|shekzeer"] = { 2, 0, 6, 1285 },
			["Aoxuss|shekzeer"] = { 0, 2, -27, 947 },
			["Bláckwarrior|shekzeer"] = { 2, 0, 6, 1127 },
			["Bozzclqwn|everlook"] = { 0, 2, 0, 1155 },
			["Carolinaeatr|garalon"] = { 0, 2, -26, 1127 },
			["Dahshi|shekzeer"] = { 0, 2, -24, 1057 },
			["Nohealzffs|shekzeer"] = { 0, 2, -25, 947 },
			["Satåna|garalon"] = { 2, 0, 17, 1054 },
			["Stopsheep|shekzeer"] = { 0, 2, -18, 1058 },
			["Vrctx|shekzeer"] = { 2, 0, 17, 1054 },
			["Dkv|garalon"] = { 0, 1, -10, 1209 },
			["Hangaku|shekzeer"] = { 1, 0, 2, 546 },
		},
	},
}

