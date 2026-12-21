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
	built = 1797832823,
	builtText = "2026-12-21 01:00 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Gavno|shekzeer"] = { 3, 0, 3, 282 },
			["ßonnießlue|shekzeer"] = { 2, 1, 2, 282 },
			["Jáakux|shekzeer"] = { 1, 0, 3, 300 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Mythrugun|garalon"] = { 8, 16, -26, 485 },
			["Tsukuyommi|garalon"] = { 8, 16, -26, 503 },
			["Santanå|shekzeer"] = { 11, 12, 163, 365 },
			["Rodnichek|shekzeer"] = { 3, 14, -16, 586 },
			["Vezir|shekzeer"] = { 3, 12, -43, 665 },
			["Kream|shekzeer"] = { 5, 7, 12, 406 },
			["Ilir|everlook"] = { 5, 6, -34, 406 },
			["Synci|shekzeer"] = { 5, 6, -34, 579 },
			["Brazqrx|shekzeer"] = { 8, 2, 72, 542 },
			["Lilrooster|shekzeer"] = { 3, 7, -38, 365 },
			["Cavitonnee|everlook"] = { 6, 3, -12, 559 },
			["Fiftyzen|everlook"] = { 6, 3, -12, 562 },
			["Srtx|shekzeer"] = { 9, 0, 54, 552 },
			["Commitment|shekzeer"] = { 2, 6, -31, 487 },
			["Савона|flamegor"] = { 2, 6, -7, 586 },
			["Biggestegoeu|shekzeer"] = { 4, 3, -3, 555 },
			["Eirh|shekzeer"] = { 4, 3, 75, 489 },
			["Icantrap|shekzeer"] = { 3, 4, 7, 507 },
			["Jáakux|shekzeer"] = { 3, 4, -17, 300 },
			["Klasjohan|shekzeer"] = { 5, 2, 34, 536 },
			["Omglolno|shekzeer"] = { 5, 2, 34, 536 },
			["Thepríest|mirage-raceway"] = { 3, 4, -6, 390 },
			["Alesant|shekzeer"] = { 4, 2, 34, 696 },
			["Backtobsns|norushen"] = { 6, 0, 142, 406 },
			["Doublecheese|shekzeer"] = { 4, 2, 31, 541 },
			["Fünfgizelp|everlook"] = { 4, 2, 72, 695 },
			["Hoglx|shekzeer"] = { 4, 2, 39, 586 },
			["Jeffkaplan|shekzeer"] = { 6, 0, 113, 442 },
			["Moontaro|shekzeer"] = { 4, 2, 39, 586 },
			["Bozzclqwnx|shekzeer"] = { 3, 2, -3, 527 },
			["Ivonsa|garalon"] = { 3, 2, 1, 526 },
			["Rv|shekzeer"] = { 2, 3, 12, 451 },
			["Gavno|shekzeer"] = { 4, 0, 4, 282 },
			["Jakamoto|shekzeer"] = { 2, 2, -12, 484 },
			["Madaurmada|shekzeer"] = { 2, 2, -18, 406 },
			["ßonnießlue|shekzeer"] = { 3, 1, 3, 282 },
			["Sugarbear|shekzeer"] = { 4, 0, 38, 590 },
			["Tilirao|mirage-raceway"] = { 0, 4, -21, 406 },
			["Hayvanqt|shekzeer"] = { 1, 2, 10, 424 },
			["Sírpressheal|auberdine"] = { 2, 1, 18, 578 },
			["Hapless|everlook"] = { 1, 1, 1, 590 },
			["Revenânt|shekzeer"] = { 0, 2, 0, 406 },
			["Cuñadita|garalon"] = { 0, 1, -3, 406 },
			["Deepfull|shekzeer"] = { 1, 0, 12, 579 },
			["Sînîster|shekzeer"] = { 0, 1, 0, 406 },
			["Straviouse|hoptallus"] = { 0, 1, -14, 524 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Mythrugun|garalon"] = { 8, 16, -26, 485 },
			["Tsukuyommi|garalon"] = { 8, 16, -26, 503 },
			["Santanå|shekzeer"] = { 11, 12, 163, 365 },
			["Rodnichek|shekzeer"] = { 5, 15, 5, 586 },
			["Vezir|shekzeer"] = { 4, 12, -32, 665 },
			["Kream|shekzeer"] = { 6, 7, 24, 406 },
			["Alesant|shekzeer"] = { 9, 2, 99, 696 },
			["Ilir|everlook"] = { 5, 6, -34, 406 },
			["Synci|shekzeer"] = { 5, 6, -34, 579 },
			["Brazqrx|shekzeer"] = { 8, 2, 72, 542 },
			["Fünfgizelp|everlook"] = { 7, 3, 117, 695 },
			["Lilrooster|shekzeer"] = { 3, 7, -38, 365 },
			["Premanchan|everlook"] = { 5, 5, 47, 740 },
			["Zabir|everlook"] = { 5, 5, 22, 740 },
			["Cavitonnee|everlook"] = { 6, 3, -12, 559 },
			["Fiftyzen|everlook"] = { 6, 3, -12, 562 },
			["Srtx|shekzeer"] = { 9, 0, 54, 552 },
			["Commitment|shekzeer"] = { 2, 6, -31, 487 },
			["Савона|flamegor"] = { 2, 6, -7, 586 },
			["Biggestegoeu|shekzeer"] = { 4, 3, -3, 555 },
			["Eirh|shekzeer"] = { 4, 3, 75, 489 },
			["Icantrap|shekzeer"] = { 3, 4, 7, 507 },
			["Jáakux|shekzeer"] = { 3, 4, -17, 300 },
			["Klasjohan|shekzeer"] = { 5, 2, 34, 536 },
			["Omglolno|shekzeer"] = { 5, 2, 34, 536 },
			["Thepríest|mirage-raceway"] = { 3, 4, -6, 390 },
			["Backtobsns|norushen"] = { 6, 0, 142, 406 },
			["Doublecheese|shekzeer"] = { 4, 2, 31, 541 },
			["Hoglx|shekzeer"] = { 4, 2, 39, 586 },
			["Jeffkaplan|shekzeer"] = { 6, 0, 113, 442 },
			["Moontaro|shekzeer"] = { 4, 2, 39, 586 },
			["Bozzclqwnx|shekzeer"] = { 3, 2, -3, 527 },
			["Ivonsa|garalon"] = { 3, 2, 1, 526 },
			["Rv|shekzeer"] = { 2, 3, 12, 451 },
			["Gavno|shekzeer"] = { 4, 0, 4, 282 },
			["Jâckywhâcky|shekzeer"] = { 4, 0, 11, 779 },
			["Jakamoto|shekzeer"] = { 2, 2, -12, 484 },
			["Madaurmada|shekzeer"] = { 2, 2, -18, 406 },
			["ßonnießlue|shekzeer"] = { 3, 1, 3, 282 },
			["Sugarbear|shekzeer"] = { 4, 0, 38, 590 },
			["Tilirao|mirage-raceway"] = { 0, 4, -21, 406 },
			["Albatrowss|shekzeer"] = { 1, 2, -33, 812 },
			["Hayvanqt|shekzeer"] = { 1, 2, 10, 424 },
			["Sírpressheal|auberdine"] = { 2, 1, 18, 578 },
			["Hapless|everlook"] = { 1, 1, 1, 590 },
			["Revenânt|shekzeer"] = { 0, 2, 0, 406 },
			["Набрудершафт|flamegor"] = { 0, 2, 0, 843 },
			["Conservé|shekzeer"] = { 1, 0, 18, 827 },
			["Cuñadita|garalon"] = { 0, 1, -3, 406 },
			["Deepfull|shekzeer"] = { 1, 0, 12, 579 },
			["Ludiwig|shekzeer"] = { 0, 1, -3, 801 },
			["Luluberg|shekzeer"] = { 0, 1, -3, 801 },
			["Sînîster|shekzeer"] = { 0, 1, 0, 406 },
			["Straviouse|hoptallus"] = { 0, 1, -14, 524 },
			["Чикинеса|flamegor"] = { 0, 1, 0, 849 },
		},
	},
}

