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
	built = 1797249623,
	builtText = "2026-12-14 07:00 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Jakamaestro|shekzeer"] = { 5, 5, -16, 670 },
			["Madaurmada|shekzeer"] = { 5, 5, -8, 587 },
			["Povjetarac|shekzeer"] = { 2, 6, -12, 587 },
			["Apologies|shekzeer"] = { 2, 3, -52, 587 },
			["Satåna|garalon"] = { 1, 0, 6, 695 },
			["Vrctx|shekzeer"] = { 1, 0, 6, 701 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Madaurmada|shekzeer"] = { 27, 11, 80, 587 },
			["Brazqrx|shekzeer"] = { 18, 13, 29, 857 },
			["Doublecheese|shekzeer"] = { 14, 13, 5, 909 },
			["Marlk|shekzeer"] = { 7, 13, -24, 1002 },
			["Jakamaestro|shekzeer"] = { 10, 9, -29, 670 },
			["Huanita|shekzeer"] = { 3, 11, -59, 1018 },
			["Tackiella|shekzeer"] = { 3, 11, -59, 1018 },
			["Choroba|mirage-raceway"] = { 9, 4, 46, 1056 },
			["Ròèls|shekzeer"] = { 7, 6, 27, 721 },
			["Cavitonnee|everlook"] = { 9, 2, 22, 882 },
			["Fiftyzen|everlook"] = { 9, 2, 21, 883 },
			["Mythrugun|garalon"] = { 3, 8, -31, 847 },
			["Tsukuyommi|garalon"] = { 3, 8, -31, 842 },
			["Cõmbustz|shekzeer"] = { 3, 7, -21, 925 },
			["Rainbowrider|shekzeer"] = { 3, 7, -27, 925 },
			["Tpriestlx|shekzeer"] = { 6, 4, 13, 729 },
			["Mxx|shekzeer"] = { 3, 6, 14, 722 },
			["Povjetarac|shekzeer"] = { 3, 6, 4, 587 },
			["Yhwatch|shekzeer"] = { 7, 2, 14, 949 },
			["Derxibro|shekzeer"] = { 7, 1, 25, 1070 },
			["Jakamoto|shekzeer"] = { 6, 2, 41, 928 },
			["Karnex|shekzeer"] = { 7, 1, 37, 947 },
			["Apologies|shekzeer"] = { 2, 4, -63, 587 },
			["Hexencheriff|garalon"] = { 0, 6, -53, 1131 },
			["Angrycubanx|shekzeer"] = { 2, 3, -8, 868 },
			["Biggestegoeu|shekzeer"] = { 3, 2, 8, 947 },
			["Bláckwarrior|shekzeer"] = { 2, 3, -13, 767 },
			["Jakamstar|shekzeer"] = { 4, 0, 49, 881 },
			["Luxzys|shekzeer"] = { 2, 2, -12, 730 },
			["Srtx|shekzeer"] = { 1, 3, -6, 946 },
			["Tarozjebem|garalon"] = { 1, 3, -2, 1101 },
			["Zok|shekzeer"] = { 1, 3, -22, 928 },
			["Dardanët|mirage-raceway"] = { 3, 0, 33, 767 },
			["Holyknightlx|shekzeer"] = { 1, 2, -16, 835 },
			["Syncix|everlook"] = { 3, 0, 33, 838 },
			["Gitrdone|shekzeer"] = { 0, 2, -12, 872 },
			["Holypal|shekzeer"] = { 0, 2, -26, 747 },
			["Rainbowrïder|shekzeer"] = { 0, 2, -10, 871 },
			["Rainbôwrider|shekzeer"] = { 0, 2, -12, 900 },
			["Sumtinrother|shekzeer"] = { 0, 2, -12, 900 },
			["Masdaza|everlook"] = { 0, 1, 0, 947 },
			["Mists|shekzeer"] = { 1, 0, 6, 767 },
			["Pløgzyx|shekzeer"] = { 0, 1, -1, 1240 },
			["Pøøks|shekzeer"] = { 0, 1, 0, 1127 },
			["Satåna|garalon"] = { 1, 0, 6, 695 },
			["Satånaz|shekzeer"] = { 1, 0, 5, 767 },
			["Snooty|shekzeer"] = { 0, 1, 0, 916 },
			["Vrctx|shekzeer"] = { 1, 0, 6, 701 },
		},
	},
}

