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
	built = 1797181228,
	builtText = "2026-12-13 12:00 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Derxibro|shekzeer"] = { 2, 1, -2, 30 },
			["Brazqrx|shekzeer"] = { 0, 2, -17, 56 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Brazqrx|shekzeer"] = { 0, 3, -26, 56 },
			["Derxibro|shekzeer"] = { 2, 1, -2, 30 },
			["Pløgzyx|shekzeer"] = { 0, 1, -1, 100 },
			["Yhwatch|shekzeer"] = { 1, 0, 1, 94 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Brazqrx|shekzeer"] = { 0, 3, -26, 56 },
			["Derxibro|shekzeer"] = { 2, 1, -2, 30 },
			["Pløgzyx|shekzeer"] = { 0, 1, -1, 100 },
			["Yhwatch|shekzeer"] = { 1, 0, 1, 94 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Schaefchen|shekzeer"] = { 19, 3, 174, 527 },
			["Mud|garalon"] = { 17, 0, 321, 527 },
			["Soup|garalon"] = { 1, 3, 18, 648 },
			["Brazqrx|shekzeer"] = { 0, 3, -26, 56 },
			["Derxibro|shekzeer"] = { 2, 1, -2, 30 },
			["Hangaku|shekzeer"] = { 1, 0, 2, 666 },
			["Pløgzyx|shekzeer"] = { 0, 1, -1, 100 },
			["Yhwatch|shekzeer"] = { 1, 0, 1, 94 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Ivonsa|garalon"] = { 13, 13, -1, 1084 },
			["Schaefchen|shekzeer"] = { 19, 3, 174, 527 },
			["Frannkytv|shekzeer"] = { 8, 13, 52, 1091 },
			["Bozzclqwnx|shekzeer"] = { 9, 10, -45, 1163 },
			["Yhwatch|shekzeer"] = { 16, 2, 46, 94 },
			["Mud|garalon"] = { 17, 0, 321, 527 },
			["Mythrugu|shekzeer"] = { 8, 9, 47, 1091 },
			["ßonnießlue|shekzeer"] = { 15, 2, 37, 1043 },
			["Madaurmada|shekzeer"] = { 10, 5, 19, 1067 },
			["Pløgzyx|shekzeer"] = { 13, 2, 102, 100 },
			["Beastfella|garalon"] = { 5, 8, 10, 1012 },
			["Dardanët|mirage-raceway"] = { 9, 4, 57, 1067 },
			["Syncix|everlook"] = { 9, 4, 57, 1190 },
			["Cõmbustz|shekzeer"] = { 7, 4, 37, 1102 },
			["Rainbowrider|shekzeer"] = { 7, 4, 31, 1102 },
			["Karnex|shekzeer"] = { 2, 8, -73, 887 },
			["Straviouse|hoptallus"] = { 10, 0, 59, 970 },
			["Hexencheriff|garalon"] = { 5, 4, 56, 1020 },
			["Brazqrx|shekzeer"] = { 3, 5, -10, 56 },
			["Keyoo|shekzeer"] = { 2, 5, -9, 1046 },
			["Missisclone|shekzeer"] = { 2, 5, -21, 1247 },
			["Вполпинка|flamegor"] = { 4, 3, 11, 1083 },
			["Bakomba|shekzeer"] = { 4, 2, -8, 1184 },
			["Conservé|shekzeer"] = { 1, 5, -23, 1198 },
			["Flárin|shekzeer"] = { 4, 2, -10, 1183 },
			["Kostez|shekzeer"] = { 5, 1, 27, 1274 },
			["Thaladra|shekzeer"] = { 5, 1, 50, 1275 },
			["Zabir|everlook"] = { 1, 5, -28, 1199 },
			["Lemurians|garalon"] = { 2, 3, 9, 1353 },
			["Sondrish|shekzeer"] = { 3, 2, 14, 1354 },
			["Сенжермэн|flamegor"] = { 2, 3, 8, 1353 },
			["Alesant|shekzeer"] = { 3, 1, 46, 1166 },
			["Betix|shekzeer"] = { 0, 4, -12, 1350 },
			["Commitment|shekzeer"] = { 0, 4, -40, 1130 },
			["Fünfgizelp|everlook"] = { 3, 1, 57, 1164 },
			["Pwaff|shekzeer"] = { 1, 3, -4, 1087 },
			["Soup|garalon"] = { 1, 3, 18, 648 },
			["Tarozjebem|garalon"] = { 0, 4, -14, 1067 },
			["Thepríest|mirage-raceway"] = { 3, 1, 42, 1182 },
			["Xladérz|shekzeer"] = { 3, 1, 70, 1176 },
			["Derxibro|shekzeer"] = { 2, 1, -2, 30 },
			["Orestis|norushen"] = { 0, 3, -13, 1297 },
			["Srtwhippa|everlook"] = { 0, 3, -34, 1258 },
			["Tenex|norushen"] = { 0, 3, -17, 1272 },
			["Angrycubanx|shekzeer"] = { 2, 0, 6, 1405 },
			["Aoxuss|shekzeer"] = { 0, 2, -27, 1067 },
			["Bláckwarrior|shekzeer"] = { 2, 0, 6, 1247 },
			["Bozzclqwn|everlook"] = { 0, 2, 0, 1275 },
			["Carolinaeatr|garalon"] = { 0, 2, -26, 1247 },
			["Dahshi|shekzeer"] = { 0, 2, -24, 1177 },
			["Nohealzffs|shekzeer"] = { 0, 2, -25, 1067 },
			["Satåna|garalon"] = { 2, 0, 17, 1174 },
			["Stopsheep|shekzeer"] = { 0, 2, -18, 1178 },
			["Vrctx|shekzeer"] = { 2, 0, 17, 1174 },
			["Dkv|garalon"] = { 0, 1, -10, 1329 },
			["Hangaku|shekzeer"] = { 1, 0, 2, 666 },
		},
	},
}

