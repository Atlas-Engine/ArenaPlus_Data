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
	built = 1797238826,
	builtText = "2026-12-14 04:00 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Madaurmada|shekzeer"] = { 11, 10, -17, 407 },
			["Jakamaestro|shekzeer"] = { 10, 9, -29, 490 },
			["Ròèls|shekzeer"] = { 7, 6, 27, 541 },
			["Mythrugun|garalon"] = { 3, 8, -31, 667 },
			["Tsukuyommi|garalon"] = { 3, 8, -31, 662 },
			["Tpriestlx|shekzeer"] = { 6, 4, 13, 549 },
			["Mxx|shekzeer"] = { 3, 6, 14, 542 },
			["Povjetarac|shekzeer"] = { 3, 6, 4, 407 },
			["Brazqrx|shekzeer"] = { 7, 0, 62, 677 },
			["Apologies|shekzeer"] = { 2, 4, -63, 407 },
			["Angrycubanx|shekzeer"] = { 2, 3, -8, 688 },
			["Bláckwarrior|shekzeer"] = { 2, 3, -13, 587 },
			["Cavitonnee|everlook"] = { 5, 0, 35, 702 },
			["Fiftyzen|everlook"] = { 5, 0, 34, 704 },
			["Jakamstar|shekzeer"] = { 4, 0, 49, 701 },
			["Luxzys|shekzeer"] = { 2, 2, -12, 550 },
			["Dardanët|mirage-raceway"] = { 3, 0, 33, 587 },
			["Holyknightlx|shekzeer"] = { 1, 2, -16, 655 },
			["Syncix|everlook"] = { 3, 0, 33, 658 },
			["Gitrdone|shekzeer"] = { 0, 2, -12, 692 },
			["Holypal|shekzeer"] = { 0, 2, -26, 567 },
			["Rainbowrïder|shekzeer"] = { 0, 2, -10, 692 },
			["Rainbôwrider|shekzeer"] = { 0, 2, -12, 720 },
			["Mists|shekzeer"] = { 1, 0, 6, 587 },
			["Satåna|garalon"] = { 1, 0, 6, 515 },
			["Satånaz|shekzeer"] = { 1, 0, 5, 587 },
			["Vrctx|shekzeer"] = { 1, 0, 6, 521 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Madaurmada|shekzeer"] = { 27, 11, 80, 407 },
			["Brazqrx|shekzeer"] = { 18, 13, 29, 677 },
			["Doublecheese|shekzeer"] = { 14, 13, 5, 729 },
			["Marlk|shekzeer"] = { 7, 13, -24, 822 },
			["Jakamaestro|shekzeer"] = { 10, 9, -29, 490 },
			["Huanita|shekzeer"] = { 3, 11, -59, 838 },
			["Tackiella|shekzeer"] = { 3, 11, -59, 838 },
			["Choroba|mirage-raceway"] = { 9, 4, 46, 876 },
			["Ròèls|shekzeer"] = { 7, 6, 27, 541 },
			["Cavitonnee|everlook"] = { 9, 2, 22, 702 },
			["Fiftyzen|everlook"] = { 9, 2, 21, 704 },
			["Mythrugun|garalon"] = { 3, 8, -31, 667 },
			["Tsukuyommi|garalon"] = { 3, 8, -31, 662 },
			["Cõmbustz|shekzeer"] = { 3, 7, -21, 745 },
			["Rainbowrider|shekzeer"] = { 3, 7, -27, 745 },
			["Tpriestlx|shekzeer"] = { 6, 4, 13, 549 },
			["Mxx|shekzeer"] = { 3, 6, 14, 542 },
			["Povjetarac|shekzeer"] = { 3, 6, 4, 407 },
			["Yhwatch|shekzeer"] = { 7, 2, 14, 769 },
			["Derxibro|shekzeer"] = { 7, 1, 25, 890 },
			["Jakamoto|shekzeer"] = { 6, 2, 41, 748 },
			["Karnex|shekzeer"] = { 7, 1, 37, 767 },
			["Apologies|shekzeer"] = { 2, 4, -63, 407 },
			["Hexencheriff|garalon"] = { 0, 6, -53, 951 },
			["Angrycubanx|shekzeer"] = { 2, 3, -8, 688 },
			["Biggestegoeu|shekzeer"] = { 3, 2, 8, 767 },
			["Bláckwarrior|shekzeer"] = { 2, 3, -13, 587 },
			["Jakamstar|shekzeer"] = { 4, 0, 49, 701 },
			["Luxzys|shekzeer"] = { 2, 2, -12, 550 },
			["Srtx|shekzeer"] = { 1, 3, -6, 766 },
			["Tarozjebem|garalon"] = { 1, 3, -2, 921 },
			["Zok|shekzeer"] = { 1, 3, -22, 748 },
			["Dardanët|mirage-raceway"] = { 3, 0, 33, 587 },
			["Holyknightlx|shekzeer"] = { 1, 2, -16, 655 },
			["Syncix|everlook"] = { 3, 0, 33, 658 },
			["Gitrdone|shekzeer"] = { 0, 2, -12, 692 },
			["Holypal|shekzeer"] = { 0, 2, -26, 567 },
			["Rainbowrïder|shekzeer"] = { 0, 2, -10, 692 },
			["Rainbôwrider|shekzeer"] = { 0, 2, -12, 720 },
			["Sumtinrother|shekzeer"] = { 0, 2, -12, 720 },
			["Masdaza|everlook"] = { 0, 1, 0, 767 },
			["Mists|shekzeer"] = { 1, 0, 6, 587 },
			["Pløgzyx|shekzeer"] = { 0, 1, -1, 1060 },
			["Pøøks|shekzeer"] = { 0, 1, 0, 947 },
			["Satåna|garalon"] = { 1, 0, 6, 515 },
			["Satånaz|shekzeer"] = { 1, 0, 5, 587 },
			["Snooty|shekzeer"] = { 0, 1, 0, 736 },
			["Vrctx|shekzeer"] = { 1, 0, 6, 521 },
		},
	},
}

