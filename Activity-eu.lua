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
	built = 1797188443,
	builtText = "2026-12-13 02:00 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Choroba|mirage-raceway"] = { 3, 4, -5, 36 },
			["Marlk|shekzeer"] = { 4, 3, 16, 47 },
			["Derxibro|shekzeer"] = { 5, 0, 27, 50 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Marlk|shekzeer"] = { 6, 8, 8, 47 },
			["Choroba|mirage-raceway"] = { 9, 4, 46, 36 },
			["Derxibro|shekzeer"] = { 7, 1, 25, 50 },
			["Madaurmada|shekzeer"] = { 8, 0, 54, 108 },
			["Doublecheese|shekzeer"] = { 1, 6, -43, 108 },
			["Brazqrx|shekzeer"] = { 1, 5, -39, 108 },
			["Hexencheriff|garalon"] = { 0, 6, -53, 111 },
			["Tarozjebem|garalon"] = { 1, 3, -2, 81 },
			["Karnex|shekzeer"] = { 2, 1, 4, 108 },
			["Pøøks|shekzeer"] = { 0, 1, 0, 108 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Marlk|shekzeer"] = { 6, 8, 8, 47 },
			["Choroba|mirage-raceway"] = { 9, 4, 46, 36 },
			["Derxibro|shekzeer"] = { 7, 1, 25, 50 },
			["Madaurmada|shekzeer"] = { 8, 0, 54, 108 },
			["Brazqrx|shekzeer"] = { 1, 6, -48, 108 },
			["Doublecheese|shekzeer"] = { 1, 6, -43, 108 },
			["Hexencheriff|garalon"] = { 0, 6, -53, 111 },
			["Tarozjebem|garalon"] = { 1, 3, -2, 81 },
			["Karnex|shekzeer"] = { 2, 1, 4, 108 },
			["Pløgzyx|shekzeer"] = { 0, 1, -1, 220 },
			["Pøøks|shekzeer"] = { 0, 1, 0, 108 },
			["Yhwatch|shekzeer"] = { 1, 0, 1, 214 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Schaefchen|shekzeer"] = { 19, 3, 174, 648 },
			["Mud|garalon"] = { 17, 0, 321, 648 },
			["Marlk|shekzeer"] = { 6, 8, 8, 47 },
			["Choroba|mirage-raceway"] = { 9, 4, 46, 36 },
			["Derxibro|shekzeer"] = { 7, 1, 25, 50 },
			["Madaurmada|shekzeer"] = { 8, 0, 54, 108 },
			["Brazqrx|shekzeer"] = { 1, 6, -48, 108 },
			["Doublecheese|shekzeer"] = { 1, 6, -43, 108 },
			["Hexencheriff|garalon"] = { 0, 6, -53, 111 },
			["Tarozjebem|garalon"] = { 1, 3, -2, 81 },
			["Karnex|shekzeer"] = { 2, 1, 4, 108 },
			["Pløgzyx|shekzeer"] = { 0, 1, -1, 220 },
			["Pøøks|shekzeer"] = { 0, 1, 0, 108 },
			["Yhwatch|shekzeer"] = { 1, 0, 1, 214 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Madaurmada|shekzeer"] = { 18, 5, 73, 108 },
			["Schaefchen|shekzeer"] = { 19, 3, 174, 648 },
			["Ivonsa|garalon"] = { 10, 10, 11, 1204 },
			["Yhwatch|shekzeer"] = { 16, 2, 46, 214 },
			["Frannkytv|shekzeer"] = { 8, 9, 63, 1211 },
			["Mud|garalon"] = { 17, 0, 321, 648 },
			["Mythrugu|shekzeer"] = { 8, 9, 47, 1211 },
			["ßonnießlue|shekzeer"] = { 15, 2, 37, 1163 },
			["Hexencheriff|garalon"] = { 5, 10, 3, 111 },
			["Pløgzyx|shekzeer"] = { 13, 2, 102, 220 },
			["Marlk|shekzeer"] = { 6, 8, 8, 47 },
			["Beastfella|garalon"] = { 5, 8, 10, 1132 },
			["Bozzclqwnx|shekzeer"] = { 6, 7, -27, 1283 },
			["Choroba|mirage-raceway"] = { 9, 4, 46, 36 },
			["Dardanët|mirage-raceway"] = { 9, 4, 57, 1188 },
			["Karnex|shekzeer"] = { 4, 9, -69, 108 },
			["Syncix|everlook"] = { 9, 4, 57, 1310 },
			["Cõmbustz|shekzeer"] = { 7, 4, 37, 1222 },
			["Rainbowrider|shekzeer"] = { 7, 4, 31, 1222 },
			["Straviouse|hoptallus"] = { 10, 0, 59, 1090 },
			["Derxibro|shekzeer"] = { 7, 1, 25, 50 },
			["Tarozjebem|garalon"] = { 1, 7, -16, 81 },
			["Brazqrx|shekzeer"] = { 1, 6, -48, 108 },
			["Doublecheese|shekzeer"] = { 1, 6, -43, 108 },
			["Keyoo|shekzeer"] = { 2, 5, -9, 1166 },
			["Missisclone|shekzeer"] = { 2, 5, -21, 1368 },
			["Вполпинка|flamegor"] = { 4, 3, 11, 1203 },
			["Conservé|shekzeer"] = { 1, 5, -23, 1319 },
			["Kostez|shekzeer"] = { 5, 1, 27, 1394 },
			["Thaladra|shekzeer"] = { 5, 1, 50, 1395 },
			["Zabir|everlook"] = { 1, 5, -28, 1319 },
			["Alesant|shekzeer"] = { 3, 1, 46, 1286 },
			["Bakomba|shekzeer"] = { 2, 2, -16, 1305 },
			["Commitment|shekzeer"] = { 0, 4, -40, 1251 },
			["Flárin|shekzeer"] = { 2, 2, -18, 1304 },
			["Fünfgizelp|everlook"] = { 3, 1, 57, 1284 },
			["Pwaff|shekzeer"] = { 1, 3, -4, 1207 },
			["Soup|garalon"] = { 1, 3, 18, 769 },
			["Thepríest|mirage-raceway"] = { 3, 1, 42, 1302 },
			["Xladérz|shekzeer"] = { 3, 1, 70, 1296 },
			["Orestis|norushen"] = { 0, 3, -13, 1417 },
			["Srtwhippa|everlook"] = { 0, 3, -34, 1378 },
			["Tenex|norushen"] = { 0, 3, -17, 1392 },
			["Aoxuss|shekzeer"] = { 0, 2, -27, 1188 },
			["Bláckwarrior|shekzeer"] = { 2, 0, 6, 1368 },
			["Bozzclqwn|everlook"] = { 0, 2, 0, 1395 },
			["Carolinaeatr|garalon"] = { 0, 2, -26, 1368 },
			["Dahshi|shekzeer"] = { 0, 2, -24, 1297 },
			["Nohealzffs|shekzeer"] = { 0, 2, -25, 1188 },
			["Satåna|garalon"] = { 2, 0, 17, 1294 },
			["Stopsheep|shekzeer"] = { 0, 2, -18, 1299 },
			["Vrctx|shekzeer"] = { 2, 0, 17, 1294 },
			["Hangaku|shekzeer"] = { 1, 0, 2, 786 },
			["Pøøks|shekzeer"] = { 0, 1, 0, 108 },
		},
	},
}

