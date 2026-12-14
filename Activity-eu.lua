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
	built = 1797278423,
	builtText = "2026-12-14 03:00 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Betix|shekzeer"] = { 0, 9, -43, 52 },
			["Rodnichek|shekzeer"] = { 0, 9, -38, 26 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Betix|shekzeer"] = { 1, 12, -33, 52 },
			["Rodnichek|shekzeer"] = { 1, 12, -30, 26 },
			["Ivonsa|garalon"] = { 3, 2, 9, 85 },
			["Wheelkick|shekzeer"] = { 4, 0, 4, 116 },
			["Abdiwallahi|shekzeer"] = { 2, 0, 12, 167 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Betix|shekzeer"] = { 1, 12, -33, 52 },
			["Rodnichek|shekzeer"] = { 1, 12, -30, 26 },
			["Ivonsa|garalon"] = { 3, 2, 9, 85 },
			["Brazqrx|shekzeer"] = { 3, 1, 0, 236 },
			["Wheelkick|shekzeer"] = { 4, 0, 4, 116 },
			["Abdiwallahi|shekzeer"] = { 2, 0, 12, 167 },
			["Madaurmada|shekzeer"] = { 2, 0, 8, 347 },
			["Marlk|shekzeer"] = { 1, 1, -7, 224 },
			["Mistone|shekzeer"] = { 0, 2, 0, 347 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Betix|shekzeer"] = { 1, 12, -33, 52 },
			["Rodnichek|shekzeer"] = { 1, 12, -30, 26 },
			["Ivonsa|garalon"] = { 3, 2, 9, 85 },
			["Brazqrx|shekzeer"] = { 3, 1, 0, 236 },
			["Wheelkick|shekzeer"] = { 4, 0, 4, 116 },
			["Abdiwallahi|shekzeer"] = { 2, 0, 12, 167 },
			["Madaurmada|shekzeer"] = { 2, 0, 8, 347 },
			["Marlk|shekzeer"] = { 1, 1, -7, 224 },
			["Mistone|shekzeer"] = { 0, 2, 0, 347 },
			["Mosskobold|shekzeer"] = { 0, 2, 0, 461 },
			["Yhwatch|shekzeer"] = { 2, 0, 6, 455 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Madaurmada|shekzeer"] = { 21, 11, 34, 347 },
			["Brazqrx|shekzeer"] = { 20, 8, 77, 236 },
			["Doublecheese|shekzeer"] = { 13, 7, 48, 1389 },
			["Jakamaestro|shekzeer"] = { 10, 9, -29, 1150 },
			["Betix|shekzeer"] = { 1, 12, -33, 52 },
			["Rodnichek|shekzeer"] = { 1, 12, -30, 26 },
			["Ròèls|shekzeer"] = { 7, 6, 27, 1201 },
			["Cavitonnee|everlook"] = { 9, 2, 22, 1362 },
			["Fiftyzen|everlook"] = { 9, 2, 21, 1363 },
			["Mythrugun|garalon"] = { 3, 8, -31, 1327 },
			["Tsukuyommi|garalon"] = { 3, 8, -31, 1322 },
			["Cõmbustz|shekzeer"] = { 3, 7, -21, 1405 },
			["Rainbowrider|shekzeer"] = { 3, 7, -27, 1405 },
			["Tpriestlx|shekzeer"] = { 6, 4, 13, 1209 },
			["Yhwatch|shekzeer"] = { 8, 2, 19, 455 },
			["Mxx|shekzeer"] = { 3, 6, 14, 1202 },
			["Povjetarac|shekzeer"] = { 3, 6, 4, 1067 },
			["Jakamoto|shekzeer"] = { 6, 2, 41, 1408 },
			["Apologies|shekzeer"] = { 2, 4, -63, 1067 },
			["Angrycubanx|shekzeer"] = { 2, 3, -8, 1348 },
			["Biggestegoeu|shekzeer"] = { 3, 2, 8, 1427 },
			["Bláckwarrior|shekzeer"] = { 2, 3, -13, 1247 },
			["Ivonsa|garalon"] = { 3, 2, 9, 85 },
			["Karnex|shekzeer"] = { 5, 0, 33, 1427 },
			["Jakamstar|shekzeer"] = { 4, 0, 49, 1361 },
			["Luxzys|shekzeer"] = { 2, 2, -12, 1210 },
			["Srtx|shekzeer"] = { 1, 3, -6, 1426 },
			["Wheelkick|shekzeer"] = { 4, 0, 4, 116 },
			["Zok|shekzeer"] = { 1, 3, -22, 1408 },
			["Dardanët|mirage-raceway"] = { 3, 0, 33, 1247 },
			["Holyknightlx|shekzeer"] = { 1, 2, -16, 1315 },
			["Syncix|everlook"] = { 3, 0, 33, 1318 },
			["Abdiwallahi|shekzeer"] = { 2, 0, 12, 167 },
			["Gitrdone|shekzeer"] = { 0, 2, -12, 1352 },
			["Holypal|shekzeer"] = { 0, 2, -26, 1227 },
			["Marlk|shekzeer"] = { 1, 1, -7, 224 },
			["Mistone|shekzeer"] = { 0, 2, 0, 347 },
			["Mosskobold|shekzeer"] = { 0, 2, 0, 461 },
			["Rainbowrïder|shekzeer"] = { 0, 2, -10, 1351 },
			["Rainbôwrider|shekzeer"] = { 0, 2, -12, 1380 },
			["Sumtinrother|shekzeer"] = { 0, 2, -12, 1380 },
			["Masdaza|everlook"] = { 0, 1, 0, 1427 },
			["Mists|shekzeer"] = { 1, 0, 6, 1247 },
			["Satåna|garalon"] = { 1, 0, 6, 1175 },
			["Satånaz|shekzeer"] = { 1, 0, 5, 1247 },
			["Snooty|shekzeer"] = { 0, 1, 0, 1396 },
			["Vrctx|shekzeer"] = { 1, 0, 6, 1181 },
		},
	},
}

