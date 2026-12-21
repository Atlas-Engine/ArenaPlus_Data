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
	built = 1797847222,
	builtText = "2026-12-21 05:00 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Kream|shekzeer"] = { 5, 7, 12, 646 },
			["Lilrooster|shekzeer"] = { 3, 7, -38, 605 },
			["Santanå|shekzeer"] = { 3, 7, 48, 605 },
			["Jáakux|shekzeer"] = { 3, 4, -17, 540 },
			["Thepríest|mirage-raceway"] = { 3, 4, -6, 630 },
			["Backtobsns|norushen"] = { 6, 0, 142, 646 },
			["Jeffkaplan|shekzeer"] = { 6, 0, 113, 682 },
			["Rv|shekzeer"] = { 2, 3, 12, 691 },
			["Gavno|shekzeer"] = { 4, 0, 4, 522 },
			["Madaurmada|shekzeer"] = { 2, 2, -18, 646 },
			["ßonnießlue|shekzeer"] = { 3, 1, 3, 522 },
			["Tilirao|mirage-raceway"] = { 0, 4, -21, 646 },
			["Hayvanqt|shekzeer"] = { 1, 2, 10, 664 },
			["Revenânt|shekzeer"] = { 0, 2, 0, 646 },
			["Cuñadita|garalon"] = { 0, 1, -3, 646 },
			["Ilir|everlook"] = { 0, 1, -13, 646 },
			["Sînîster|shekzeer"] = { 0, 1, 0, 646 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Mythrugun|garalon"] = { 8, 16, -26, 725 },
			["Tsukuyommi|garalon"] = { 8, 16, -26, 743 },
			["Santanå|shekzeer"] = { 11, 12, 163, 605 },
			["Rodnichek|shekzeer"] = { 5, 15, 5, 826 },
			["Vezir|shekzeer"] = { 4, 12, -32, 905 },
			["Kream|shekzeer"] = { 6, 7, 24, 646 },
			["Alesant|shekzeer"] = { 9, 2, 99, 936 },
			["Ilir|everlook"] = { 5, 6, -34, 646 },
			["Synci|shekzeer"] = { 5, 6, -34, 819 },
			["Brazqrx|shekzeer"] = { 8, 2, 72, 782 },
			["Fünfgizelp|everlook"] = { 7, 3, 117, 935 },
			["Lilrooster|shekzeer"] = { 3, 7, -38, 605 },
			["Premanchan|everlook"] = { 5, 5, 47, 980 },
			["Zabir|everlook"] = { 5, 5, 22, 980 },
			["Cavitonnee|everlook"] = { 6, 3, -12, 799 },
			["Fiftyzen|everlook"] = { 6, 3, -12, 802 },
			["Srtx|shekzeer"] = { 9, 0, 54, 792 },
			["Commitment|shekzeer"] = { 2, 6, -31, 727 },
			["Савона|flamegor"] = { 2, 6, -7, 826 },
			["Biggestegoeu|shekzeer"] = { 4, 3, -3, 795 },
			["Eirh|shekzeer"] = { 4, 3, 75, 729 },
			["Icantrap|shekzeer"] = { 3, 4, 7, 747 },
			["Jáakux|shekzeer"] = { 3, 4, -17, 540 },
			["Klasjohan|shekzeer"] = { 5, 2, 34, 776 },
			["Omglolno|shekzeer"] = { 5, 2, 34, 776 },
			["Thepríest|mirage-raceway"] = { 3, 4, -6, 630 },
			["Backtobsns|norushen"] = { 6, 0, 142, 646 },
			["Doublecheese|shekzeer"] = { 4, 2, 31, 781 },
			["Hoglx|shekzeer"] = { 4, 2, 39, 826 },
			["Jeffkaplan|shekzeer"] = { 6, 0, 113, 682 },
			["Moontaro|shekzeer"] = { 4, 2, 39, 826 },
			["Bozzclqwnx|shekzeer"] = { 3, 2, -3, 767 },
			["Ivonsa|garalon"] = { 3, 2, 1, 766 },
			["Rv|shekzeer"] = { 2, 3, 12, 691 },
			["Gavno|shekzeer"] = { 4, 0, 4, 522 },
			["Jâckywhâcky|shekzeer"] = { 4, 0, 11, 1019 },
			["Jakamoto|shekzeer"] = { 2, 2, -12, 724 },
			["Madaurmada|shekzeer"] = { 2, 2, -18, 646 },
			["ßonnießlue|shekzeer"] = { 3, 1, 3, 522 },
			["Sugarbear|shekzeer"] = { 4, 0, 38, 830 },
			["Tilirao|mirage-raceway"] = { 0, 4, -21, 646 },
			["Albatrowss|shekzeer"] = { 1, 2, -33, 1052 },
			["Hayvanqt|shekzeer"] = { 1, 2, 10, 664 },
			["Sírpressheal|auberdine"] = { 2, 1, 18, 818 },
			["Hapless|everlook"] = { 1, 1, 1, 830 },
			["Revenânt|shekzeer"] = { 0, 2, 0, 646 },
			["Набрудершафт|flamegor"] = { 0, 2, 0, 1083 },
			["Conservé|shekzeer"] = { 1, 0, 18, 1067 },
			["Cuñadita|garalon"] = { 0, 1, -3, 646 },
			["Deepfull|shekzeer"] = { 1, 0, 12, 819 },
			["Ludiwig|shekzeer"] = { 0, 1, -3, 1041 },
			["Luluberg|shekzeer"] = { 0, 1, -3, 1041 },
			["Sînîster|shekzeer"] = { 0, 1, 0, 646 },
			["Straviouse|hoptallus"] = { 0, 1, -14, 764 },
			["Чикинеса|flamegor"] = { 0, 1, 0, 1089 },
		},
	},
}

