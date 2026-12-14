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
	built = 1797220829,
	builtText = "2026-12-13 11:00 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Madaurmada|shekzeer"] = { 5, 5, -8, 107 },
			["Povjetarac|shekzeer"] = { 2, 6, -12, 107 },
			["Apologies|shekzeer"] = { 2, 3, -52, 107 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Madaurmada|shekzeer"] = { 11, 10, -17, 107 },
			["Jakamaestro|shekzeer"] = { 10, 9, -29, 190 },
			["Ròèls|shekzeer"] = { 7, 6, 27, 241 },
			["Tpriestlx|shekzeer"] = { 6, 4, 13, 249 },
			["Mxx|shekzeer"] = { 3, 6, 14, 242 },
			["Povjetarac|shekzeer"] = { 3, 6, 4, 107 },
			["Apologies|shekzeer"] = { 2, 4, -63, 107 },
			["Bláckwarrior|shekzeer"] = { 2, 3, -13, 287 },
			["Luxzys|shekzeer"] = { 2, 2, -12, 250 },
			["Dardanët|mirage-raceway"] = { 3, 0, 33, 287 },
			["Holyknightlx|shekzeer"] = { 1, 2, -16, 355 },
			["Syncix|everlook"] = { 3, 0, 33, 359 },
			["Holypal|shekzeer"] = { 0, 2, -26, 267 },
			["Mists|shekzeer"] = { 1, 0, 6, 287 },
			["Satåna|garalon"] = { 1, 0, 6, 215 },
			["Satånaz|shekzeer"] = { 1, 0, 5, 287 },
			["Vrctx|shekzeer"] = { 1, 0, 6, 221 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Madaurmada|shekzeer"] = { 27, 11, 80, 107 },
			["Brazqrx|shekzeer"] = { 18, 12, 38, 377 },
			["Doublecheese|shekzeer"] = { 14, 13, 5, 429 },
			["Marlk|shekzeer"] = { 7, 13, -24, 522 },
			["Jakamaestro|shekzeer"] = { 10, 9, -29, 190 },
			["Huanita|shekzeer"] = { 3, 11, -59, 538 },
			["Tackiella|shekzeer"] = { 3, 11, -59, 538 },
			["Choroba|mirage-raceway"] = { 9, 4, 46, 576 },
			["Ròèls|shekzeer"] = { 7, 6, 27, 241 },
			["Cavitonnee|everlook"] = { 9, 2, 22, 402 },
			["Fiftyzen|everlook"] = { 9, 2, 21, 404 },
			["Mythrugun|garalon"] = { 3, 8, -31, 367 },
			["Tsukuyommi|garalon"] = { 3, 8, -31, 362 },
			["Cõmbustz|shekzeer"] = { 3, 7, -21, 445 },
			["Rainbowrider|shekzeer"] = { 3, 7, -27, 445 },
			["Tpriestlx|shekzeer"] = { 6, 4, 13, 249 },
			["Mxx|shekzeer"] = { 3, 6, 14, 242 },
			["Povjetarac|shekzeer"] = { 3, 6, 4, 107 },
			["Derxibro|shekzeer"] = { 7, 1, 25, 590 },
			["Jakamoto|shekzeer"] = { 6, 2, 41, 448 },
			["Karnex|shekzeer"] = { 7, 1, 37, 467 },
			["Yhwatch|shekzeer"] = { 6, 2, 13, 469 },
			["Apologies|shekzeer"] = { 2, 4, -63, 107 },
			["Hexencheriff|garalon"] = { 0, 6, -53, 651 },
			["Angrycubanx|shekzeer"] = { 2, 3, -8, 388 },
			["Biggestegoeu|shekzeer"] = { 3, 2, 8, 467 },
			["Bláckwarrior|shekzeer"] = { 2, 3, -13, 287 },
			["Jakamstar|shekzeer"] = { 4, 0, 49, 401 },
			["Luxzys|shekzeer"] = { 2, 2, -12, 250 },
			["Srtx|shekzeer"] = { 1, 3, -6, 466 },
			["Tarozjebem|garalon"] = { 1, 3, -2, 621 },
			["Zok|shekzeer"] = { 1, 3, -22, 448 },
			["Dardanët|mirage-raceway"] = { 3, 0, 33, 287 },
			["Holyknightlx|shekzeer"] = { 1, 2, -16, 355 },
			["Syncix|everlook"] = { 3, 0, 33, 359 },
			["Gitrdone|shekzeer"] = { 0, 2, -12, 392 },
			["Holypal|shekzeer"] = { 0, 2, -26, 267 },
			["Rainbowrïder|shekzeer"] = { 0, 2, -10, 392 },
			["Rainbôwrider|shekzeer"] = { 0, 2, -12, 420 },
			["Sumtinrother|shekzeer"] = { 0, 2, -12, 420 },
			["Masdaza|everlook"] = { 0, 1, 0, 467 },
			["Mists|shekzeer"] = { 1, 0, 6, 287 },
			["Pøøks|shekzeer"] = { 0, 1, 0, 647 },
			["Satåna|garalon"] = { 1, 0, 6, 215 },
			["Satånaz|shekzeer"] = { 1, 0, 5, 287 },
			["Snooty|shekzeer"] = { 0, 1, 0, 436 },
			["Vrctx|shekzeer"] = { 1, 0, 6, 221 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Madaurmada|shekzeer"] = { 27, 11, 80, 107 },
			["Brazqrx|shekzeer"] = { 18, 13, 29, 377 },
			["Doublecheese|shekzeer"] = { 14, 13, 5, 429 },
			["Schaefchen|shekzeer"] = { 19, 3, 174, 1187 },
			["Marlk|shekzeer"] = { 7, 13, -24, 522 },
			["Jakamaestro|shekzeer"] = { 10, 9, -29, 190 },
			["Mud|garalon"] = { 17, 0, 321, 1187 },
			["Huanita|shekzeer"] = { 3, 11, -59, 538 },
			["Tackiella|shekzeer"] = { 3, 11, -59, 538 },
			["Choroba|mirage-raceway"] = { 9, 4, 46, 576 },
			["Ròèls|shekzeer"] = { 7, 6, 27, 241 },
			["Cavitonnee|everlook"] = { 9, 2, 22, 402 },
			["Fiftyzen|everlook"] = { 9, 2, 21, 404 },
			["Mythrugun|garalon"] = { 3, 8, -31, 367 },
			["Tsukuyommi|garalon"] = { 3, 8, -31, 362 },
			["Cõmbustz|shekzeer"] = { 3, 7, -21, 445 },
			["Rainbowrider|shekzeer"] = { 3, 7, -27, 445 },
			["Tpriestlx|shekzeer"] = { 6, 4, 13, 249 },
			["Mxx|shekzeer"] = { 3, 6, 14, 242 },
			["Povjetarac|shekzeer"] = { 3, 6, 4, 107 },
			["Yhwatch|shekzeer"] = { 7, 2, 14, 469 },
			["Derxibro|shekzeer"] = { 7, 1, 25, 590 },
			["Jakamoto|shekzeer"] = { 6, 2, 41, 448 },
			["Karnex|shekzeer"] = { 7, 1, 37, 467 },
			["Apologies|shekzeer"] = { 2, 4, -63, 107 },
			["Hexencheriff|garalon"] = { 0, 6, -53, 651 },
			["Angrycubanx|shekzeer"] = { 2, 3, -8, 388 },
			["Biggestegoeu|shekzeer"] = { 3, 2, 8, 467 },
			["Bláckwarrior|shekzeer"] = { 2, 3, -13, 287 },
			["Jakamstar|shekzeer"] = { 4, 0, 49, 401 },
			["Luxzys|shekzeer"] = { 2, 2, -12, 250 },
			["Soup|garalon"] = { 1, 3, 18, 1308 },
			["Srtx|shekzeer"] = { 1, 3, -6, 466 },
			["Tarozjebem|garalon"] = { 1, 3, -2, 621 },
			["Zok|shekzeer"] = { 1, 3, -22, 448 },
			["Dardanët|mirage-raceway"] = { 3, 0, 33, 287 },
			["Holyknightlx|shekzeer"] = { 1, 2, -16, 355 },
			["Syncix|everlook"] = { 3, 0, 33, 359 },
			["Gitrdone|shekzeer"] = { 0, 2, -12, 392 },
			["Holypal|shekzeer"] = { 0, 2, -26, 267 },
			["Rainbowrïder|shekzeer"] = { 0, 2, -10, 392 },
			["Rainbôwrider|shekzeer"] = { 0, 2, -12, 420 },
			["Sumtinrother|shekzeer"] = { 0, 2, -12, 420 },
			["Hangaku|shekzeer"] = { 1, 0, 2, 1326 },
			["Masdaza|everlook"] = { 0, 1, 0, 467 },
			["Mists|shekzeer"] = { 1, 0, 6, 287 },
			["Pløgzyx|shekzeer"] = { 0, 1, -1, 760 },
			["Pøøks|shekzeer"] = { 0, 1, 0, 647 },
			["Satåna|garalon"] = { 1, 0, 6, 215 },
			["Satånaz|shekzeer"] = { 1, 0, 5, 287 },
			["Snooty|shekzeer"] = { 0, 1, 0, 436 },
			["Vrctx|shekzeer"] = { 1, 0, 6, 221 },
		},
	},
}

