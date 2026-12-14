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
	built = 1797231627,
	builtText = "2026-12-14 02:00 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Madaurmada|shekzeer"] = { 5, 5, -8, 287 },
			["Povjetarac|shekzeer"] = { 2, 6, -12, 287 },
			["Apologies|shekzeer"] = { 2, 3, -52, 287 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Madaurmada|shekzeer"] = { 19, 11, 26, 287 },
			["Brazqrx|shekzeer"] = { 17, 7, 77, 557 },
			["Doublecheese|shekzeer"] = { 13, 7, 48, 609 },
			["Jakamaestro|shekzeer"] = { 10, 9, -29, 370 },
			["Huanita|shekzeer"] = { 3, 11, -59, 718 },
			["Tackiella|shekzeer"] = { 3, 11, -59, 718 },
			["Ròèls|shekzeer"] = { 7, 6, 27, 421 },
			["Cavitonnee|everlook"] = { 9, 2, 22, 582 },
			["Fiftyzen|everlook"] = { 9, 2, 21, 584 },
			["Mythrugun|garalon"] = { 3, 8, -31, 547 },
			["Tsukuyommi|garalon"] = { 3, 8, -31, 542 },
			["Cõmbustz|shekzeer"] = { 3, 7, -21, 625 },
			["Rainbowrider|shekzeer"] = { 3, 7, -27, 625 },
			["Tpriestlx|shekzeer"] = { 6, 4, 13, 429 },
			["Mxx|shekzeer"] = { 3, 6, 14, 422 },
			["Povjetarac|shekzeer"] = { 3, 6, 4, 287 },
			["Jakamoto|shekzeer"] = { 6, 2, 41, 628 },
			["Yhwatch|shekzeer"] = { 6, 2, 13, 649 },
			["Apologies|shekzeer"] = { 2, 4, -63, 287 },
			["Marlk|shekzeer"] = { 1, 5, -32, 702 },
			["Angrycubanx|shekzeer"] = { 2, 3, -8, 568 },
			["Biggestegoeu|shekzeer"] = { 3, 2, 8, 647 },
			["Bláckwarrior|shekzeer"] = { 2, 3, -13, 467 },
			["Karnex|shekzeer"] = { 5, 0, 33, 647 },
			["Jakamstar|shekzeer"] = { 4, 0, 49, 581 },
			["Luxzys|shekzeer"] = { 2, 2, -12, 430 },
			["Srtx|shekzeer"] = { 1, 3, -6, 646 },
			["Zok|shekzeer"] = { 1, 3, -22, 628 },
			["Dardanët|mirage-raceway"] = { 3, 0, 33, 467 },
			["Holyknightlx|shekzeer"] = { 1, 2, -16, 535 },
			["Syncix|everlook"] = { 3, 0, 33, 538 },
			["Gitrdone|shekzeer"] = { 0, 2, -12, 572 },
			["Holypal|shekzeer"] = { 0, 2, -26, 447 },
			["Rainbowrïder|shekzeer"] = { 0, 2, -10, 572 },
			["Rainbôwrider|shekzeer"] = { 0, 2, -12, 600 },
			["Sumtinrother|shekzeer"] = { 0, 2, -12, 600 },
			["Masdaza|everlook"] = { 0, 1, 0, 647 },
			["Mists|shekzeer"] = { 1, 0, 6, 467 },
			["Satåna|garalon"] = { 1, 0, 6, 395 },
			["Satånaz|shekzeer"] = { 1, 0, 5, 467 },
			["Snooty|shekzeer"] = { 0, 1, 0, 616 },
			["Vrctx|shekzeer"] = { 1, 0, 6, 401 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Madaurmada|shekzeer"] = { 27, 11, 80, 287 },
			["Brazqrx|shekzeer"] = { 18, 13, 29, 557 },
			["Doublecheese|shekzeer"] = { 14, 13, 5, 609 },
			["Schaefchen|shekzeer"] = { 19, 3, 174, 1367 },
			["Marlk|shekzeer"] = { 7, 13, -24, 702 },
			["Jakamaestro|shekzeer"] = { 10, 9, -29, 370 },
			["Mud|garalon"] = { 17, 0, 321, 1367 },
			["Huanita|shekzeer"] = { 3, 11, -59, 718 },
			["Tackiella|shekzeer"] = { 3, 11, -59, 718 },
			["Choroba|mirage-raceway"] = { 9, 4, 46, 756 },
			["Ròèls|shekzeer"] = { 7, 6, 27, 421 },
			["Cavitonnee|everlook"] = { 9, 2, 22, 582 },
			["Fiftyzen|everlook"] = { 9, 2, 21, 584 },
			["Mythrugun|garalon"] = { 3, 8, -31, 547 },
			["Tsukuyommi|garalon"] = { 3, 8, -31, 542 },
			["Cõmbustz|shekzeer"] = { 3, 7, -21, 625 },
			["Rainbowrider|shekzeer"] = { 3, 7, -27, 625 },
			["Tpriestlx|shekzeer"] = { 6, 4, 13, 429 },
			["Mxx|shekzeer"] = { 3, 6, 14, 422 },
			["Povjetarac|shekzeer"] = { 3, 6, 4, 287 },
			["Yhwatch|shekzeer"] = { 7, 2, 14, 649 },
			["Derxibro|shekzeer"] = { 7, 1, 25, 770 },
			["Jakamoto|shekzeer"] = { 6, 2, 41, 628 },
			["Karnex|shekzeer"] = { 7, 1, 37, 647 },
			["Apologies|shekzeer"] = { 2, 4, -63, 287 },
			["Hexencheriff|garalon"] = { 0, 6, -53, 831 },
			["Angrycubanx|shekzeer"] = { 2, 3, -8, 568 },
			["Biggestegoeu|shekzeer"] = { 3, 2, 8, 647 },
			["Bláckwarrior|shekzeer"] = { 2, 3, -13, 467 },
			["Jakamstar|shekzeer"] = { 4, 0, 49, 581 },
			["Luxzys|shekzeer"] = { 2, 2, -12, 430 },
			["Srtx|shekzeer"] = { 1, 3, -6, 646 },
			["Tarozjebem|garalon"] = { 1, 3, -2, 801 },
			["Zok|shekzeer"] = { 1, 3, -22, 628 },
			["Dardanët|mirage-raceway"] = { 3, 0, 33, 467 },
			["Holyknightlx|shekzeer"] = { 1, 2, -16, 535 },
			["Syncix|everlook"] = { 3, 0, 33, 538 },
			["Gitrdone|shekzeer"] = { 0, 2, -12, 572 },
			["Holypal|shekzeer"] = { 0, 2, -26, 447 },
			["Rainbowrïder|shekzeer"] = { 0, 2, -10, 572 },
			["Rainbôwrider|shekzeer"] = { 0, 2, -12, 600 },
			["Sumtinrother|shekzeer"] = { 0, 2, -12, 600 },
			["Masdaza|everlook"] = { 0, 1, 0, 647 },
			["Mists|shekzeer"] = { 1, 0, 6, 467 },
			["Pløgzyx|shekzeer"] = { 0, 1, -1, 940 },
			["Pøøks|shekzeer"] = { 0, 1, 0, 827 },
			["Satåna|garalon"] = { 1, 0, 6, 395 },
			["Satånaz|shekzeer"] = { 1, 0, 5, 467 },
			["Snooty|shekzeer"] = { 0, 1, 0, 616 },
			["Vrctx|shekzeer"] = { 1, 0, 6, 401 },
		},
	},
}

