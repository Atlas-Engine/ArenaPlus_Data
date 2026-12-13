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
	built = 1797192028,
	builtText = "2026-12-13 03:00 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Huanita|shekzeer"] = { 3, 11, -59, 58 },
			["Tackiella|shekzeer"] = { 3, 11, -59, 58 },
			["Marlk|shekzeer"] = { 1, 5, -32, 42 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Marlk|shekzeer"] = { 7, 13, -24, 42 },
			["Huanita|shekzeer"] = { 3, 11, -59, 58 },
			["Tackiella|shekzeer"] = { 3, 11, -59, 58 },
			["Choroba|mirage-raceway"] = { 9, 4, 46, 96 },
			["Madaurmada|shekzeer"] = { 8, 0, 54, 167 },
			["Doublecheese|shekzeer"] = { 1, 6, -43, 167 },
			["Hexencheriff|garalon"] = { 0, 6, -53, 171 },
			["Derxibro|shekzeer"] = { 5, 0, 27, 110 },
			["Brazqrx|shekzeer"] = { 1, 3, -22, 167 },
			["Tarozjebem|garalon"] = { 1, 3, -2, 141 },
			["Karnex|shekzeer"] = { 2, 1, 4, 167 },
			["Pøøks|shekzeer"] = { 0, 1, 0, 167 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Marlk|shekzeer"] = { 7, 13, -24, 42 },
			["Huanita|shekzeer"] = { 3, 11, -59, 58 },
			["Tackiella|shekzeer"] = { 3, 11, -59, 58 },
			["Choroba|mirage-raceway"] = { 9, 4, 46, 96 },
			["Derxibro|shekzeer"] = { 7, 1, 25, 110 },
			["Madaurmada|shekzeer"] = { 8, 0, 54, 167 },
			["Brazqrx|shekzeer"] = { 1, 6, -48, 167 },
			["Doublecheese|shekzeer"] = { 1, 6, -43, 167 },
			["Hexencheriff|garalon"] = { 0, 6, -53, 171 },
			["Tarozjebem|garalon"] = { 1, 3, -2, 141 },
			["Karnex|shekzeer"] = { 2, 1, 4, 167 },
			["Pløgzyx|shekzeer"] = { 0, 1, -1, 280 },
			["Pøøks|shekzeer"] = { 0, 1, 0, 167 },
			["Yhwatch|shekzeer"] = { 1, 0, 1, 274 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Schaefchen|shekzeer"] = { 19, 3, 174, 707 },
			["Marlk|shekzeer"] = { 7, 13, -24, 42 },
			["Mud|garalon"] = { 17, 0, 321, 707 },
			["Huanita|shekzeer"] = { 3, 11, -59, 58 },
			["Tackiella|shekzeer"] = { 3, 11, -59, 58 },
			["Choroba|mirage-raceway"] = { 9, 4, 46, 96 },
			["Derxibro|shekzeer"] = { 7, 1, 25, 110 },
			["Madaurmada|shekzeer"] = { 8, 0, 54, 167 },
			["Brazqrx|shekzeer"] = { 1, 6, -48, 167 },
			["Doublecheese|shekzeer"] = { 1, 6, -43, 167 },
			["Hexencheriff|garalon"] = { 0, 6, -53, 171 },
			["Tarozjebem|garalon"] = { 1, 3, -2, 141 },
			["Karnex|shekzeer"] = { 2, 1, 4, 167 },
			["Pløgzyx|shekzeer"] = { 0, 1, -1, 280 },
			["Pøøks|shekzeer"] = { 0, 1, 0, 167 },
			["Yhwatch|shekzeer"] = { 1, 0, 1, 274 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Madaurmada|shekzeer"] = { 18, 5, 73, 167 },
			["Schaefchen|shekzeer"] = { 19, 3, 174, 707 },
			["Marlk|shekzeer"] = { 7, 13, -24, 42 },
			["Frannkytv|shekzeer"] = { 8, 9, 63, 1271 },
			["Ivonsa|garalon"] = { 9, 8, 21, 1264 },
			["Mud|garalon"] = { 17, 0, 321, 707 },
			["Mythrugu|shekzeer"] = { 8, 9, 47, 1271 },
			["Yhwatch|shekzeer"] = { 15, 2, 39, 274 },
			["ßonnießlue|shekzeer"] = { 14, 2, 31, 1223 },
			["Hexencheriff|garalon"] = { 5, 10, 3, 171 },
			["Pløgzyx|shekzeer"] = { 13, 2, 102, 280 },
			["Huanita|shekzeer"] = { 3, 11, -59, 58 },
			["Tackiella|shekzeer"] = { 3, 11, -59, 58 },
			["Beastfella|garalon"] = { 5, 8, 10, 1192 },
			["Choroba|mirage-raceway"] = { 9, 4, 46, 96 },
			["Dardanët|mirage-raceway"] = { 9, 4, 57, 1247 },
			["Karnex|shekzeer"] = { 4, 9, -69, 167 },
			["Syncix|everlook"] = { 9, 4, 57, 1370 },
			["Cõmbustz|shekzeer"] = { 7, 4, 37, 1282 },
			["Rainbowrider|shekzeer"] = { 7, 4, 31, 1282 },
			["Bozzclqwnx|shekzeer"] = { 5, 5, -15, 1343 },
			["Straviouse|hoptallus"] = { 10, 0, 59, 1150 },
			["Derxibro|shekzeer"] = { 7, 1, 25, 110 },
			["Tarozjebem|garalon"] = { 1, 7, -16, 141 },
			["Brazqrx|shekzeer"] = { 1, 6, -48, 167 },
			["Doublecheese|shekzeer"] = { 1, 6, -43, 167 },
			["Keyoo|shekzeer"] = { 2, 5, -9, 1226 },
			["Missisclone|shekzeer"] = { 2, 5, -21, 1427 },
			["Вполпинка|flamegor"] = { 4, 3, 11, 1263 },
			["Conservé|shekzeer"] = { 1, 5, -23, 1378 },
			["Zabir|everlook"] = { 1, 5, -28, 1379 },
			["Alesant|shekzeer"] = { 3, 1, 46, 1346 },
			["Bakomba|shekzeer"] = { 2, 2, -16, 1364 },
			["Commitment|shekzeer"] = { 0, 4, -40, 1310 },
			["Flárin|shekzeer"] = { 2, 2, -18, 1363 },
			["Fünfgizelp|everlook"] = { 3, 1, 57, 1344 },
			["Pwaff|shekzeer"] = { 1, 3, -4, 1267 },
			["Soup|garalon"] = { 1, 3, 18, 828 },
			["Thepríest|mirage-raceway"] = { 3, 1, 42, 1362 },
			["Xladérz|shekzeer"] = { 3, 1, 70, 1356 },
			["Srtwhippa|everlook"] = { 0, 3, -34, 1438 },
			["Aoxuss|shekzeer"] = { 0, 2, -27, 1247 },
			["Bláckwarrior|shekzeer"] = { 2, 0, 6, 1427 },
			["Carolinaeatr|garalon"] = { 0, 2, -26, 1427 },
			["Dahshi|shekzeer"] = { 0, 2, -24, 1357 },
			["Nohealzffs|shekzeer"] = { 0, 2, -25, 1247 },
			["Satåna|garalon"] = { 2, 0, 17, 1354 },
			["Stopsheep|shekzeer"] = { 0, 2, -18, 1358 },
			["Vrctx|shekzeer"] = { 2, 0, 17, 1354 },
			["Hangaku|shekzeer"] = { 1, 0, 2, 846 },
			["Pøøks|shekzeer"] = { 0, 1, 0, 167 },
		},
	},
}

