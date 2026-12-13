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
	built = 1797184826,
	builtText = "2026-12-13 01:00 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Madaurmada|shekzeer"] = { 8, 0, 54, 47 },
			["Doublecheese|shekzeer"] = { 1, 6, -43, 47 },
			["Marlk|shekzeer"] = { 2, 5, -8, 47 },
			["Choroba|mirage-raceway"] = { 6, 0, 51, 47 },
			["Hexencheriff|garalon"] = { 0, 6, -53, 51 },
			["Brazqrx|shekzeer"] = { 1, 3, -22, 47 },
			["Tarozjebem|garalon"] = { 1, 3, -2, 21 },
			["Karnex|shekzeer"] = { 2, 1, 4, 47 },
			["Pøøks|shekzeer"] = { 0, 1, 0, 47 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Madaurmada|shekzeer"] = { 8, 0, 54, 47 },
			["Brazqrx|shekzeer"] = { 1, 6, -48, 47 },
			["Doublecheese|shekzeer"] = { 1, 6, -43, 47 },
			["Marlk|shekzeer"] = { 2, 5, -8, 47 },
			["Choroba|mirage-raceway"] = { 6, 0, 51, 47 },
			["Hexencheriff|garalon"] = { 0, 6, -53, 51 },
			["Tarozjebem|garalon"] = { 1, 3, -2, 21 },
			["Derxibro|shekzeer"] = { 2, 1, -2, 90 },
			["Karnex|shekzeer"] = { 2, 1, 4, 47 },
			["Pløgzyx|shekzeer"] = { 0, 1, -1, 160 },
			["Pøøks|shekzeer"] = { 0, 1, 0, 47 },
			["Yhwatch|shekzeer"] = { 1, 0, 1, 154 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Madaurmada|shekzeer"] = { 8, 0, 54, 47 },
			["Brazqrx|shekzeer"] = { 1, 6, -48, 47 },
			["Doublecheese|shekzeer"] = { 1, 6, -43, 47 },
			["Marlk|shekzeer"] = { 2, 5, -8, 47 },
			["Choroba|mirage-raceway"] = { 6, 0, 51, 47 },
			["Hexencheriff|garalon"] = { 0, 6, -53, 51 },
			["Tarozjebem|garalon"] = { 1, 3, -2, 21 },
			["Derxibro|shekzeer"] = { 2, 1, -2, 90 },
			["Karnex|shekzeer"] = { 2, 1, 4, 47 },
			["Pløgzyx|shekzeer"] = { 0, 1, -1, 160 },
			["Pøøks|shekzeer"] = { 0, 1, 0, 47 },
			["Yhwatch|shekzeer"] = { 1, 0, 1, 154 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Schaefchen|shekzeer"] = { 19, 3, 174, 587 },
			["Mud|garalon"] = { 17, 0, 321, 587 },
			["Madaurmada|shekzeer"] = { 8, 0, 54, 47 },
			["Brazqrx|shekzeer"] = { 1, 6, -48, 47 },
			["Doublecheese|shekzeer"] = { 1, 6, -43, 47 },
			["Marlk|shekzeer"] = { 2, 5, -8, 47 },
			["Choroba|mirage-raceway"] = { 6, 0, 51, 47 },
			["Hexencheriff|garalon"] = { 0, 6, -53, 51 },
			["Soup|garalon"] = { 1, 3, 18, 708 },
			["Tarozjebem|garalon"] = { 1, 3, -2, 21 },
			["Derxibro|shekzeer"] = { 2, 1, -2, 90 },
			["Karnex|shekzeer"] = { 2, 1, 4, 47 },
			["Pløgzyx|shekzeer"] = { 0, 1, -1, 160 },
			["Pøøks|shekzeer"] = { 0, 1, 0, 47 },
			["Yhwatch|shekzeer"] = { 1, 0, 1, 154 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Ivonsa|garalon"] = { 13, 13, -1, 1144 },
			["Madaurmada|shekzeer"] = { 18, 5, 73, 47 },
			["Schaefchen|shekzeer"] = { 19, 3, 174, 587 },
			["Bozzclqwnx|shekzeer"] = { 9, 10, -45, 1223 },
			["Yhwatch|shekzeer"] = { 16, 2, 46, 154 },
			["Frannkytv|shekzeer"] = { 8, 9, 63, 1151 },
			["Mud|garalon"] = { 17, 0, 321, 587 },
			["Mythrugu|shekzeer"] = { 8, 9, 47, 1151 },
			["ßonnießlue|shekzeer"] = { 15, 2, 37, 1103 },
			["Hexencheriff|garalon"] = { 5, 10, 3, 51 },
			["Pløgzyx|shekzeer"] = { 13, 2, 102, 160 },
			["Beastfella|garalon"] = { 5, 8, 10, 1072 },
			["Dardanët|mirage-raceway"] = { 9, 4, 57, 1127 },
			["Karnex|shekzeer"] = { 4, 9, -69, 47 },
			["Syncix|everlook"] = { 9, 4, 57, 1250 },
			["Brazqrx|shekzeer"] = { 4, 8, -32, 47 },
			["Cõmbustz|shekzeer"] = { 7, 4, 37, 1162 },
			["Rainbowrider|shekzeer"] = { 7, 4, 31, 1162 },
			["Straviouse|hoptallus"] = { 10, 0, 59, 1030 },
			["Tarozjebem|garalon"] = { 1, 7, -16, 21 },
			["Doublecheese|shekzeer"] = { 1, 6, -43, 47 },
			["Keyoo|shekzeer"] = { 2, 5, -9, 1106 },
			["Marlk|shekzeer"] = { 2, 5, -8, 47 },
			["Missisclone|shekzeer"] = { 2, 5, -21, 1307 },
			["Вполпинка|flamegor"] = { 4, 3, 11, 1143 },
			["Bakomba|shekzeer"] = { 4, 2, -8, 1244 },
			["Choroba|mirage-raceway"] = { 6, 0, 51, 47 },
			["Conservé|shekzeer"] = { 1, 5, -23, 1258 },
			["Flárin|shekzeer"] = { 4, 2, -10, 1243 },
			["Kostez|shekzeer"] = { 5, 1, 27, 1334 },
			["Thaladra|shekzeer"] = { 5, 1, 50, 1335 },
			["Zabir|everlook"] = { 1, 5, -28, 1259 },
			["Lemurians|garalon"] = { 2, 3, 9, 1412 },
			["Sondrish|shekzeer"] = { 3, 2, 14, 1414 },
			["Сенжермэн|flamegor"] = { 2, 3, 8, 1413 },
			["Alesant|shekzeer"] = { 3, 1, 46, 1226 },
			["Betix|shekzeer"] = { 0, 4, -12, 1410 },
			["Commitment|shekzeer"] = { 0, 4, -40, 1190 },
			["Fünfgizelp|everlook"] = { 3, 1, 57, 1223 },
			["Pwaff|shekzeer"] = { 1, 3, -4, 1147 },
			["Soup|garalon"] = { 1, 3, 18, 708 },
			["Thepríest|mirage-raceway"] = { 3, 1, 42, 1242 },
			["Xladérz|shekzeer"] = { 3, 1, 70, 1236 },
			["Derxibro|shekzeer"] = { 2, 1, -2, 90 },
			["Orestis|norushen"] = { 0, 3, -13, 1357 },
			["Srtwhippa|everlook"] = { 0, 3, -34, 1317 },
			["Tenex|norushen"] = { 0, 3, -17, 1332 },
			["Aoxuss|shekzeer"] = { 0, 2, -27, 1127 },
			["Bláckwarrior|shekzeer"] = { 2, 0, 6, 1307 },
			["Bozzclqwn|everlook"] = { 0, 2, 0, 1335 },
			["Carolinaeatr|garalon"] = { 0, 2, -26, 1307 },
			["Dahshi|shekzeer"] = { 0, 2, -24, 1237 },
			["Nohealzffs|shekzeer"] = { 0, 2, -25, 1127 },
			["Satåna|garalon"] = { 2, 0, 17, 1234 },
			["Stopsheep|shekzeer"] = { 0, 2, -18, 1238 },
			["Vrctx|shekzeer"] = { 2, 0, 17, 1234 },
			["Dkv|garalon"] = { 0, 1, -10, 1389 },
			["Hangaku|shekzeer"] = { 1, 0, 2, 726 },
			["Pøøks|shekzeer"] = { 0, 1, 0, 47 },
		},
	},
}

