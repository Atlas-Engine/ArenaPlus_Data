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
	built = 1797242425,
	builtText = "2026-12-14 05:00 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Madaurmada|shekzeer"] = { 11, 10, -17, 467 },
			["Jakamaestro|shekzeer"] = { 10, 9, -29, 550 },
			["Ròèls|shekzeer"] = { 7, 6, 27, 601 },
			["Tpriestlx|shekzeer"] = { 6, 4, 13, 609 },
			["Mxx|shekzeer"] = { 3, 6, 14, 602 },
			["Povjetarac|shekzeer"] = { 3, 6, 4, 467 },
			["Apologies|shekzeer"] = { 2, 4, -63, 467 },
			["Bláckwarrior|shekzeer"] = { 2, 3, -13, 647 },
			["Luxzys|shekzeer"] = { 2, 2, -12, 610 },
			["Dardanët|mirage-raceway"] = { 3, 0, 33, 647 },
			["Holyknightlx|shekzeer"] = { 1, 2, -16, 715 },
			["Syncix|everlook"] = { 3, 0, 33, 718 },
			["Holypal|shekzeer"] = { 0, 2, -26, 627 },
			["Mists|shekzeer"] = { 1, 0, 6, 647 },
			["Satåna|garalon"] = { 1, 0, 6, 575 },
			["Satånaz|shekzeer"] = { 1, 0, 5, 647 },
			["Vrctx|shekzeer"] = { 1, 0, 6, 581 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Madaurmada|shekzeer"] = { 27, 11, 80, 467 },
			["Brazqrx|shekzeer"] = { 18, 13, 29, 737 },
			["Doublecheese|shekzeer"] = { 14, 13, 5, 789 },
			["Marlk|shekzeer"] = { 7, 13, -24, 882 },
			["Jakamaestro|shekzeer"] = { 10, 9, -29, 550 },
			["Huanita|shekzeer"] = { 3, 11, -59, 898 },
			["Tackiella|shekzeer"] = { 3, 11, -59, 898 },
			["Choroba|mirage-raceway"] = { 9, 4, 46, 936 },
			["Ròèls|shekzeer"] = { 7, 6, 27, 601 },
			["Cavitonnee|everlook"] = { 9, 2, 22, 762 },
			["Fiftyzen|everlook"] = { 9, 2, 21, 764 },
			["Mythrugun|garalon"] = { 3, 8, -31, 727 },
			["Tsukuyommi|garalon"] = { 3, 8, -31, 722 },
			["Cõmbustz|shekzeer"] = { 3, 7, -21, 805 },
			["Rainbowrider|shekzeer"] = { 3, 7, -27, 805 },
			["Tpriestlx|shekzeer"] = { 6, 4, 13, 609 },
			["Mxx|shekzeer"] = { 3, 6, 14, 602 },
			["Povjetarac|shekzeer"] = { 3, 6, 4, 467 },
			["Yhwatch|shekzeer"] = { 7, 2, 14, 829 },
			["Derxibro|shekzeer"] = { 7, 1, 25, 950 },
			["Jakamoto|shekzeer"] = { 6, 2, 41, 808 },
			["Karnex|shekzeer"] = { 7, 1, 37, 827 },
			["Apologies|shekzeer"] = { 2, 4, -63, 467 },
			["Hexencheriff|garalon"] = { 0, 6, -53, 1011 },
			["Angrycubanx|shekzeer"] = { 2, 3, -8, 748 },
			["Biggestegoeu|shekzeer"] = { 3, 2, 8, 827 },
			["Bláckwarrior|shekzeer"] = { 2, 3, -13, 647 },
			["Jakamstar|shekzeer"] = { 4, 0, 49, 761 },
			["Luxzys|shekzeer"] = { 2, 2, -12, 610 },
			["Srtx|shekzeer"] = { 1, 3, -6, 826 },
			["Tarozjebem|garalon"] = { 1, 3, -2, 981 },
			["Zok|shekzeer"] = { 1, 3, -22, 808 },
			["Dardanët|mirage-raceway"] = { 3, 0, 33, 647 },
			["Holyknightlx|shekzeer"] = { 1, 2, -16, 715 },
			["Syncix|everlook"] = { 3, 0, 33, 718 },
			["Gitrdone|shekzeer"] = { 0, 2, -12, 752 },
			["Holypal|shekzeer"] = { 0, 2, -26, 627 },
			["Rainbowrïder|shekzeer"] = { 0, 2, -10, 752 },
			["Rainbôwrider|shekzeer"] = { 0, 2, -12, 780 },
			["Sumtinrother|shekzeer"] = { 0, 2, -12, 780 },
			["Masdaza|everlook"] = { 0, 1, 0, 827 },
			["Mists|shekzeer"] = { 1, 0, 6, 647 },
			["Pløgzyx|shekzeer"] = { 0, 1, -1, 1120 },
			["Pøøks|shekzeer"] = { 0, 1, 0, 1007 },
			["Satåna|garalon"] = { 1, 0, 6, 575 },
			["Satånaz|shekzeer"] = { 1, 0, 5, 647 },
			["Snooty|shekzeer"] = { 0, 1, 0, 796 },
			["Vrctx|shekzeer"] = { 1, 0, 6, 581 },
		},
	},
}

