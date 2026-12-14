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
	built = 1797274825,
	builtText = "2026-12-14 02:00 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Ivonsa|garalon"] = { 3, 2, 9, 25 },
			["Wheelkick|shekzeer"] = { 4, 0, 4, 57 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Ivonsa|garalon"] = { 3, 2, 9, 25 },
			["Betix|shekzeer"] = { 1, 3, 10, 119 },
			["Brazqrx|shekzeer"] = { 3, 1, 0, 176 },
			["Rodnichek|shekzeer"] = { 1, 3, 8, 107 },
			["Wheelkick|shekzeer"] = { 4, 0, 4, 57 },
			["Abdiwallahi|shekzeer"] = { 2, 0, 12, 107 },
			["Marlk|shekzeer"] = { 1, 1, -7, 164 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Ivonsa|garalon"] = { 3, 2, 9, 25 },
			["Betix|shekzeer"] = { 1, 3, 10, 119 },
			["Brazqrx|shekzeer"] = { 3, 1, 0, 176 },
			["Rodnichek|shekzeer"] = { 1, 3, 8, 107 },
			["Wheelkick|shekzeer"] = { 4, 0, 4, 57 },
			["Abdiwallahi|shekzeer"] = { 2, 0, 12, 107 },
			["Madaurmada|shekzeer"] = { 2, 0, 8, 287 },
			["Marlk|shekzeer"] = { 1, 1, -7, 164 },
			["Mistone|shekzeer"] = { 0, 2, 0, 287 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Ivonsa|garalon"] = { 3, 2, 9, 25 },
			["Betix|shekzeer"] = { 1, 3, 10, 119 },
			["Brazqrx|shekzeer"] = { 3, 1, 0, 176 },
			["Rodnichek|shekzeer"] = { 1, 3, 8, 107 },
			["Wheelkick|shekzeer"] = { 4, 0, 4, 57 },
			["Abdiwallahi|shekzeer"] = { 2, 0, 12, 107 },
			["Madaurmada|shekzeer"] = { 2, 0, 8, 287 },
			["Marlk|shekzeer"] = { 1, 1, -7, 164 },
			["Mistone|shekzeer"] = { 0, 2, 0, 287 },
			["Mosskobold|shekzeer"] = { 0, 2, 0, 402 },
			["Yhwatch|shekzeer"] = { 2, 0, 6, 395 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Madaurmada|shekzeer"] = { 21, 11, 34, 287 },
			["Brazqrx|shekzeer"] = { 20, 8, 77, 176 },
			["Doublecheese|shekzeer"] = { 13, 7, 48, 1329 },
			["Jakamaestro|shekzeer"] = { 10, 9, -29, 1090 },
			["Huanita|shekzeer"] = { 3, 11, -59, 1438 },
			["Tackiella|shekzeer"] = { 3, 11, -59, 1438 },
			["Ròèls|shekzeer"] = { 7, 6, 27, 1141 },
			["Cavitonnee|everlook"] = { 9, 2, 22, 1302 },
			["Fiftyzen|everlook"] = { 9, 2, 21, 1304 },
			["Mythrugun|garalon"] = { 3, 8, -31, 1267 },
			["Tsukuyommi|garalon"] = { 3, 8, -31, 1262 },
			["Cõmbustz|shekzeer"] = { 3, 7, -21, 1345 },
			["Rainbowrider|shekzeer"] = { 3, 7, -27, 1345 },
			["Tpriestlx|shekzeer"] = { 6, 4, 13, 1149 },
			["Yhwatch|shekzeer"] = { 8, 2, 19, 395 },
			["Mxx|shekzeer"] = { 3, 6, 14, 1142 },
			["Povjetarac|shekzeer"] = { 3, 6, 4, 1007 },
			["Jakamoto|shekzeer"] = { 6, 2, 41, 1348 },
			["Marlk|shekzeer"] = { 2, 6, -39, 164 },
			["Apologies|shekzeer"] = { 2, 4, -63, 1007 },
			["Angrycubanx|shekzeer"] = { 2, 3, -8, 1288 },
			["Biggestegoeu|shekzeer"] = { 3, 2, 8, 1367 },
			["Bláckwarrior|shekzeer"] = { 2, 3, -13, 1187 },
			["Ivonsa|garalon"] = { 3, 2, 9, 25 },
			["Karnex|shekzeer"] = { 5, 0, 33, 1367 },
			["Betix|shekzeer"] = { 1, 3, 10, 119 },
			["Jakamstar|shekzeer"] = { 4, 0, 49, 1301 },
			["Luxzys|shekzeer"] = { 2, 2, -12, 1150 },
			["Rodnichek|shekzeer"] = { 1, 3, 8, 107 },
			["Srtx|shekzeer"] = { 1, 3, -6, 1366 },
			["Wheelkick|shekzeer"] = { 4, 0, 4, 57 },
			["Zok|shekzeer"] = { 1, 3, -22, 1348 },
			["Dardanët|mirage-raceway"] = { 3, 0, 33, 1187 },
			["Holyknightlx|shekzeer"] = { 1, 2, -16, 1255 },
			["Syncix|everlook"] = { 3, 0, 33, 1258 },
			["Abdiwallahi|shekzeer"] = { 2, 0, 12, 107 },
			["Gitrdone|shekzeer"] = { 0, 2, -12, 1292 },
			["Holypal|shekzeer"] = { 0, 2, -26, 1167 },
			["Mistone|shekzeer"] = { 0, 2, 0, 287 },
			["Mosskobold|shekzeer"] = { 0, 2, 0, 402 },
			["Rainbowrïder|shekzeer"] = { 0, 2, -10, 1292 },
			["Rainbôwrider|shekzeer"] = { 0, 2, -12, 1320 },
			["Sumtinrother|shekzeer"] = { 0, 2, -12, 1320 },
			["Masdaza|everlook"] = { 0, 1, 0, 1367 },
			["Mists|shekzeer"] = { 1, 0, 6, 1187 },
			["Satåna|garalon"] = { 1, 0, 6, 1115 },
			["Satånaz|shekzeer"] = { 1, 0, 5, 1187 },
			["Snooty|shekzeer"] = { 0, 1, 0, 1336 },
			["Vrctx|shekzeer"] = { 1, 0, 6, 1121 },
		},
	},
}

