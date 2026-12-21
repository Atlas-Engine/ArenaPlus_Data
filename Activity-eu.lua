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
	built = 1797829222,
	builtText = "2026-12-21 12:00 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Kream|shekzeer"] = { 5, 7, 12, 346 },
			["Lilrooster|shekzeer"] = { 3, 7, -38, 305 },
			["Santanå|shekzeer"] = { 3, 7, 48, 305 },
			["Jáakux|shekzeer"] = { 3, 4, -17, 240 },
			["Thepríest|mirage-raceway"] = { 3, 4, -6, 330 },
			["Backtobsns|norushen"] = { 6, 0, 142, 346 },
			["Gavno|shekzeer"] = { 4, 0, 4, 222 },
			["Madaurmada|shekzeer"] = { 2, 2, -18, 346 },
			["ßonnießlue|shekzeer"] = { 3, 1, 3, 222 },
			["Tilirao|mirage-raceway"] = { 0, 4, -21, 346 },
			["Revenânt|shekzeer"] = { 0, 2, 0, 346 },
			["Cuñadita|garalon"] = { 0, 1, -3, 346 },
			["Ilir|everlook"] = { 0, 1, -13, 346 },
			["Sînîster|shekzeer"] = { 0, 1, 0, 346 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Mythrugun|garalon"] = { 8, 16, -26, 425 },
			["Tsukuyommi|garalon"] = { 8, 16, -26, 443 },
			["Santanå|shekzeer"] = { 11, 12, 163, 305 },
			["Rodnichek|shekzeer"] = { 4, 15, -9, 526 },
			["Vezir|shekzeer"] = { 4, 12, -32, 605 },
			["Kream|shekzeer"] = { 5, 7, 12, 346 },
			["Ilir|everlook"] = { 5, 6, -34, 346 },
			["Synci|shekzeer"] = { 5, 6, -34, 519 },
			["Brazqrx|shekzeer"] = { 8, 2, 72, 482 },
			["Lilrooster|shekzeer"] = { 3, 7, -38, 305 },
			["Premanchan|everlook"] = { 5, 5, 47, 680 },
			["Zabir|everlook"] = { 5, 5, 22, 680 },
			["Cavitonnee|everlook"] = { 6, 3, -12, 499 },
			["Fiftyzen|everlook"] = { 6, 3, -12, 502 },
			["Srtx|shekzeer"] = { 9, 0, 54, 492 },
			["Commitment|shekzeer"] = { 2, 6, -31, 427 },
			["Савона|flamegor"] = { 2, 6, -7, 526 },
			["Biggestegoeu|shekzeer"] = { 4, 3, -3, 495 },
			["Eirh|shekzeer"] = { 4, 3, 75, 429 },
			["Icantrap|shekzeer"] = { 3, 4, 7, 447 },
			["Jáakux|shekzeer"] = { 3, 4, -17, 240 },
			["Klasjohan|shekzeer"] = { 5, 2, 34, 476 },
			["Omglolno|shekzeer"] = { 5, 2, 34, 476 },
			["Thepríest|mirage-raceway"] = { 3, 4, -6, 330 },
			["Alesant|shekzeer"] = { 4, 2, 34, 636 },
			["Backtobsns|norushen"] = { 6, 0, 142, 346 },
			["Doublecheese|shekzeer"] = { 4, 2, 31, 481 },
			["Fünfgizelp|everlook"] = { 4, 2, 72, 635 },
			["Hoglx|shekzeer"] = { 4, 2, 39, 526 },
			["Jeffkaplan|shekzeer"] = { 6, 0, 113, 382 },
			["Moontaro|shekzeer"] = { 4, 2, 39, 526 },
			["Bozzclqwnx|shekzeer"] = { 3, 2, -3, 467 },
			["Ivonsa|garalon"] = { 3, 2, 1, 466 },
			["Rv|shekzeer"] = { 2, 3, 12, 391 },
			["Gavno|shekzeer"] = { 4, 0, 4, 222 },
			["Jâckywhâcky|shekzeer"] = { 4, 0, 11, 719 },
			["Jakamoto|shekzeer"] = { 2, 2, -12, 424 },
			["Madaurmada|shekzeer"] = { 2, 2, -18, 346 },
			["ßonnießlue|shekzeer"] = { 3, 1, 3, 222 },
			["Sugarbear|shekzeer"] = { 4, 0, 38, 530 },
			["Tilirao|mirage-raceway"] = { 0, 4, -21, 346 },
			["Hayvanqt|shekzeer"] = { 1, 2, 10, 364 },
			["Sírpressheal|auberdine"] = { 2, 1, 18, 518 },
			["Hapless|everlook"] = { 1, 1, 1, 530 },
			["Revenânt|shekzeer"] = { 0, 2, 0, 346 },
			["Cuñadita|garalon"] = { 0, 1, -3, 346 },
			["Deepfull|shekzeer"] = { 1, 0, 12, 519 },
			["Sînîster|shekzeer"] = { 0, 1, 0, 346 },
			["Straviouse|hoptallus"] = { 0, 1, -14, 464 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Mythrugun|garalon"] = { 8, 16, -26, 425 },
			["Tsukuyommi|garalon"] = { 8, 16, -26, 443 },
			["Santanå|shekzeer"] = { 11, 12, 163, 305 },
			["Rodnichek|shekzeer"] = { 5, 15, 5, 526 },
			["Vezir|shekzeer"] = { 4, 12, -32, 605 },
			["Kream|shekzeer"] = { 6, 7, 24, 346 },
			["Alesant|shekzeer"] = { 9, 2, 99, 636 },
			["Ilir|everlook"] = { 5, 6, -34, 346 },
			["Synci|shekzeer"] = { 5, 6, -34, 519 },
			["Brazqrx|shekzeer"] = { 8, 2, 72, 482 },
			["Fünfgizelp|everlook"] = { 7, 3, 117, 635 },
			["Lilrooster|shekzeer"] = { 3, 7, -38, 305 },
			["Premanchan|everlook"] = { 5, 5, 47, 680 },
			["Zabir|everlook"] = { 5, 5, 22, 680 },
			["Cavitonnee|everlook"] = { 6, 3, -12, 499 },
			["Fiftyzen|everlook"] = { 6, 3, -12, 502 },
			["Srtx|shekzeer"] = { 9, 0, 54, 492 },
			["Commitment|shekzeer"] = { 2, 6, -31, 427 },
			["Савона|flamegor"] = { 2, 6, -7, 526 },
			["Biggestegoeu|shekzeer"] = { 4, 3, -3, 495 },
			["Eirh|shekzeer"] = { 4, 3, 75, 429 },
			["Icantrap|shekzeer"] = { 3, 4, 7, 447 },
			["Jáakux|shekzeer"] = { 3, 4, -17, 240 },
			["Klasjohan|shekzeer"] = { 5, 2, 34, 476 },
			["Omglolno|shekzeer"] = { 5, 2, 34, 476 },
			["Thepríest|mirage-raceway"] = { 3, 4, -6, 330 },
			["Backtobsns|norushen"] = { 6, 0, 142, 346 },
			["Doublecheese|shekzeer"] = { 4, 2, 31, 481 },
			["Hoglx|shekzeer"] = { 4, 2, 39, 526 },
			["Jeffkaplan|shekzeer"] = { 6, 0, 113, 382 },
			["Moontaro|shekzeer"] = { 4, 2, 39, 526 },
			["Bozzclqwnx|shekzeer"] = { 3, 2, -3, 467 },
			["Ivonsa|garalon"] = { 3, 2, 1, 466 },
			["Rv|shekzeer"] = { 2, 3, 12, 391 },
			["Gavno|shekzeer"] = { 4, 0, 4, 222 },
			["Jâckywhâcky|shekzeer"] = { 4, 0, 11, 719 },
			["Jakamoto|shekzeer"] = { 2, 2, -12, 424 },
			["Madaurmada|shekzeer"] = { 2, 2, -18, 346 },
			["ßonnießlue|shekzeer"] = { 3, 1, 3, 222 },
			["Sugarbear|shekzeer"] = { 4, 0, 38, 530 },
			["Tilirao|mirage-raceway"] = { 0, 4, -21, 346 },
			["Albatrowss|shekzeer"] = { 1, 2, -33, 752 },
			["Hayvanqt|shekzeer"] = { 1, 2, 10, 364 },
			["Sírpressheal|auberdine"] = { 2, 1, 18, 518 },
			["Hapless|everlook"] = { 1, 1, 1, 530 },
			["Revenânt|shekzeer"] = { 0, 2, 0, 346 },
			["Набрудершафт|flamegor"] = { 0, 2, 0, 783 },
			["Conservé|shekzeer"] = { 1, 0, 18, 767 },
			["Cuñadita|garalon"] = { 0, 1, -3, 346 },
			["Deepfull|shekzeer"] = { 1, 0, 12, 519 },
			["Ludiwig|shekzeer"] = { 0, 1, -3, 741 },
			["Luluberg|shekzeer"] = { 0, 1, -3, 741 },
			["Sînîster|shekzeer"] = { 0, 1, 0, 346 },
			["Straviouse|hoptallus"] = { 0, 1, -14, 464 },
			["Чикинеса|flamegor"] = { 0, 1, 0, 789 },
		},
	},
}

