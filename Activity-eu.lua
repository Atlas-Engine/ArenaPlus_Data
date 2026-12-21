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
	built = 1797840023,
	builtText = "2026-12-21 03:00 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Mythrugun|garalon"] = { 8, 16, -26, 605 },
			["Tsukuyommi|garalon"] = { 8, 16, -26, 623 },
			["Santanå|shekzeer"] = { 11, 12, 163, 485 },
			["Kream|shekzeer"] = { 5, 7, 12, 526 },
			["Ilir|everlook"] = { 5, 6, -34, 526 },
			["Synci|shekzeer"] = { 5, 6, -34, 699 },
			["Brazqrx|shekzeer"] = { 8, 2, 72, 662 },
			["Lilrooster|shekzeer"] = { 3, 7, -38, 485 },
			["Cavitonnee|everlook"] = { 6, 3, -12, 679 },
			["Fiftyzen|everlook"] = { 6, 3, -12, 682 },
			["Commitment|shekzeer"] = { 2, 6, -31, 607 },
			["Савона|flamegor"] = { 2, 6, -7, 706 },
			["Biggestegoeu|shekzeer"] = { 4, 3, -3, 675 },
			["Eirh|shekzeer"] = { 4, 3, 75, 609 },
			["Icantrap|shekzeer"] = { 3, 4, 7, 627 },
			["Jáakux|shekzeer"] = { 3, 4, -17, 420 },
			["Klasjohan|shekzeer"] = { 5, 2, 34, 656 },
			["Omglolno|shekzeer"] = { 5, 2, 34, 656 },
			["Thepríest|mirage-raceway"] = { 3, 4, -6, 510 },
			["Backtobsns|norushen"] = { 6, 0, 142, 526 },
			["Doublecheese|shekzeer"] = { 4, 2, 31, 661 },
			["Hoglx|shekzeer"] = { 4, 2, 39, 706 },
			["Jeffkaplan|shekzeer"] = { 6, 0, 113, 562 },
			["Moontaro|shekzeer"] = { 4, 2, 39, 706 },
			["Bozzclqwnx|shekzeer"] = { 3, 2, -3, 647 },
			["Ivonsa|garalon"] = { 3, 2, 1, 646 },
			["Rv|shekzeer"] = { 2, 3, 12, 571 },
			["Srtx|shekzeer"] = { 5, 0, 33, 672 },
			["Gavno|shekzeer"] = { 4, 0, 4, 402 },
			["Jakamoto|shekzeer"] = { 2, 2, -12, 604 },
			["Madaurmada|shekzeer"] = { 2, 2, -18, 526 },
			["ßonnießlue|shekzeer"] = { 3, 1, 3, 402 },
			["Sugarbear|shekzeer"] = { 4, 0, 38, 710 },
			["Tilirao|mirage-raceway"] = { 0, 4, -21, 526 },
			["Hayvanqt|shekzeer"] = { 1, 2, 10, 544 },
			["Rodnichek|shekzeer"] = { 0, 3, -25, 706 },
			["Sírpressheal|auberdine"] = { 2, 1, 18, 698 },
			["Hapless|everlook"] = { 1, 1, 1, 710 },
			["Revenânt|shekzeer"] = { 0, 2, 0, 526 },
			["Cuñadita|garalon"] = { 0, 1, -3, 526 },
			["Deepfull|shekzeer"] = { 1, 0, 12, 699 },
			["Sînîster|shekzeer"] = { 0, 1, 0, 526 },
			["Straviouse|hoptallus"] = { 0, 1, -14, 644 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Mythrugun|garalon"] = { 8, 16, -26, 605 },
			["Tsukuyommi|garalon"] = { 8, 16, -26, 623 },
			["Santanå|shekzeer"] = { 11, 12, 163, 485 },
			["Rodnichek|shekzeer"] = { 5, 15, 5, 706 },
			["Vezir|shekzeer"] = { 4, 12, -32, 785 },
			["Kream|shekzeer"] = { 6, 7, 24, 526 },
			["Alesant|shekzeer"] = { 9, 2, 99, 816 },
			["Ilir|everlook"] = { 5, 6, -34, 526 },
			["Synci|shekzeer"] = { 5, 6, -34, 699 },
			["Brazqrx|shekzeer"] = { 8, 2, 72, 662 },
			["Fünfgizelp|everlook"] = { 7, 3, 117, 815 },
			["Lilrooster|shekzeer"] = { 3, 7, -38, 485 },
			["Premanchan|everlook"] = { 5, 5, 47, 860 },
			["Zabir|everlook"] = { 5, 5, 22, 860 },
			["Cavitonnee|everlook"] = { 6, 3, -12, 679 },
			["Fiftyzen|everlook"] = { 6, 3, -12, 682 },
			["Srtx|shekzeer"] = { 9, 0, 54, 672 },
			["Commitment|shekzeer"] = { 2, 6, -31, 607 },
			["Савона|flamegor"] = { 2, 6, -7, 706 },
			["Biggestegoeu|shekzeer"] = { 4, 3, -3, 675 },
			["Eirh|shekzeer"] = { 4, 3, 75, 609 },
			["Icantrap|shekzeer"] = { 3, 4, 7, 627 },
			["Jáakux|shekzeer"] = { 3, 4, -17, 420 },
			["Klasjohan|shekzeer"] = { 5, 2, 34, 656 },
			["Omglolno|shekzeer"] = { 5, 2, 34, 656 },
			["Thepríest|mirage-raceway"] = { 3, 4, -6, 510 },
			["Backtobsns|norushen"] = { 6, 0, 142, 526 },
			["Doublecheese|shekzeer"] = { 4, 2, 31, 661 },
			["Hoglx|shekzeer"] = { 4, 2, 39, 706 },
			["Jeffkaplan|shekzeer"] = { 6, 0, 113, 562 },
			["Moontaro|shekzeer"] = { 4, 2, 39, 706 },
			["Bozzclqwnx|shekzeer"] = { 3, 2, -3, 647 },
			["Ivonsa|garalon"] = { 3, 2, 1, 646 },
			["Rv|shekzeer"] = { 2, 3, 12, 571 },
			["Gavno|shekzeer"] = { 4, 0, 4, 402 },
			["Jâckywhâcky|shekzeer"] = { 4, 0, 11, 899 },
			["Jakamoto|shekzeer"] = { 2, 2, -12, 604 },
			["Madaurmada|shekzeer"] = { 2, 2, -18, 526 },
			["ßonnießlue|shekzeer"] = { 3, 1, 3, 402 },
			["Sugarbear|shekzeer"] = { 4, 0, 38, 710 },
			["Tilirao|mirage-raceway"] = { 0, 4, -21, 526 },
			["Albatrowss|shekzeer"] = { 1, 2, -33, 932 },
			["Hayvanqt|shekzeer"] = { 1, 2, 10, 544 },
			["Sírpressheal|auberdine"] = { 2, 1, 18, 698 },
			["Hapless|everlook"] = { 1, 1, 1, 710 },
			["Revenânt|shekzeer"] = { 0, 2, 0, 526 },
			["Набрудершафт|flamegor"] = { 0, 2, 0, 963 },
			["Conservé|shekzeer"] = { 1, 0, 18, 947 },
			["Cuñadita|garalon"] = { 0, 1, -3, 526 },
			["Deepfull|shekzeer"] = { 1, 0, 12, 699 },
			["Ludiwig|shekzeer"] = { 0, 1, -3, 921 },
			["Luluberg|shekzeer"] = { 0, 1, -3, 921 },
			["Sînîster|shekzeer"] = { 0, 1, 0, 526 },
			["Straviouse|hoptallus"] = { 0, 1, -14, 644 },
			["Чикинеса|flamegor"] = { 0, 1, 0, 969 },
		},
	},
}

