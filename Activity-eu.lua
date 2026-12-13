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
	built = 1797177637,
	builtText = "2026-12-13 11:00 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Brazqrx|shekzeer"] = { 0, 1, -9, 13 },
			["Pløgzyx|shekzeer"] = { 0, 1, -1, 40 },
			["Yhwatch|shekzeer"] = { 1, 0, 1, 34 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Brazqrx|shekzeer"] = { 0, 1, -9, 13 },
			["Pløgzyx|shekzeer"] = { 0, 1, -1, 40 },
			["Yhwatch|shekzeer"] = { 1, 0, 1, 34 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Brazqrx|shekzeer"] = { 0, 1, -9, 13 },
			["Pløgzyx|shekzeer"] = { 0, 1, -1, 40 },
			["Yhwatch|shekzeer"] = { 1, 0, 1, 34 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Schaefchen|shekzeer"] = { 19, 3, 174, 468 },
			["Mud|garalon"] = { 17, 0, 321, 468 },
			["Soup|garalon"] = { 1, 3, 18, 589 },
			["Brazqrx|shekzeer"] = { 0, 1, -9, 13 },
			["Hangaku|shekzeer"] = { 1, 0, 2, 606 },
			["Pløgzyx|shekzeer"] = { 0, 1, -1, 40 },
			["Yhwatch|shekzeer"] = { 1, 0, 1, 34 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Ivonsa|garalon"] = { 13, 13, -1, 1024 },
			["Schaefchen|shekzeer"] = { 19, 3, 174, 468 },
			["Frannkytv|shekzeer"] = { 8, 13, 52, 1031 },
			["Bozzclqwnx|shekzeer"] = { 9, 10, -45, 1103 },
			["Yhwatch|shekzeer"] = { 16, 2, 46, 34 },
			["Mud|garalon"] = { 17, 0, 321, 468 },
			["Mythrugu|shekzeer"] = { 8, 9, 47, 1031 },
			["ßonnießlue|shekzeer"] = { 15, 2, 37, 983 },
			["Madaurmada|shekzeer"] = { 10, 5, 19, 1008 },
			["Pløgzyx|shekzeer"] = { 13, 2, 102, 40 },
			["Beastfella|garalon"] = { 5, 8, 10, 952 },
			["Dardanët|mirage-raceway"] = { 9, 4, 57, 1008 },
			["Syncix|everlook"] = { 9, 4, 57, 1130 },
			["Cõmbustz|shekzeer"] = { 7, 4, 37, 1042 },
			["Rainbowrider|shekzeer"] = { 7, 4, 31, 1042 },
			["Karnex|shekzeer"] = { 2, 8, -73, 828 },
			["Straviouse|hoptallus"] = { 10, 0, 59, 910 },
			["Hexencheriff|garalon"] = { 5, 4, 56, 960 },
			["Keyoo|shekzeer"] = { 2, 5, -9, 986 },
			["Missisclone|shekzeer"] = { 2, 5, -21, 1188 },
			["Вполпинка|flamegor"] = { 4, 3, 11, 1023 },
			["Bakomba|shekzeer"] = { 4, 2, -8, 1125 },
			["Brazqrx|shekzeer"] = { 3, 3, 7, 13 },
			["Conservé|shekzeer"] = { 1, 5, -23, 1139 },
			["Flárin|shekzeer"] = { 4, 2, -10, 1123 },
			["Kostez|shekzeer"] = { 5, 1, 27, 1214 },
			["Thaladra|shekzeer"] = { 5, 1, 50, 1215 },
			["Zabir|everlook"] = { 1, 5, -28, 1139 },
			["Lemurians|garalon"] = { 2, 3, 9, 1293 },
			["Sondrish|shekzeer"] = { 3, 2, 14, 1294 },
			["Сенжермэн|flamegor"] = { 2, 3, 8, 1293 },
			["Alesant|shekzeer"] = { 3, 1, 46, 1106 },
			["Betix|shekzeer"] = { 0, 4, -12, 1290 },
			["Commitment|shekzeer"] = { 0, 4, -40, 1070 },
			["Fünfgizelp|everlook"] = { 3, 1, 57, 1104 },
			["Pwaff|shekzeer"] = { 1, 3, -4, 1027 },
			["Soup|garalon"] = { 1, 3, 18, 589 },
			["Tarozjebem|garalon"] = { 0, 4, -14, 1008 },
			["Thepríest|mirage-raceway"] = { 3, 1, 42, 1122 },
			["Xladérz|shekzeer"] = { 3, 1, 70, 1116 },
			["Orestis|norushen"] = { 0, 3, -13, 1237 },
			["Srtwhippa|everlook"] = { 0, 3, -34, 1198 },
			["Tenex|norushen"] = { 0, 3, -17, 1212 },
			["Angrycubanx|shekzeer"] = { 2, 0, 6, 1345 },
			["Aoxuss|shekzeer"] = { 0, 2, -27, 1008 },
			["Bláckwarrior|shekzeer"] = { 2, 0, 6, 1188 },
			["Bozzclqwn|everlook"] = { 0, 2, 0, 1215 },
			["Carolinaeatr|garalon"] = { 0, 2, -26, 1188 },
			["Dahshi|shekzeer"] = { 0, 2, -24, 1117 },
			["Nohealzffs|shekzeer"] = { 0, 2, -25, 1008 },
			["Satåna|garalon"] = { 2, 0, 17, 1114 },
			["Stopsheep|shekzeer"] = { 0, 2, -18, 1119 },
			["Vrctx|shekzeer"] = { 2, 0, 17, 1114 },
			["Dkv|garalon"] = { 0, 1, -10, 1269 },
			["Hangaku|shekzeer"] = { 1, 0, 2, 606 },
		},
	},
}

