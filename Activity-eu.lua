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
	built = 1797235242,
	builtText = "2026-12-14 03:00 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Madaurmada|shekzeer"] = { 5, 5, -8, 348 },
			["Povjetarac|shekzeer"] = { 2, 6, -12, 348 },
			["Apologies|shekzeer"] = { 2, 3, -52, 348 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Madaurmada|shekzeer"] = { 19, 11, 26, 348 },
			["Brazqrx|shekzeer"] = { 17, 7, 77, 617 },
			["Doublecheese|shekzeer"] = { 13, 7, 48, 669 },
			["Jakamaestro|shekzeer"] = { 10, 9, -29, 430 },
			["Ròèls|shekzeer"] = { 7, 6, 27, 481 },
			["Cavitonnee|everlook"] = { 9, 2, 22, 642 },
			["Fiftyzen|everlook"] = { 9, 2, 21, 644 },
			["Mythrugun|garalon"] = { 3, 8, -31, 607 },
			["Tsukuyommi|garalon"] = { 3, 8, -31, 602 },
			["Cõmbustz|shekzeer"] = { 3, 7, -21, 686 },
			["Rainbowrider|shekzeer"] = { 3, 7, -27, 685 },
			["Tpriestlx|shekzeer"] = { 6, 4, 13, 490 },
			["Mxx|shekzeer"] = { 3, 6, 14, 483 },
			["Povjetarac|shekzeer"] = { 3, 6, 4, 348 },
			["Jakamoto|shekzeer"] = { 6, 2, 41, 689 },
			["Yhwatch|shekzeer"] = { 6, 2, 13, 709 },
			["Apologies|shekzeer"] = { 2, 4, -63, 348 },
			["Angrycubanx|shekzeer"] = { 2, 3, -8, 629 },
			["Biggestegoeu|shekzeer"] = { 3, 2, 8, 708 },
			["Bláckwarrior|shekzeer"] = { 2, 3, -13, 528 },
			["Karnex|shekzeer"] = { 5, 0, 33, 708 },
			["Jakamstar|shekzeer"] = { 4, 0, 49, 642 },
			["Luxzys|shekzeer"] = { 2, 2, -12, 490 },
			["Srtx|shekzeer"] = { 1, 3, -6, 706 },
			["Zok|shekzeer"] = { 1, 3, -22, 689 },
			["Dardanët|mirage-raceway"] = { 3, 0, 33, 528 },
			["Holyknightlx|shekzeer"] = { 1, 2, -16, 595 },
			["Syncix|everlook"] = { 3, 0, 33, 599 },
			["Gitrdone|shekzeer"] = { 0, 2, -12, 632 },
			["Holypal|shekzeer"] = { 0, 2, -26, 507 },
			["Rainbowrïder|shekzeer"] = { 0, 2, -10, 632 },
			["Rainbôwrider|shekzeer"] = { 0, 2, -12, 660 },
			["Sumtinrother|shekzeer"] = { 0, 2, -12, 660 },
			["Masdaza|everlook"] = { 0, 1, 0, 708 },
			["Mists|shekzeer"] = { 1, 0, 6, 528 },
			["Satåna|garalon"] = { 1, 0, 6, 455 },
			["Satånaz|shekzeer"] = { 1, 0, 5, 528 },
			["Snooty|shekzeer"] = { 0, 1, 0, 677 },
			["Vrctx|shekzeer"] = { 1, 0, 6, 461 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Madaurmada|shekzeer"] = { 27, 11, 80, 348 },
			["Brazqrx|shekzeer"] = { 18, 13, 29, 617 },
			["Doublecheese|shekzeer"] = { 14, 13, 5, 669 },
			["Schaefchen|shekzeer"] = { 19, 3, 174, 1428 },
			["Marlk|shekzeer"] = { 7, 13, -24, 762 },
			["Jakamaestro|shekzeer"] = { 10, 9, -29, 430 },
			["Mud|garalon"] = { 17, 0, 321, 1428 },
			["Huanita|shekzeer"] = { 3, 11, -59, 778 },
			["Tackiella|shekzeer"] = { 3, 11, -59, 778 },
			["Choroba|mirage-raceway"] = { 9, 4, 46, 816 },
			["Ròèls|shekzeer"] = { 7, 6, 27, 481 },
			["Cavitonnee|everlook"] = { 9, 2, 22, 642 },
			["Fiftyzen|everlook"] = { 9, 2, 21, 644 },
			["Mythrugun|garalon"] = { 3, 8, -31, 607 },
			["Tsukuyommi|garalon"] = { 3, 8, -31, 602 },
			["Cõmbustz|shekzeer"] = { 3, 7, -21, 686 },
			["Rainbowrider|shekzeer"] = { 3, 7, -27, 685 },
			["Tpriestlx|shekzeer"] = { 6, 4, 13, 490 },
			["Mxx|shekzeer"] = { 3, 6, 14, 483 },
			["Povjetarac|shekzeer"] = { 3, 6, 4, 348 },
			["Yhwatch|shekzeer"] = { 7, 2, 14, 709 },
			["Derxibro|shekzeer"] = { 7, 1, 25, 830 },
			["Jakamoto|shekzeer"] = { 6, 2, 41, 689 },
			["Karnex|shekzeer"] = { 7, 1, 37, 708 },
			["Apologies|shekzeer"] = { 2, 4, -63, 348 },
			["Hexencheriff|garalon"] = { 0, 6, -53, 891 },
			["Angrycubanx|shekzeer"] = { 2, 3, -8, 629 },
			["Biggestegoeu|shekzeer"] = { 3, 2, 8, 708 },
			["Bláckwarrior|shekzeer"] = { 2, 3, -13, 528 },
			["Jakamstar|shekzeer"] = { 4, 0, 49, 642 },
			["Luxzys|shekzeer"] = { 2, 2, -12, 490 },
			["Srtx|shekzeer"] = { 1, 3, -6, 706 },
			["Tarozjebem|garalon"] = { 1, 3, -2, 861 },
			["Zok|shekzeer"] = { 1, 3, -22, 689 },
			["Dardanët|mirage-raceway"] = { 3, 0, 33, 528 },
			["Holyknightlx|shekzeer"] = { 1, 2, -16, 595 },
			["Syncix|everlook"] = { 3, 0, 33, 599 },
			["Gitrdone|shekzeer"] = { 0, 2, -12, 632 },
			["Holypal|shekzeer"] = { 0, 2, -26, 507 },
			["Rainbowrïder|shekzeer"] = { 0, 2, -10, 632 },
			["Rainbôwrider|shekzeer"] = { 0, 2, -12, 660 },
			["Sumtinrother|shekzeer"] = { 0, 2, -12, 660 },
			["Masdaza|everlook"] = { 0, 1, 0, 708 },
			["Mists|shekzeer"] = { 1, 0, 6, 528 },
			["Pløgzyx|shekzeer"] = { 0, 1, -1, 1000 },
			["Pøøks|shekzeer"] = { 0, 1, 0, 888 },
			["Satåna|garalon"] = { 1, 0, 6, 455 },
			["Satånaz|shekzeer"] = { 1, 0, 5, 528 },
			["Snooty|shekzeer"] = { 0, 1, 0, 677 },
			["Vrctx|shekzeer"] = { 1, 0, 6, 461 },
		},
	},
}

