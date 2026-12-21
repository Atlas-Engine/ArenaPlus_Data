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
	built = 1797836422,
	builtText = "2026-12-21 02:00 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Gavno|shekzeer"] = { 3, 0, 3, 342 },
			["ßonnießlue|shekzeer"] = { 2, 1, 2, 342 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Mythrugun|garalon"] = { 8, 16, -26, 545 },
			["Tsukuyommi|garalon"] = { 8, 16, -26, 563 },
			["Santanå|shekzeer"] = { 11, 12, 163, 425 },
			["Kream|shekzeer"] = { 5, 7, 12, 466 },
			["Ilir|everlook"] = { 5, 6, -34, 466 },
			["Synci|shekzeer"] = { 5, 6, -34, 639 },
			["Brazqrx|shekzeer"] = { 8, 2, 72, 602 },
			["Lilrooster|shekzeer"] = { 3, 7, -38, 425 },
			["Cavitonnee|everlook"] = { 6, 3, -12, 619 },
			["Fiftyzen|everlook"] = { 6, 3, -12, 622 },
			["Commitment|shekzeer"] = { 2, 6, -31, 547 },
			["Савона|flamegor"] = { 2, 6, -7, 646 },
			["Biggestegoeu|shekzeer"] = { 4, 3, -3, 615 },
			["Eirh|shekzeer"] = { 4, 3, 75, 549 },
			["Icantrap|shekzeer"] = { 3, 4, 7, 567 },
			["Jáakux|shekzeer"] = { 3, 4, -17, 360 },
			["Klasjohan|shekzeer"] = { 5, 2, 34, 596 },
			["Omglolno|shekzeer"] = { 5, 2, 34, 596 },
			["Thepríest|mirage-raceway"] = { 3, 4, -6, 450 },
			["Backtobsns|norushen"] = { 6, 0, 142, 466 },
			["Doublecheese|shekzeer"] = { 4, 2, 31, 601 },
			["Hoglx|shekzeer"] = { 4, 2, 39, 646 },
			["Jeffkaplan|shekzeer"] = { 6, 0, 113, 502 },
			["Moontaro|shekzeer"] = { 4, 2, 39, 646 },
			["Bozzclqwnx|shekzeer"] = { 3, 2, -3, 587 },
			["Ivonsa|garalon"] = { 3, 2, 1, 586 },
			["Rv|shekzeer"] = { 2, 3, 12, 511 },
			["Srtx|shekzeer"] = { 5, 0, 33, 612 },
			["Gavno|shekzeer"] = { 4, 0, 4, 342 },
			["Jakamoto|shekzeer"] = { 2, 2, -12, 544 },
			["Madaurmada|shekzeer"] = { 2, 2, -18, 466 },
			["ßonnießlue|shekzeer"] = { 3, 1, 3, 342 },
			["Sugarbear|shekzeer"] = { 4, 0, 38, 650 },
			["Tilirao|mirage-raceway"] = { 0, 4, -21, 466 },
			["Hayvanqt|shekzeer"] = { 1, 2, 10, 484 },
			["Rodnichek|shekzeer"] = { 0, 3, -25, 646 },
			["Sírpressheal|auberdine"] = { 2, 1, 18, 638 },
			["Hapless|everlook"] = { 1, 1, 1, 650 },
			["Revenânt|shekzeer"] = { 0, 2, 0, 466 },
			["Cuñadita|garalon"] = { 0, 1, -3, 466 },
			["Deepfull|shekzeer"] = { 1, 0, 12, 639 },
			["Sînîster|shekzeer"] = { 0, 1, 0, 466 },
			["Straviouse|hoptallus"] = { 0, 1, -14, 584 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Mythrugun|garalon"] = { 8, 16, -26, 545 },
			["Tsukuyommi|garalon"] = { 8, 16, -26, 563 },
			["Santanå|shekzeer"] = { 11, 12, 163, 425 },
			["Rodnichek|shekzeer"] = { 5, 15, 5, 646 },
			["Vezir|shekzeer"] = { 4, 12, -32, 725 },
			["Kream|shekzeer"] = { 6, 7, 24, 466 },
			["Alesant|shekzeer"] = { 9, 2, 99, 756 },
			["Ilir|everlook"] = { 5, 6, -34, 466 },
			["Synci|shekzeer"] = { 5, 6, -34, 639 },
			["Brazqrx|shekzeer"] = { 8, 2, 72, 602 },
			["Fünfgizelp|everlook"] = { 7, 3, 117, 755 },
			["Lilrooster|shekzeer"] = { 3, 7, -38, 425 },
			["Premanchan|everlook"] = { 5, 5, 47, 800 },
			["Zabir|everlook"] = { 5, 5, 22, 800 },
			["Cavitonnee|everlook"] = { 6, 3, -12, 619 },
			["Fiftyzen|everlook"] = { 6, 3, -12, 622 },
			["Srtx|shekzeer"] = { 9, 0, 54, 612 },
			["Commitment|shekzeer"] = { 2, 6, -31, 547 },
			["Савона|flamegor"] = { 2, 6, -7, 646 },
			["Biggestegoeu|shekzeer"] = { 4, 3, -3, 615 },
			["Eirh|shekzeer"] = { 4, 3, 75, 549 },
			["Icantrap|shekzeer"] = { 3, 4, 7, 567 },
			["Jáakux|shekzeer"] = { 3, 4, -17, 360 },
			["Klasjohan|shekzeer"] = { 5, 2, 34, 596 },
			["Omglolno|shekzeer"] = { 5, 2, 34, 596 },
			["Thepríest|mirage-raceway"] = { 3, 4, -6, 450 },
			["Backtobsns|norushen"] = { 6, 0, 142, 466 },
			["Doublecheese|shekzeer"] = { 4, 2, 31, 601 },
			["Hoglx|shekzeer"] = { 4, 2, 39, 646 },
			["Jeffkaplan|shekzeer"] = { 6, 0, 113, 502 },
			["Moontaro|shekzeer"] = { 4, 2, 39, 646 },
			["Bozzclqwnx|shekzeer"] = { 3, 2, -3, 587 },
			["Ivonsa|garalon"] = { 3, 2, 1, 586 },
			["Rv|shekzeer"] = { 2, 3, 12, 511 },
			["Gavno|shekzeer"] = { 4, 0, 4, 342 },
			["Jâckywhâcky|shekzeer"] = { 4, 0, 11, 839 },
			["Jakamoto|shekzeer"] = { 2, 2, -12, 544 },
			["Madaurmada|shekzeer"] = { 2, 2, -18, 466 },
			["ßonnießlue|shekzeer"] = { 3, 1, 3, 342 },
			["Sugarbear|shekzeer"] = { 4, 0, 38, 650 },
			["Tilirao|mirage-raceway"] = { 0, 4, -21, 466 },
			["Albatrowss|shekzeer"] = { 1, 2, -33, 872 },
			["Hayvanqt|shekzeer"] = { 1, 2, 10, 484 },
			["Sírpressheal|auberdine"] = { 2, 1, 18, 638 },
			["Hapless|everlook"] = { 1, 1, 1, 650 },
			["Revenânt|shekzeer"] = { 0, 2, 0, 466 },
			["Набрудершафт|flamegor"] = { 0, 2, 0, 903 },
			["Conservé|shekzeer"] = { 1, 0, 18, 887 },
			["Cuñadita|garalon"] = { 0, 1, -3, 466 },
			["Deepfull|shekzeer"] = { 1, 0, 12, 639 },
			["Ludiwig|shekzeer"] = { 0, 1, -3, 861 },
			["Luluberg|shekzeer"] = { 0, 1, -3, 861 },
			["Sînîster|shekzeer"] = { 0, 1, 0, 466 },
			["Straviouse|hoptallus"] = { 0, 1, -14, 584 },
			["Чикинеса|flamegor"] = { 0, 1, 0, 909 },
		},
	},
}

