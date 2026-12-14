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
	built = 1797246023,
	builtText = "2026-12-14 06:00 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Madaurmada|shekzeer"] = { 11, 10, -17, 527 },
			["Jakamaestro|shekzeer"] = { 10, 9, -29, 610 },
			["Ròèls|shekzeer"] = { 7, 6, 27, 661 },
			["Tpriestlx|shekzeer"] = { 6, 4, 13, 669 },
			["Mxx|shekzeer"] = { 3, 6, 14, 662 },
			["Povjetarac|shekzeer"] = { 3, 6, 4, 527 },
			["Apologies|shekzeer"] = { 2, 4, -63, 527 },
			["Bláckwarrior|shekzeer"] = { 2, 3, -13, 707 },
			["Luxzys|shekzeer"] = { 2, 2, -12, 670 },
			["Dardanët|mirage-raceway"] = { 3, 0, 33, 707 },
			["Holypal|shekzeer"] = { 0, 2, -26, 687 },
			["Mists|shekzeer"] = { 1, 0, 6, 707 },
			["Satåna|garalon"] = { 1, 0, 6, 635 },
			["Satånaz|shekzeer"] = { 1, 0, 5, 707 },
			["Vrctx|shekzeer"] = { 1, 0, 6, 641 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Madaurmada|shekzeer"] = { 27, 11, 80, 527 },
			["Brazqrx|shekzeer"] = { 18, 13, 29, 797 },
			["Doublecheese|shekzeer"] = { 14, 13, 5, 849 },
			["Marlk|shekzeer"] = { 7, 13, -24, 942 },
			["Jakamaestro|shekzeer"] = { 10, 9, -29, 610 },
			["Huanita|shekzeer"] = { 3, 11, -59, 958 },
			["Tackiella|shekzeer"] = { 3, 11, -59, 958 },
			["Choroba|mirage-raceway"] = { 9, 4, 46, 996 },
			["Ròèls|shekzeer"] = { 7, 6, 27, 661 },
			["Cavitonnee|everlook"] = { 9, 2, 22, 822 },
			["Fiftyzen|everlook"] = { 9, 2, 21, 823 },
			["Mythrugun|garalon"] = { 3, 8, -31, 787 },
			["Tsukuyommi|garalon"] = { 3, 8, -31, 782 },
			["Cõmbustz|shekzeer"] = { 3, 7, -21, 865 },
			["Rainbowrider|shekzeer"] = { 3, 7, -27, 865 },
			["Tpriestlx|shekzeer"] = { 6, 4, 13, 669 },
			["Mxx|shekzeer"] = { 3, 6, 14, 662 },
			["Povjetarac|shekzeer"] = { 3, 6, 4, 527 },
			["Yhwatch|shekzeer"] = { 7, 2, 14, 889 },
			["Derxibro|shekzeer"] = { 7, 1, 25, 1010 },
			["Jakamoto|shekzeer"] = { 6, 2, 41, 868 },
			["Karnex|shekzeer"] = { 7, 1, 37, 887 },
			["Apologies|shekzeer"] = { 2, 4, -63, 527 },
			["Hexencheriff|garalon"] = { 0, 6, -53, 1071 },
			["Angrycubanx|shekzeer"] = { 2, 3, -8, 808 },
			["Biggestegoeu|shekzeer"] = { 3, 2, 8, 887 },
			["Bláckwarrior|shekzeer"] = { 2, 3, -13, 707 },
			["Jakamstar|shekzeer"] = { 4, 0, 49, 821 },
			["Luxzys|shekzeer"] = { 2, 2, -12, 670 },
			["Srtx|shekzeer"] = { 1, 3, -6, 886 },
			["Tarozjebem|garalon"] = { 1, 3, -2, 1041 },
			["Zok|shekzeer"] = { 1, 3, -22, 868 },
			["Dardanët|mirage-raceway"] = { 3, 0, 33, 707 },
			["Holyknightlx|shekzeer"] = { 1, 2, -16, 775 },
			["Syncix|everlook"] = { 3, 0, 33, 778 },
			["Gitrdone|shekzeer"] = { 0, 2, -12, 812 },
			["Holypal|shekzeer"] = { 0, 2, -26, 687 },
			["Rainbowrïder|shekzeer"] = { 0, 2, -10, 811 },
			["Rainbôwrider|shekzeer"] = { 0, 2, -12, 840 },
			["Sumtinrother|shekzeer"] = { 0, 2, -12, 840 },
			["Masdaza|everlook"] = { 0, 1, 0, 887 },
			["Mists|shekzeer"] = { 1, 0, 6, 707 },
			["Pløgzyx|shekzeer"] = { 0, 1, -1, 1180 },
			["Pøøks|shekzeer"] = { 0, 1, 0, 1067 },
			["Satåna|garalon"] = { 1, 0, 6, 635 },
			["Satånaz|shekzeer"] = { 1, 0, 5, 707 },
			["Snooty|shekzeer"] = { 0, 1, 0, 856 },
			["Vrctx|shekzeer"] = { 1, 0, 6, 641 },
		},
	},
}

