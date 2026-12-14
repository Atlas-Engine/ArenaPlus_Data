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
	built = 1797224427,
	builtText = "2026-12-14 12:00 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Madaurmada|shekzeer"] = { 5, 5, -8, 167 },
			["Povjetarac|shekzeer"] = { 2, 6, -12, 167 },
			["Apologies|shekzeer"] = { 2, 3, -52, 167 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Madaurmada|shekzeer"] = { 11, 10, -17, 167 },
			["Jakamaestro|shekzeer"] = { 10, 9, -29, 250 },
			["Ròèls|shekzeer"] = { 7, 6, 27, 301 },
			["Tpriestlx|shekzeer"] = { 6, 4, 13, 309 },
			["Mxx|shekzeer"] = { 3, 6, 14, 302 },
			["Povjetarac|shekzeer"] = { 3, 6, 4, 167 },
			["Apologies|shekzeer"] = { 2, 4, -63, 167 },
			["Bláckwarrior|shekzeer"] = { 2, 3, -13, 347 },
			["Luxzys|shekzeer"] = { 2, 2, -12, 310 },
			["Dardanët|mirage-raceway"] = { 3, 0, 33, 347 },
			["Holypal|shekzeer"] = { 0, 2, -26, 327 },
			["Mists|shekzeer"] = { 1, 0, 6, 347 },
			["Satåna|garalon"] = { 1, 0, 6, 275 },
			["Satånaz|shekzeer"] = { 1, 0, 5, 347 },
			["Vrctx|shekzeer"] = { 1, 0, 6, 281 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Madaurmada|shekzeer"] = { 27, 11, 80, 167 },
			["Brazqrx|shekzeer"] = { 18, 10, 55, 437 },
			["Doublecheese|shekzeer"] = { 14, 13, 5, 489 },
			["Marlk|shekzeer"] = { 7, 13, -24, 582 },
			["Jakamaestro|shekzeer"] = { 10, 9, -29, 250 },
			["Huanita|shekzeer"] = { 3, 11, -59, 598 },
			["Tackiella|shekzeer"] = { 3, 11, -59, 598 },
			["Choroba|mirage-raceway"] = { 9, 4, 46, 636 },
			["Ròèls|shekzeer"] = { 7, 6, 27, 301 },
			["Cavitonnee|everlook"] = { 9, 2, 22, 462 },
			["Fiftyzen|everlook"] = { 9, 2, 21, 464 },
			["Mythrugun|garalon"] = { 3, 8, -31, 427 },
			["Tsukuyommi|garalon"] = { 3, 8, -31, 422 },
			["Cõmbustz|shekzeer"] = { 3, 7, -21, 505 },
			["Rainbowrider|shekzeer"] = { 3, 7, -27, 505 },
			["Tpriestlx|shekzeer"] = { 6, 4, 13, 309 },
			["Mxx|shekzeer"] = { 3, 6, 14, 302 },
			["Povjetarac|shekzeer"] = { 3, 6, 4, 167 },
			["Jakamoto|shekzeer"] = { 6, 2, 41, 508 },
			["Karnex|shekzeer"] = { 7, 1, 37, 527 },
			["Yhwatch|shekzeer"] = { 6, 2, 13, 529 },
			["Apologies|shekzeer"] = { 2, 4, -63, 167 },
			["Hexencheriff|garalon"] = { 0, 6, -53, 711 },
			["Angrycubanx|shekzeer"] = { 2, 3, -8, 448 },
			["Biggestegoeu|shekzeer"] = { 3, 2, 8, 527 },
			["Bláckwarrior|shekzeer"] = { 2, 3, -13, 347 },
			["Derxibro|shekzeer"] = { 5, 0, 27, 650 },
			["Jakamstar|shekzeer"] = { 4, 0, 49, 461 },
			["Luxzys|shekzeer"] = { 2, 2, -12, 310 },
			["Srtx|shekzeer"] = { 1, 3, -6, 526 },
			["Tarozjebem|garalon"] = { 1, 3, -2, 681 },
			["Zok|shekzeer"] = { 1, 3, -22, 508 },
			["Dardanët|mirage-raceway"] = { 3, 0, 33, 347 },
			["Holyknightlx|shekzeer"] = { 1, 2, -16, 415 },
			["Syncix|everlook"] = { 3, 0, 33, 418 },
			["Gitrdone|shekzeer"] = { 0, 2, -12, 452 },
			["Holypal|shekzeer"] = { 0, 2, -26, 327 },
			["Rainbowrïder|shekzeer"] = { 0, 2, -10, 452 },
			["Rainbôwrider|shekzeer"] = { 0, 2, -12, 480 },
			["Sumtinrother|shekzeer"] = { 0, 2, -12, 480 },
			["Masdaza|everlook"] = { 0, 1, 0, 527 },
			["Mists|shekzeer"] = { 1, 0, 6, 347 },
			["Pøøks|shekzeer"] = { 0, 1, 0, 707 },
			["Satåna|garalon"] = { 1, 0, 6, 275 },
			["Satånaz|shekzeer"] = { 1, 0, 5, 347 },
			["Snooty|shekzeer"] = { 0, 1, 0, 496 },
			["Vrctx|shekzeer"] = { 1, 0, 6, 281 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Madaurmada|shekzeer"] = { 27, 11, 80, 167 },
			["Brazqrx|shekzeer"] = { 18, 13, 29, 437 },
			["Doublecheese|shekzeer"] = { 14, 13, 5, 489 },
			["Schaefchen|shekzeer"] = { 19, 3, 174, 1247 },
			["Marlk|shekzeer"] = { 7, 13, -24, 582 },
			["Jakamaestro|shekzeer"] = { 10, 9, -29, 250 },
			["Mud|garalon"] = { 17, 0, 321, 1247 },
			["Huanita|shekzeer"] = { 3, 11, -59, 598 },
			["Tackiella|shekzeer"] = { 3, 11, -59, 598 },
			["Choroba|mirage-raceway"] = { 9, 4, 46, 636 },
			["Ròèls|shekzeer"] = { 7, 6, 27, 301 },
			["Cavitonnee|everlook"] = { 9, 2, 22, 462 },
			["Fiftyzen|everlook"] = { 9, 2, 21, 464 },
			["Mythrugun|garalon"] = { 3, 8, -31, 427 },
			["Tsukuyommi|garalon"] = { 3, 8, -31, 422 },
			["Cõmbustz|shekzeer"] = { 3, 7, -21, 505 },
			["Rainbowrider|shekzeer"] = { 3, 7, -27, 505 },
			["Tpriestlx|shekzeer"] = { 6, 4, 13, 309 },
			["Mxx|shekzeer"] = { 3, 6, 14, 302 },
			["Povjetarac|shekzeer"] = { 3, 6, 4, 167 },
			["Yhwatch|shekzeer"] = { 7, 2, 14, 529 },
			["Derxibro|shekzeer"] = { 7, 1, 25, 650 },
			["Jakamoto|shekzeer"] = { 6, 2, 41, 508 },
			["Karnex|shekzeer"] = { 7, 1, 37, 527 },
			["Apologies|shekzeer"] = { 2, 4, -63, 167 },
			["Hexencheriff|garalon"] = { 0, 6, -53, 711 },
			["Angrycubanx|shekzeer"] = { 2, 3, -8, 448 },
			["Biggestegoeu|shekzeer"] = { 3, 2, 8, 527 },
			["Bláckwarrior|shekzeer"] = { 2, 3, -13, 347 },
			["Jakamstar|shekzeer"] = { 4, 0, 49, 461 },
			["Luxzys|shekzeer"] = { 2, 2, -12, 310 },
			["Soup|garalon"] = { 1, 3, 18, 1368 },
			["Srtx|shekzeer"] = { 1, 3, -6, 526 },
			["Tarozjebem|garalon"] = { 1, 3, -2, 681 },
			["Zok|shekzeer"] = { 1, 3, -22, 508 },
			["Dardanët|mirage-raceway"] = { 3, 0, 33, 347 },
			["Holyknightlx|shekzeer"] = { 1, 2, -16, 415 },
			["Syncix|everlook"] = { 3, 0, 33, 418 },
			["Gitrdone|shekzeer"] = { 0, 2, -12, 452 },
			["Holypal|shekzeer"] = { 0, 2, -26, 327 },
			["Rainbowrïder|shekzeer"] = { 0, 2, -10, 452 },
			["Rainbôwrider|shekzeer"] = { 0, 2, -12, 480 },
			["Sumtinrother|shekzeer"] = { 0, 2, -12, 480 },
			["Hangaku|shekzeer"] = { 1, 0, 2, 1386 },
			["Masdaza|everlook"] = { 0, 1, 0, 527 },
			["Mists|shekzeer"] = { 1, 0, 6, 347 },
			["Pløgzyx|shekzeer"] = { 0, 1, -1, 820 },
			["Pøøks|shekzeer"] = { 0, 1, 0, 707 },
			["Satåna|garalon"] = { 1, 0, 6, 275 },
			["Satånaz|shekzeer"] = { 1, 0, 5, 347 },
			["Snooty|shekzeer"] = { 0, 1, 0, 496 },
			["Vrctx|shekzeer"] = { 1, 0, 6, 281 },
		},
	},
}

