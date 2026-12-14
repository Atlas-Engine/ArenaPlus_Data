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
	built = 1797228025,
	builtText = "2026-12-14 01:00 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Jakamaestro|shekzeer"] = { 5, 5, -16, 310 },
			["Madaurmada|shekzeer"] = { 5, 5, -8, 227 },
			["Povjetarac|shekzeer"] = { 2, 6, -12, 227 },
			["Apologies|shekzeer"] = { 2, 3, -52, 227 },
			["Satåna|garalon"] = { 1, 0, 6, 335 },
			["Vrctx|shekzeer"] = { 1, 0, 6, 341 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Madaurmada|shekzeer"] = { 19, 11, 26, 227 },
			["Brazqrx|shekzeer"] = { 17, 7, 77, 497 },
			["Doublecheese|shekzeer"] = { 13, 7, 48, 549 },
			["Jakamaestro|shekzeer"] = { 10, 9, -29, 310 },
			["Huanita|shekzeer"] = { 3, 11, -59, 658 },
			["Tackiella|shekzeer"] = { 3, 11, -59, 658 },
			["Marlk|shekzeer"] = { 5, 8, -16, 642 },
			["Ròèls|shekzeer"] = { 7, 6, 27, 361 },
			["Cavitonnee|everlook"] = { 9, 2, 22, 522 },
			["Fiftyzen|everlook"] = { 9, 2, 21, 524 },
			["Mythrugun|garalon"] = { 3, 8, -31, 487 },
			["Tsukuyommi|garalon"] = { 3, 8, -31, 482 },
			["Cõmbustz|shekzeer"] = { 3, 7, -21, 565 },
			["Rainbowrider|shekzeer"] = { 3, 7, -27, 565 },
			["Tpriestlx|shekzeer"] = { 6, 4, 13, 369 },
			["Mxx|shekzeer"] = { 3, 6, 14, 362 },
			["Povjetarac|shekzeer"] = { 3, 6, 4, 227 },
			["Jakamoto|shekzeer"] = { 6, 2, 41, 568 },
			["Yhwatch|shekzeer"] = { 6, 2, 13, 589 },
			["Choroba|mirage-raceway"] = { 3, 4, -5, 696 },
			["Apologies|shekzeer"] = { 2, 4, -63, 227 },
			["Angrycubanx|shekzeer"] = { 2, 3, -8, 508 },
			["Biggestegoeu|shekzeer"] = { 3, 2, 8, 587 },
			["Bláckwarrior|shekzeer"] = { 2, 3, -13, 407 },
			["Derxibro|shekzeer"] = { 5, 0, 27, 710 },
			["Karnex|shekzeer"] = { 5, 0, 33, 587 },
			["Jakamstar|shekzeer"] = { 4, 0, 49, 521 },
			["Luxzys|shekzeer"] = { 2, 2, -12, 370 },
			["Srtx|shekzeer"] = { 1, 3, -6, 586 },
			["Zok|shekzeer"] = { 1, 3, -22, 568 },
			["Dardanët|mirage-raceway"] = { 3, 0, 33, 407 },
			["Holyknightlx|shekzeer"] = { 1, 2, -16, 475 },
			["Syncix|everlook"] = { 3, 0, 33, 478 },
			["Gitrdone|shekzeer"] = { 0, 2, -12, 512 },
			["Holypal|shekzeer"] = { 0, 2, -26, 387 },
			["Rainbowrïder|shekzeer"] = { 0, 2, -10, 512 },
			["Rainbôwrider|shekzeer"] = { 0, 2, -12, 540 },
			["Sumtinrother|shekzeer"] = { 0, 2, -12, 540 },
			["Masdaza|everlook"] = { 0, 1, 0, 587 },
			["Mists|shekzeer"] = { 1, 0, 6, 407 },
			["Satåna|garalon"] = { 1, 0, 6, 335 },
			["Satånaz|shekzeer"] = { 1, 0, 5, 407 },
			["Snooty|shekzeer"] = { 0, 1, 0, 556 },
			["Vrctx|shekzeer"] = { 1, 0, 6, 341 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Madaurmada|shekzeer"] = { 27, 11, 80, 227 },
			["Brazqrx|shekzeer"] = { 18, 13, 29, 497 },
			["Doublecheese|shekzeer"] = { 14, 13, 5, 549 },
			["Schaefchen|shekzeer"] = { 19, 3, 174, 1307 },
			["Marlk|shekzeer"] = { 7, 13, -24, 642 },
			["Jakamaestro|shekzeer"] = { 10, 9, -29, 310 },
			["Mud|garalon"] = { 17, 0, 321, 1307 },
			["Huanita|shekzeer"] = { 3, 11, -59, 658 },
			["Tackiella|shekzeer"] = { 3, 11, -59, 658 },
			["Choroba|mirage-raceway"] = { 9, 4, 46, 696 },
			["Ròèls|shekzeer"] = { 7, 6, 27, 361 },
			["Cavitonnee|everlook"] = { 9, 2, 22, 522 },
			["Fiftyzen|everlook"] = { 9, 2, 21, 524 },
			["Mythrugun|garalon"] = { 3, 8, -31, 487 },
			["Tsukuyommi|garalon"] = { 3, 8, -31, 482 },
			["Cõmbustz|shekzeer"] = { 3, 7, -21, 565 },
			["Rainbowrider|shekzeer"] = { 3, 7, -27, 565 },
			["Tpriestlx|shekzeer"] = { 6, 4, 13, 369 },
			["Mxx|shekzeer"] = { 3, 6, 14, 362 },
			["Povjetarac|shekzeer"] = { 3, 6, 4, 227 },
			["Yhwatch|shekzeer"] = { 7, 2, 14, 589 },
			["Derxibro|shekzeer"] = { 7, 1, 25, 710 },
			["Jakamoto|shekzeer"] = { 6, 2, 41, 568 },
			["Karnex|shekzeer"] = { 7, 1, 37, 587 },
			["Apologies|shekzeer"] = { 2, 4, -63, 227 },
			["Hexencheriff|garalon"] = { 0, 6, -53, 771 },
			["Angrycubanx|shekzeer"] = { 2, 3, -8, 508 },
			["Biggestegoeu|shekzeer"] = { 3, 2, 8, 587 },
			["Bláckwarrior|shekzeer"] = { 2, 3, -13, 407 },
			["Jakamstar|shekzeer"] = { 4, 0, 49, 521 },
			["Luxzys|shekzeer"] = { 2, 2, -12, 370 },
			["Soup|garalon"] = { 1, 3, 18, 1428 },
			["Srtx|shekzeer"] = { 1, 3, -6, 586 },
			["Tarozjebem|garalon"] = { 1, 3, -2, 741 },
			["Zok|shekzeer"] = { 1, 3, -22, 568 },
			["Dardanët|mirage-raceway"] = { 3, 0, 33, 407 },
			["Holyknightlx|shekzeer"] = { 1, 2, -16, 475 },
			["Syncix|everlook"] = { 3, 0, 33, 478 },
			["Gitrdone|shekzeer"] = { 0, 2, -12, 512 },
			["Holypal|shekzeer"] = { 0, 2, -26, 387 },
			["Rainbowrïder|shekzeer"] = { 0, 2, -10, 512 },
			["Rainbôwrider|shekzeer"] = { 0, 2, -12, 540 },
			["Sumtinrother|shekzeer"] = { 0, 2, -12, 540 },
			["Masdaza|everlook"] = { 0, 1, 0, 587 },
			["Mists|shekzeer"] = { 1, 0, 6, 407 },
			["Pløgzyx|shekzeer"] = { 0, 1, -1, 880 },
			["Pøøks|shekzeer"] = { 0, 1, 0, 767 },
			["Satåna|garalon"] = { 1, 0, 6, 335 },
			["Satånaz|shekzeer"] = { 1, 0, 5, 407 },
			["Snooty|shekzeer"] = { 0, 1, 0, 556 },
			["Vrctx|shekzeer"] = { 1, 0, 6, 341 },
		},
	},
}

